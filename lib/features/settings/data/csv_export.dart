import 'dart:convert';
import 'dart:io';

import '../../../core/database/app_database.dart';

/// Escapes one CSV field (RFC 4180). Values that a spreadsheet would treat as
/// a formula are prefixed with an apostrophe to prevent formula injection
/// from imported titles.
String csvField(Object? value) {
  if (value == null) return '';
  var s = value.toString();
  if (s.isNotEmpty && '=+-@\t\r'.contains(s[0])) s = "'$s";
  if (s.contains(RegExp(r'[",\r\n]'))) {
    s = '"${s.replaceAll('"', '""')}"';
  }
  return s;
}

const String csvHeader =
    'watched_at_utc,product,is_ad,youtube_video_id,title,channel';

/// Writes every watch event to [file] as CSV, streaming page by page.
/// Contains only what was imported; no derived duration (ANALYTICS_SPEC §2).
Future<int> writeEventsCsv(AppDatabase db, File file) async {
  await file.parent.create(recursive: true);
  final sink = file.openWrite(encoding: utf8);
  var rows = 0;
  try {
    sink.writeln(csvHeader);
    await for (final page in db.exportRows()) {
      for (final r in page) {
        sink.writeln(
          [
            DateTime.fromMillisecondsSinceEpoch(
              r.watchedAtUtcMs,
              isUtc: true,
            ).toIso8601String(),
            r.product.dbValue,
            r.isAd ? 1 : 0,
            r.youtubeVideoId,
            r.title,
            r.channelName,
          ].map(csvField).join(','),
        );
        rows++;
      }
    }
  } finally {
    await sink.close();
  }
  return rows;
}
