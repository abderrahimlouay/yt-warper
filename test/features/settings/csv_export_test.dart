import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/features/import/domain/watch_record.dart';
import 'package:yt_warper/features/settings/data/csv_export.dart';

void main() {
  group('csvField', () {
    test('plain, quoted and empty values', () {
      expect(csvField(null), '');
      expect(csvField('plain'), 'plain');
      expect(csvField(42), '42');
      expect(csvField('a,b'), '"a,b"');
      expect(csvField('say "hi"'), '"say ""hi"""');
      expect(csvField('line\nbreak'), '"line\nbreak"');
    });

    test('neutralises spreadsheet formulas', () {
      expect(csvField('=HYPERLINK("x")'), '"\'=HYPERLINK(""x"")"');
      expect(csvField('+1'), "'+1");
      expect(csvField('-1'), "'-1");
      expect(csvField('@cmd'), "'@cmd");
    });
  });

  test('writes every event with a header', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final importId = await db.createImport(
      sourceDisplayName: 'x',
      sourceKind: 'file',
      titlePrefix: null,
      recordsTotal: 2,
      skipped: 0,
      nowMs: 0,
    );
    await db.importBatch(importId, [
      for (var i = 0; i < 2; i++)
        WatchRecord(
          eventKey: 'k$i',
          watchedAtUtcMs: 1000 * i,
          rawTime: 'r',
          product: Product.youtube,
          isAd: false,
          videoId: 'AbC_d-1234$i',
          title: i == 0 ? 'Title, with comma' : '=evil()',
          channelKey: 'h:c',
          channelName: 'Chan',
        ),
    ]);
    final dir = await Directory.systemTemp.createTemp('ytw_csv');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/out.csv');
    final rows = await writeEventsCsv(db, file);
    expect(rows, 2);
    final lines = const LineSplitter().convert(await file.readAsString());
    expect(lines.first, csvHeader);
    expect(lines, hasLength(3));
    expect(lines[1], contains('"Title, with comma"'));
    expect(lines[2], contains("'=evil()"));
    expect(lines.join('\n'), isNot(contains('duration')));
  });
}
