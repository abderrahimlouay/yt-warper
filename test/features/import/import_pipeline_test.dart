import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/features/import/data/takeout_scanner.dart';
import 'package:yt_warper/features/import/domain/watch_record.dart';

import '../../support/synthetic_takeout.dart';

late Directory tmp;

Future<String> writeFile(String name, String content) async {
  final f = File('${tmp.path}/$name');
  await f.writeAsString(content);
  return f.path;
}

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

/// Runs the same steps as the app's import controller.
Future<({int added, int existing})> runImport(
  AppDatabase db,
  List<String> paths, {
  String name = 'test.json',
}) async {
  final preview = await scanTakeoutFiles(paths);
  final accepted = preview.acceptedPaths(paths);
  final importId = await db.createImport(
    sourceDisplayName: name,
    sourceKind: 'json',
    titlePrefix: preview.titlePrefix,
    recordsTotal: preview.records,
    skipped: preview.skipped,
    nowMs: 0,
  );
  final worker = await TakeoutParserWorker.start(
    accepted,
    titlePrefix: preview.titlePrefix,
    batchSize: 97,
  );
  var added = 0;
  var existing = 0;
  try {
    while (true) {
      final batch = await worker.next();
      if (batch == null) break;
      final r = await db.importBatch(importId, batch);
      added += r.added;
      existing += r.existing;
    }
  } finally {
    await worker.dispose();
  }
  await db.finishImport(
    importId,
    status: 'completed',
    eventsNew: added,
    eventsExisting: existing,
    nowMs: 1,
  );
  return (added: added, existing: existing);
}

/// Canonical, order-independent dump of the stored data.
Future<List<String>> dump(AppDatabase db) async {
  final rows = await db
      .customSelect(
        'SELECT e.event_key, e.watched_at_utc, e.product, e.is_ad, '
        'v.video_key, v.current_title, c.channel_key, c.name '
        'FROM watch_events e LEFT JOIN videos v ON v.id = e.video_id '
        'LEFT JOIN channels c ON c.id = v.channel_id ORDER BY e.event_key',
      )
      .get();
  return [for (final r in rows) jsonEncode(r.data)];
}

void main() {
  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('ytw_import_test');
  });
  tearDown(() async {
    await tmp.delete(recursive: true);
  });

  test('preview counts, prefix detection and file classification', () async {
    final gen = SyntheticTakeout();
    final watch = gen.history(500);
    final search = [for (var i = 0; i < 50; i++) gen.search(ms: i * 1000)];
    final paths = [
      await writeFile('watch-history.json', jsonEncode(watch)),
      await writeFile('search-history.json', jsonEncode(search)),
      await writeFile('watch-history.html', '<!DOCTYPE html><html></html>'),
      await writeFile('broken.json', '[{"time": "2026-01-01T00:00:00Z"'),
    ];
    final p = await scanTakeoutFiles(paths);
    expect(p.titlePrefix, 'Watched');
    expect(p.acceptedFileCount, 1);
    expect(p.acceptedPaths(paths), [paths.first]);
    expect(p.htmlFileCount, 1);
    expect(p.files[3].error, isNotNull);
    expect(p.records, 500);
    expect(p.events, 500);
    final removed = watch.where((r) => !r.containsKey('titleUrl')).length;
    final ads = watch.where((r) => r.containsKey('details')).length;
    expect(p.unavailableVideoEvents, removed);
    expect(p.ads, ads);
    expect(p.musicEvents, greaterThan(0));
    expect(p.earliestMs, lessThan(p.latestMs!));
  });

  test('imports, and re-importing the same file adds nothing', () async {
    final db = memoryDb();
    addTearDown(db.close);
    final path = await writeFile(
      'a.json',
      jsonEncode(SyntheticTakeout().history(1000)),
    );
    final first = await runImport(db, [path]);
    expect(first.added, 1000);
    final before = await dump(db);

    final second = await runImport(db, [path]);
    expect(second.added, 0);
    expect(second.existing, 1000);
    expect(await dump(db), before);

    final stats = await db.watchLibraryStats().first;
    expect(stats.youtubeEvents + stats.musicEvents + stats.adEvents, 1000);
  });

  test('overlapping exports merge to the union, in any order', () async {
    final all = SyntheticTakeout(seed: 7).history(1200);
    // Takeout is newest first; an older export is a suffix of a newer one.
    final older = all.sublist(240); // 960 records
    final newer = all.sublist(0, 1000); // 1000 records, 760 shared
    final pOld = await writeFile('old.json', jsonEncode(older));
    final pNew = await writeFile('new.json', jsonEncode(newer));

    final db1 = memoryDb();
    final db2 = memoryDb();
    addTearDown(db1.close);
    addTearDown(db2.close);

    final a1 = await runImport(db1, [pOld]);
    final a2 = await runImport(db1, [pNew]);
    expect(a1.added, 960);
    expect(a2.added, 240);
    expect(a2.existing, 760);

    await runImport(db2, [pNew]);
    await runImport(db2, [pOld]);
    expect(await dump(db1), await dump(db2));
    expect((await dump(db1)).length, 1200);
  });

  test('live library stats update after an import and a deletion', () async {
    final db = memoryDb();
    addTearDown(db.close);
    final path = await writeFile(
      'live.json',
      jsonEncode(SyntheticTakeout().history(200)),
    );
    final emitted = <LibraryStats>[];
    final sub = db.watchLibraryStats().listen(emitted.add);
    addTearDown(sub.cancel);
    await pumpEventQueue();
    expect(emitted.last.isEmpty, isTrue);

    await runImport(db, [path]);
    await pumpEventQueue();
    expect(emitted.last.isEmpty, isFalse);

    final imports = await db.watchImports().first;
    await db.deleteImport(imports.single.id);
    await pumpEventQueue();
    expect(emitted.last.isEmpty, isTrue);
  });

  test('duplicate records inside one file count once', () async {
    final gen = SyntheticTakeout();
    final rec = gen.watch(ms: 1700000000000);
    final path = await writeFile('dup.json', jsonEncode([rec, rec, rec]));
    final db = memoryDb();
    addTearDown(db.close);
    final r = await runImport(db, [path]);
    expect(r.added, 1);
  });

  test('deleting an import removes only events unique to it', () async {
    final all = SyntheticTakeout(seed: 3).history(300);
    final pA = await writeFile('a.json', jsonEncode(all.sublist(0, 200)));
    final pB = await writeFile('b.json', jsonEncode(all.sublist(100)));
    final db = memoryDb();
    addTearDown(db.close);
    await runImport(db, [pA]);
    await runImport(db, [pB]);
    final imports = await db.watchImports().first;
    final importA = imports.firstWhere((i) => i.id == 1);

    final removed = await db.deleteImport(importA.id);
    expect(removed, 100);
    expect((await dump(db)).length, 200);

    // Orphans are cleaned: every video has at least one event.
    final orphans = await db
        .customSelect(
          'SELECT COUNT(*) AS n FROM videos WHERE id NOT IN '
          '(SELECT video_id FROM watch_events WHERE video_id IS NOT NULL)',
        )
        .getSingle();
    expect(orphans.read<int>('n'), 0);
  });

  test('current title follows the most recent event', () async {
    final gen = SyntheticTakeout();
    const id = 'AbC_d-12345';
    final recs = [
      gen.watch(ms: 2000, videoId: id, title: 'New Title', channel: 0),
      gen.watch(ms: 1000, videoId: id, title: 'Old Title', channel: 0),
    ];
    final path = await writeFile('t.json', jsonEncode(recs));
    final db = memoryDb();
    addTearDown(db.close);
    await runImport(db, [path]);
    final page = await db.historyPage(const HistoryFilter());
    expect(page.first.title, 'New Title');
    final detail = await db.videoDetail(page.first.videoId!);
    expect(detail!.titles, containsAll(['New Title', 'Old Title']));
    expect(detail.eventTimesUtcMs, [2000, 1000]);
  });

  test('history paging, search and filters', () async {
    final gen = SyntheticTakeout(seed: 11);
    final recs = [
      ...gen.history(250),
      gen.watch(
        ms: 5,
        videoId: 'Needle_0001',
        title: 'Unique needle_100% video',
        channel: 2,
      ),
    ];
    final path = await writeFile('h.json', jsonEncode(recs));
    final db = memoryDb();
    addTearDown(db.close);
    await runImport(db, [path]);

    // Keyset paging returns every non-ad event exactly once, newest first.
    final seen = <int>[];
    ({int ms, int id})? cursor;
    while (true) {
      final page = await db.historyPage(
        const HistoryFilter(),
        after: cursor,
        limit: 40,
      );
      if (page.isEmpty) break;
      seen.addAll(page.map((e) => e.eventId));
      cursor = (ms: page.last.watchedAtUtcMs, id: page.last.eventId);
    }
    final nonAds = recs.where((r) => !r.containsKey('details')).length;
    expect(seen.length, nonAds);
    expect(seen.toSet().length, seen.length);

    final hits = await db.historyPage(
      const HistoryFilter(search: 'needle_100%'),
    );
    expect(hits.single.title, 'Unique needle_100% video');
    // LIKE wildcards in the query are literal.
    expect(
      await db.historyPage(const HistoryFilter(search: 'needle_1000')),
      isEmpty,
    );

    final musicOnly = await db.historyPage(
      const HistoryFilter(includeYoutube: false),
      limit: 1000,
    );
    expect(musicOnly, isNotEmpty);
    expect(musicOnly.every((e) => e.product == Product.youtubeMusic), isTrue);

    final withAds = await db.historyPage(
      const HistoryFilter(includeAds: true),
      limit: 1000,
    );
    expect(withAds.any((e) => e.isAd), isTrue);
  });

  test('delete all data empties every table', () async {
    final path = await writeFile(
      'x.json',
      jsonEncode(SyntheticTakeout().history(50)),
    );
    final db = memoryDb();
    addTearDown(db.close);
    await runImport(db, [path]);
    await db.deleteAllData();
    for (final table in [
      'watch_events',
      'videos',
      'channels',
      'video_titles',
      'imports',
      'event_import_sources',
    ]) {
      final n = await db
          .customSelect('SELECT COUNT(*) AS n FROM $table')
          .getSingle();
      expect(n.read<int>('n'), 0, reason: table);
    }
  });
}
