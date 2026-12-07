import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../classification/application/classification_service.dart';
import '../data/takeout_files.dart';
import '../data/takeout_scanner.dart';

/// Why an import could not proceed. Messages never include file content.
enum ImportFailure {
  htmlExport,
  noWatchHistory,
  invalidFile,
  tooLarge,
  unsafeArchive,
  storageFull,
  readFailed,
  internal,
}

sealed class ImportState {
  const ImportState();
}

class ImportIdle extends ImportState {
  const ImportIdle();
}

/// The picker is open, or the picked file is being copied into the app.
class ImportReading extends ImportState {
  const ImportReading();
}

class ImportScanning extends ImportState {
  const ImportScanning(this.displayName);
  final String displayName;
}

class ImportPreviewReady extends ImportState {
  const ImportPreviewReady(this.source, this.preview, this.latestExistingMs);
  final PickedTakeout source;
  final ImportPreview preview;
  final int? latestExistingMs;
}

class ImportRunning extends ImportState {
  const ImportRunning({
    required this.processed,
    required this.total,
    this.cancelling = false,
  });
  final int processed;
  final int total;
  final bool cancelling;
}

class ImportFinished extends ImportState {
  const ImportFinished({
    required this.added,
    required this.existing,
    required this.skipped,
    required this.cancelled,
  });
  final int added;
  final int existing;
  final int skipped;
  final bool cancelled;
}

class ImportFailed extends ImportState {
  const ImportFailed(this.failure);
  final ImportFailure failure;
}

/// Orchestrates TAKEOUT_IMPORT_SPEC: pick → copy → preview → confirm →
/// batched idempotent import → summary.
class ImportController extends Notifier<ImportState> {
  bool _cancelRequested = false;

  @override
  ImportState build() => const ImportIdle();

  AppDatabase get _db => ref.read(appDatabaseProvider);
  TakeoutFilesApi get _files => ref.read(takeoutFilesApiProvider);

  Future<void> pick() async {
    if (state is ImportReading ||
        state is ImportScanning ||
        state is ImportRunning) {
      return;
    }
    state = const ImportReading();
    final PickedTakeout? picked;
    try {
      picked = await _files.pickTakeout();
    } on PlatformException catch (e) {
      state = ImportFailed(_failureForCode(e.code));
      return;
    } on FormatException {
      state = const ImportFailed(ImportFailure.internal);
      return;
    }
    if (picked == null) {
      state = const ImportIdle();
      return;
    }
    if (picked.paths.isEmpty) {
      await _files.clearImportCache();
      state = ImportFailed(
        picked.htmlHistoryEntries > 0
            ? ImportFailure.htmlExport
            : ImportFailure.noWatchHistory,
      );
      return;
    }
    state = ImportScanning(picked.displayName);
    final latest = await _db.latestEventMs();
    final preview = await scanTakeoutFilesInBackground(
      picked.paths,
      latestExistingMs: latest,
    );
    if (preview.acceptedFileCount == 0) {
      await _files.clearImportCache();
      final failure = preview.htmlFileCount > 0 || picked.htmlHistoryEntries > 0
          ? ImportFailure.htmlExport
          : preview.files.any((f) => f.error != null)
          ? ImportFailure.invalidFile
          : ImportFailure.noWatchHistory;
      state = ImportFailed(failure);
      return;
    }
    state = ImportPreviewReady(picked, preview, latest);
  }

  Future<void> confirm() async {
    final current = state;
    if (current is! ImportPreviewReady) return;
    _cancelRequested = false;
    final preview = current.preview;
    final paths = preview.acceptedPaths(current.source.paths);
    final total = preview.events;
    state = ImportRunning(processed: 0, total: total);

    final importId = await _db.createImport(
      sourceDisplayName: current.source.displayName,
      sourceKind: current.source.kind,
      titlePrefix: preview.titlePrefix,
      recordsTotal: preview.records,
      skipped: preview.skipped,
      nowMs: DateTime.now().millisecondsSinceEpoch,
    );
    var added = 0;
    var existing = 0;
    var processed = 0;
    var status = 'completed';
    TakeoutParserWorker? worker;
    try {
      worker = await TakeoutParserWorker.start(
        paths,
        titlePrefix: preview.titlePrefix,
      );
      while (true) {
        if (_cancelRequested) {
          status = 'cancelled';
          break;
        }
        final batch = await worker.next();
        if (batch == null) break;
        final result = await _db.importBatch(importId, batch);
        added += result.added;
        existing += result.existing;
        processed += batch.length;
        state = ImportRunning(
          processed: processed,
          total: total,
          cancelling: _cancelRequested,
        );
      }
    } on FormatException {
      status = 'failed';
    } finally {
      await worker?.dispose();
      await _db.finishImport(
        importId,
        status: status,
        eventsNew: added,
        eventsExisting: existing,
        nowMs: DateTime.now().millisecondsSinceEpoch,
      );
      await _files.clearImportCache();
    }
    if (added > 0) {
      // Detect topics for the new videos in the background.
      unawaited(
        ref
            .read(classificationRunnerProvider.notifier)
            .run()
            .catchError((Object _) {}),
      );
    }
    state = status == 'failed'
        ? const ImportFailed(ImportFailure.invalidFile)
        : ImportFinished(
            added: added,
            existing: existing,
            skipped: preview.skipped,
            cancelled: status == 'cancelled',
          );
  }

  /// Cancels a running import after the current batch, or discards a preview.
  Future<void> cancel() async {
    final current = state;
    if (current is ImportRunning) {
      _cancelRequested = true;
      state = ImportRunning(
        processed: current.processed,
        total: current.total,
        cancelling: true,
      );
    } else if (current is ImportPreviewReady) {
      await _files.clearImportCache();
      state = const ImportIdle();
    }
  }

  void reset() {
    if (state is ImportRunning || state is ImportScanning) return;
    state = const ImportIdle();
  }

  static ImportFailure _failureForCode(String code) => switch (code) {
    'too_large' => ImportFailure.tooLarge,
    'zip_unsafe' => ImportFailure.unsafeArchive,
    'storage_full' => ImportFailure.storageFull,
    'read_failed' => ImportFailure.readFailed,
    _ => ImportFailure.internal,
  };
}

final importControllerProvider =
    NotifierProvider<ImportController, ImportState>(ImportController.new);
