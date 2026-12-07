@Tags(['perf'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/features/analytics/domain/analytics_engine.dart';
import 'package:yt_warper/features/analytics/domain/local_clock.dart';
import 'package:yt_warper/features/analytics/domain/period.dart';

/// Analytics engine benchmark (TESTING_STRATEGY §8). Run with
/// `flutter test --tags perf --run-skipped`.
void main() {
  for (final n in [100000, 500000]) {
    test('analytics over $n events', () {
      final end = DateTime.utc(2027).millisecondsSinceEpoch;
      final facts = AnalyticsFacts.fromRows([
        for (var i = 0; i < n; i++)
          (
            utcMs: end - i * 17 * 60 * 1000,
            video: i % 30000,
            channel: i % 800,
            topic: i % 5 == 0 ? null : i % 60,
            category: i % 5 == 0 ? null : i % 12,
          ),
      ]);
      const engine = AnalyticsEngine(DeviceClock());
      final sw = Stopwatch()..start();
      engine.compute(facts, const YearPeriod(2026));
      final year = sw.elapsedMilliseconds;
      sw.reset();
      engine.compute(facts, const AllTimePeriod());
      final all = sw.elapsedMilliseconds;
      sw.reset();
      engine.compute(facts, const MonthPeriod(2026, 6));
      final month = sw.elapsedMilliseconds;
      // ignore: avoid_print
      print('analytics n=$n year=${year}ms all=${all}ms month=${month}ms');
    });
  }
}
