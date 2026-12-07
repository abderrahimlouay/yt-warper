import 'package:material_ui/material_ui.dart';

/// Locale-aware formatting helpers built on [MaterialLocalizations], so no
/// extra dependency is needed.
String formatCount(BuildContext context, int n) =>
    MaterialLocalizations.of(context).formatDecimal(n);

String formatDate(BuildContext context, int utcMs) =>
    MaterialLocalizations.of(context).formatShortDate(
      DateTime.fromMillisecondsSinceEpoch(utcMs, isUtc: true).toLocal(),
    );

String formatTime(BuildContext context, int utcMs) {
  final local = DateTime.fromMillisecondsSinceEpoch(
    utcMs,
    isUtc: true,
  ).toLocal();
  return MaterialLocalizations.of(context).formatTimeOfDay(
    TimeOfDay.fromDateTime(local),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );
}

String formatDateTime(BuildContext context, int utcMs) =>
    '${formatDate(context, utcMs)}, ${formatTime(context, utcMs)}';

/// "1 video", "2 videos" with locale-aware number formatting.
String countNoun(
  BuildContext context,
  int n,
  String singular, [
  String? plural,
]) =>
    '${formatCount(context, n)} ${n == 1 ? singular : (plural ?? '${singular}s')}';
