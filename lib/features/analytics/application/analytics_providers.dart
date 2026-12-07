import 'dart:async';
import 'dart:isolate';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../../classification/data/classification_store.dart';
import '../data/analytics_queries.dart';
import '../domain/analytics_engine.dart';
import '../domain/local_clock.dart';
import '../domain/period.dart';

/// User preferences that change what statistics include.
class StatsSettings {
  const StatsSettings({
    this.includeMusic = false,
    this.showSensitiveInWrapped = false,
    this.themeMode = 'system',
  });

  factory StatsSettings.fromMap(Map<String, String> m) => StatsSettings(
    includeMusic: m['include_music'] == 'true',
    showSensitiveInWrapped: m['show_sensitive_in_wrapped'] == 'true',
    themeMode: m['theme_mode'] ?? 'system',
  );

  /// ANALYTICS_SPEC §1 / OPEN_QUESTIONS Q3 (default off).
  final bool includeMusic;

  /// PRIVACY_AND_SECURITY §2 (default off).
  final bool showSensitiveInWrapped;

  /// system / dark / light
  final String themeMode;
}

final settingsProvider = StreamProvider<StatsSettings>(
  (ref) =>
      ref.watch(appDatabaseProvider).watchSettings().map(StatsSettings.fromMap),
);

final includeMusicProvider = Provider<bool>(
  (ref) => ref.watch(settingsProvider).value?.includeMusic ?? false,
);

/// Increments whenever analytics inputs change in the database. Bursts of
/// changes (an import or classification writes many batches) are coalesced
/// so analytics are recomputed once.
final analyticsRevisionProvider = StreamProvider<int>((ref) {
  var n = 0;
  final out = StreamController<int>();
  Timer? timer;
  final sub = ref.watch(appDatabaseProvider).watchAnalyticsInputs().listen((_) {
    if (n == 0) {
      out.add(++n); // first value immediately
      return;
    }
    timer?.cancel();
    timer = Timer(const Duration(milliseconds: 400), () => out.add(++n));
  });
  ref.onDispose(() {
    timer?.cancel();
    sub.cancel();
    out.close();
  });
  return out.stream;
});

final topicInfoProvider = FutureProvider<Map<int, TopicInfo>>((ref) {
  ref.watch(analyticsRevisionProvider);
  return ref.watch(appDatabaseProvider).topicInfo();
});

final channelNamesProvider = FutureProvider<Map<int, String>>((ref) {
  ref.watch(analyticsRevisionProvider);
  return ref.watch(appDatabaseProvider).channelNames();
});

final analyticsFactsProvider = FutureProvider<AnalyticsFacts>((ref) async {
  ref.watch(analyticsRevisionProvider);
  final includeMusic = ref.watch(includeMusicProvider);
  final facts = await ref
      .watch(appDatabaseProvider)
      .analyticsFacts(includeMusic: includeMusic);
  // Local-time fields are computed once, off the UI isolate.
  return Isolate.run(
    () => facts.localize(const DeviceClock()),
    debugName: 'analytics-localize',
  );
});

/// Computes all metrics for a period off the UI isolate. Uses the device
/// timezone (ANALYTICS_SPEC §5).
final analyticsResultProvider = FutureProvider.family<AnalyticsResult, Period>((
  ref,
  period,
) async {
  final facts = await ref.watch(analyticsFactsProvider.future);
  return Isolate.run(
    () => const AnalyticsEngine(DeviceClock()).compute(facts, period),
    debugName: 'analytics',
  );
});

/// UTC bounds of a period for SQL queries; all-time covers everything.
({int from, int to}) periodUtcBounds(Period p) {
  if (p is AllTimePeriod) return (from: 0, to: 1 << 62);
  const clock = DeviceClock();
  final (y1, m1, d1) = p.start;
  final (y2, m2, d2) = p.end;
  return (
    from: clock.startOfLocalDayUtcMs(y1, m1, d1),
    to: clock.startOfLocalDayUtcMs(y2, m2, d2),
  );
}

final topTagsProvider = FutureProvider.family<List<TagCount>, Period>((
  ref,
  period,
) {
  ref.watch(analyticsRevisionProvider);
  final b = periodUtcBounds(period);
  return ref
      .watch(appDatabaseProvider)
      .topTags(
        fromUtcMs: b.from,
        toUtcMs: b.to,
        includeMusic: ref.watch(includeMusicProvider),
      );
});

/// The period shown on Overview and Interests. Defaults to the year of the
/// most recent event.
class SelectedPeriod extends Notifier<Period> {
  @override
  Period build() {
    final latest = ref.read(libraryStatsProvider).value?.latestMs;
    final year = latest == null
        ? DateTime.now().year
        : DateTime.fromMillisecondsSinceEpoch(latest).year;
    return YearPeriod(year);
  }

  void set(Period p) => state = p;
}

final selectedPeriodProvider = NotifierProvider<SelectedPeriod, Period>(
  SelectedPeriod.new,
);
