@Tags(['perf'])
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/features/import/data/takeout_scanner.dart';

import '../support/synthetic_takeout.dart';

/// Host-side import benchmark (TESTING_STRATEGY §8). Excluded from the default
/// run; execute with `flutter test --tags perf --run-skipped`. Uses an on-disk database so
/// the numbers include real SQLite I/O.
void main() {
  for (final n in [100000, 500000]) {
    test('import $n synthetic records', () async {
      final dir = await Directory.systemTemp.createTemp('ytw_perf');
      addTearDown(() => dir.delete(recursive: true));
      final json = File('${dir.path}/watch-history.json');
      await json.writeAsString(
        SyntheticTakeout.encode(SyntheticTakeout(seed: n).history(n)),
      );
      final db = AppDatabase(NativeDatabase(File('${dir.path}/perf.db')));
      addTearDown(db.close);

      final total = Stopwatch()..start();
      final preview = await scanTakeoutFilesInBackground([json.path]);
      final scanMs = total.elapsedMilliseconds;
      final importId = await db.createImport(
        sourceDisplayName: 'perf',
        sourceKind: 'file',
        titlePrefix: preview.titlePrefix,
        recordsTotal: preview.records,
        skipped: preview.skipped,
        nowMs: 0,
      );
      final worker = await TakeoutParserWorker.start([
        json.path,
      ], titlePrefix: preview.titlePrefix);
      var added = 0;
      try {
        while (true) {
          final batch = await worker.next();
          if (batch == null) break;
          added += (await db.importBatch(importId, batch)).added;
        }
      } finally {
        await worker.dispose();
      }
      total.stop();
      final page = Stopwatch()..start();
      await db.historyPage(const HistoryFilter());
      await db.watchLibraryStats().first;
      page.stop();

      expect(added, n);
      // ignore: avoid_print
      print(
        'perf n=$n file=${(json.lengthSync() / 1e6).toStringAsFixed(1)}MB '
        'scan=${scanMs}ms total=${total.elapsedMilliseconds}ms '
        'firstPage+stats=${page.elapsedMilliseconds}ms '
        'db=${(File('${dir.path}/perf.db').lengthSync() / 1e6).toStringAsFixed(1)}MB',
      );
    }, timeout: const Timeout(Duration(minutes: 20)));
  }
}
