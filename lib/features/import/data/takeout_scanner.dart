import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import '../domain/json_array_splitter.dart';
import '../domain/watch_record.dart';

/// What the first bytes of a file look like.
enum SniffResult { jsonArray, html, other }

SniffResult sniffHead(List<int> head) {
  var bytes = head.take(4096).toList();
  // UTF-8 byte order mark.
  if (bytes.length >= 3 &&
      bytes[0] == 0xEF &&
      bytes[1] == 0xBB &&
      bytes[2] == 0xBF) {
    bytes = bytes.sublist(3);
  }
  final text = String.fromCharCodes(bytes).trimLeft();
  if (text.startsWith('[')) return SniffResult.jsonArray;
  final lower = text.toLowerCase();
  if (lower.startsWith('<!doctype html') || lower.contains('<html')) {
    return SniffResult.html;
  }
  return SniffResult.other;
}

/// Per-file result of the preview pass.
class FileScan {
  FileScan({required this.sniff});

  final SniffResult sniff;
  int records = 0;
  int videoLinkRecords = 0;
  int otherLinkRecords = 0;
  int events = 0;
  int unavailableVideoEvents = 0;
  int ads = 0;
  int musicEvents = 0;
  int newerThanLatest = 0;
  int? earliestMs;
  int? latestMs;
  final Map<SkipReason, int> skipped = {};
  String? error;

  /// A file is watch history when it is an array whose links are mostly to
  /// videos. Search history links to result pages and is rejected here,
  /// without relying on file names or localised text.
  bool get isWatchHistory =>
      sniff == SniffResult.jsonArray &&
      error == null &&
      videoLinkRecords > 0 &&
      videoLinkRecords >= otherLinkRecords;
}

/// Aggregated preview shown before the user confirms an import
/// (PRODUCT_REQUIREMENTS FR-3).
class ImportPreview {
  ImportPreview({required this.files, required this.titlePrefix});

  final List<FileScan> files;
  final String? titlePrefix;

  Iterable<FileScan> get _accepted => files.where((f) => f.isWatchHistory);

  int get acceptedFileCount => _accepted.length;
  int get htmlFileCount =>
      files.where((f) => f.sniff == SniffResult.html).length;
  int get records => _accepted.fold(0, (n, f) => n + f.records);
  int get events => _accepted.fold(0, (n, f) => n + f.events);
  int get unavailableVideoEvents =>
      _accepted.fold(0, (n, f) => n + f.unavailableVideoEvents);
  int get ads => _accepted.fold(0, (n, f) => n + f.ads);
  int get musicEvents => _accepted.fold(0, (n, f) => n + f.musicEvents);
  int get newerThanLatest => _accepted.fold(0, (n, f) => n + f.newerThanLatest);
  int get skipped => records - events;

  Map<SkipReason, int> get skippedByReason {
    final out = <SkipReason, int>{};
    for (final f in _accepted) {
      f.skipped.forEach(
        (k, v) => out.update(k, (n) => n + v, ifAbsent: () => v),
      );
    }
    return out;
  }

  int? get earliestMs => _minOrNull(_accepted.map((f) => f.earliestMs));
  int? get latestMs => _maxOrNull(_accepted.map((f) => f.latestMs));

  /// Paths of the files that will be imported.
  List<String> acceptedPaths(List<String> paths) => [
    for (var i = 0; i < files.length; i++)
      if (files[i].isWatchHistory) paths[i],
  ];

  static int? _minOrNull(Iterable<int?> xs) {
    int? m;
    for (final x in xs) {
      if (x != null && (m == null || x < m)) m = x;
    }
    return m;
  }

  static int? _maxOrNull(Iterable<int?> xs) {
    int? m;
    for (final x in xs) {
      if (x != null && (m == null || x > m)) m = x;
    }
    return m;
  }
}

Future<List<int>> _readHead(String path) async {
  final raf = await File(path).open();
  try {
    return await raf.read(4096);
  } finally {
    await raf.close();
  }
}

/// Preview pass over every candidate file. Runs in the calling isolate; use
/// [scanTakeoutFilesInBackground] from UI code.
Future<ImportPreview> scanTakeoutFiles(
  List<String> paths, {
  int? latestExistingMs,
}) async {
  final detector = TitlePrefixDetector();
  final scans = <FileScan>[];
  for (final path in paths) {
    final scan = FileScan(sniff: sniffHead(await _readHead(path)));
    scans.add(scan);
    if (scan.sniff != SniffResult.jsonArray) continue;
    try {
      await for (final raw in decodeJsonArrayStream(File(path).openRead())) {
        scan.records++;
        final result = normalizeRecord(raw);
        final r = result.record;
        if (r?.videoId != null) {
          scan.videoLinkRecords++;
          final title = (raw! as Map<String, Object?>)['title'];
          if (title is String) detector.add(title);
        } else if (result.skip == SkipReason.notAVideoLink) {
          scan.otherLinkRecords++;
        }
        if (r == null) {
          scan.skipped.update(result.skip!, (n) => n + 1, ifAbsent: () => 1);
          continue;
        }
        scan.events++;
        if (r.videoId == null) scan.unavailableVideoEvents++;
        if (r.isAd) scan.ads++;
        if (r.product == Product.youtubeMusic) scan.musicEvents++;
        if (latestExistingMs == null || r.watchedAtUtcMs > latestExistingMs) {
          scan.newerThanLatest++;
        }
        final t = r.watchedAtUtcMs;
        if (scan.earliestMs == null || t < scan.earliestMs!) {
          scan.earliestMs = t;
        }
        if (scan.latestMs == null || t > scan.latestMs!) {
          scan.latestMs = t;
        }
      }
    } on FormatException catch (e) {
      scan.error = e.message;
    }
  }
  return ImportPreview(files: scans, titlePrefix: detector.prefix);
}

Future<ImportPreview> scanTakeoutFilesInBackground(
  List<String> paths, {
  int? latestExistingMs,
}) => Isolate.run(
  () => scanTakeoutFiles(paths, latestExistingMs: latestExistingMs),
  debugName: 'takeout-scan',
);

/// Streams normalised records from [paths] in batches, parsing in a separate
/// isolate. The worker only parses the next batch when asked, so memory stays
/// bounded however fast the database writes are.
class TakeoutParserWorker {
  TakeoutParserWorker._(this._isolate, this._commands, this._responses);

  final Isolate _isolate;
  final SendPort _commands;
  final StreamIterator<Object?> _responses;

  static Future<TakeoutParserWorker> start(
    List<String> paths, {
    String? titlePrefix,
    int batchSize = 2000,
  }) async {
    final fromWorker = ReceivePort('takeout-parse');
    final isolate = await Isolate.spawn(_workerMain, (
      fromWorker.sendPort,
      paths,
      titlePrefix,
      batchSize,
    ), debugName: 'takeout-parse');
    final responses = StreamIterator<Object?>(fromWorker);
    await responses.moveNext();
    final commands = responses.current! as SendPort;
    return TakeoutParserWorker._(isolate, commands, responses);
  }

  /// Next batch, or null when all files are consumed.
  Future<List<WatchRecord>?> next() async {
    _commands.send('next');
    if (!await _responses.moveNext()) return null;
    final msg = _responses.current;
    if (msg is _WorkerError) throw FormatException(msg.message);
    return msg as List<WatchRecord>?;
  }

  Future<void> dispose() async {
    _isolate.kill(priority: Isolate.immediate);
    await _responses.cancel();
  }

  static Future<void> _workerMain(
    (SendPort, List<String>, String?, int) args,
  ) async {
    final (toMain, paths, prefix, batchSize) = args;
    final commands = ReceivePort();
    toMain.send(commands.sendPort);
    final requests = StreamIterator<Object?>(commands);

    Stream<WatchRecord> records() async* {
      for (final path in paths) {
        await for (final raw in decodeJsonArrayStream(File(path).openRead())) {
          final r = normalizeRecord(raw, titlePrefix: prefix).record;
          if (r != null) yield r;
        }
      }
    }

    final it = StreamIterator(records());
    try {
      var done = false;
      while (await requests.moveNext()) {
        if (done) {
          toMain.send(null);
          continue;
        }
        final batch = <WatchRecord>[];
        while (batch.length < batchSize && await it.moveNext()) {
          batch.add(it.current);
        }
        if (batch.isEmpty) {
          done = true;
          toMain.send(null);
        } else {
          toMain.send(batch);
        }
      }
    } on FormatException catch (e) {
      toMain.send(_WorkerError(e.message));
    } finally {
      await it.cancel();
      commands.close();
    }
  }
}

class _WorkerError {
  const _WorkerError(this.message);
  final String message;
}
