import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/features/analytics/domain/analytics_engine.dart';
import 'package:yt_warper/features/analytics/domain/local_clock.dart';
import 'package:yt_warper/features/analytics/domain/period.dart';

/// Europe/Paris rules (CET/CEST): DST from the last Sunday of March 01:00 UTC
/// to the last Sunday of October 01:00 UTC. Exact for the years tested.
class ParisClock implements LocalClock {
  const ParisClock();

  static int _lastSunday(int year, int month) {
    final last = DateTime.utc(year, month + 1, 0);
    return last.day - (last.weekday % 7);
  }

  static bool _isDst(int utcMs) {
    final t = DateTime.fromMillisecondsSinceEpoch(utcMs, isUtc: true);
    final start = DateTime.utc(t.year, 3, _lastSunday(t.year, 3), 1);
    final end = DateTime.utc(t.year, 10, _lastSunday(t.year, 10), 1);
    return !t.isBefore(start) && t.isBefore(end);
  }

  static Duration _offset(int utcMs) => Duration(hours: _isDst(utcMs) ? 2 : 1);

  @override
  DateTime toLocal(int utcMs) => DateTime.fromMillisecondsSinceEpoch(
    utcMs + _offset(utcMs).inMilliseconds,
    isUtc: true,
  );

  @override
  int startOfLocalDayUtcMs(int year, int month, int day) {
    final naive = DateTime.utc(year, month, day).millisecondsSinceEpoch;
    // Offset at local midnight; midnight is never inside a Paris transition.
    final guess = naive - const Duration(hours: 1).inMilliseconds;
    return naive - _offset(guess).inMilliseconds;
  }
}

int utc(int y, int m, int d, [int h = 0, int min = 0]) =>
    DateTime.utc(y, m, d, h, min).millisecondsSinceEpoch;

void main() {
  const utcClock = FixedOffsetClock(Duration.zero);
  const engine = AnalyticsEngine(utcClock);

  // ANALYTICS_SPEC §6 worked example. Topics: AI = 1, History = 2;
  // categories: Technology = 10, History = 20. Channels A=1, B=2, C=3.
  final example = AnalyticsFacts.fromRows([
    (utcMs: utc(2026, 1, 3, 20), video: 1, channel: 1, topic: 1, category: 10),
    (utcMs: utc(2026, 1, 3, 21), video: 1, channel: 1, topic: 1, category: 10),
    (utcMs: utc(2026, 1, 5, 8), video: 2, channel: 2, topic: 2, category: 20),
    (utcMs: utc(2026, 2, 10, 19), video: 3, channel: 1, topic: 1, category: 10),
    (
      utcMs: utc(2026, 2, 11, 19, 30),
      video: null,
      channel: null,
      topic: null,
      category: null,
    ),
    (
      utcMs: utc(2026, 2, 12, 22),
      video: 4,
      channel: 3,
      topic: null,
      category: null,
    ),
  ]);

  group('worked example (ANALYTICS_SPEC §6)', () {
    final s = engine.stats(
      example,
      const CustomPeriod((2026, 1, 1), (2026, 3, 1)),
    );

    test('totals', () {
      expect(s.events, 6); // M1
      expect(s.distinctVideos, 4); // M2
      expect(s.unavailableEvents, 1); // M3
      expect(s.distinctChannels, 3); // M4
      expect(s.activeDays, 5); // M5
      expect(s.eventsPerActiveDay, closeTo(1.2, 1e-9)); // M6
      expect(s.longestStreak, 3); // M7: Feb 10-12
      expect(s.rewatchedVideos, 1); // M8: v1
    });

    test('top channels: A, then B before C by id tiebreak', () {
      expect(s.topChannels.map((c) => c.id), [1, 2, 3]);
      expect(s.topChannels.first, (id: 1, events: 3, videos: 2));
    });

    test('coverage and topic shares', () {
      expect(s.classifiedEvents, 4);
      expect(s.coverage, closeTo(4 / 6, 1e-9)); // M13 = 66.7%
      expect(s.topics.first, (id: 1, events: 3, videos: 2)); // AI 75%
      expect(s.topics.last, (id: 2, events: 1, videos: 1)); // History 25%
    });

    test('month comparison: Feb vs Jan', () {
      final r = engine.compute(example, const MonthPeriod(2026, 2));
      expect(r.current.events, 3);
      expect(r.previous!.events, 3);
    });
  });

  group('time grouping', () {
    test('daily series covers every day of the month with zeros', () {
      final s = engine.stats(example, const MonthPeriod(2026, 2));
      expect(s.dailySeries, isTrue);
      expect(s.series.length, 28);
      expect(s.series[9].count, 1); // Feb 10
      expect(s.series.where((b) => b.count > 0).length, 3);
    });

    test('year and all-time use monthly buckets', () {
      final year = engine.stats(example, const YearPeriod(2026));
      expect(year.series.length, 12);
      expect(year.series[0].count, 3);
      expect(year.series[1].count, 3);
      final all = engine.stats(example, const AllTimePeriod());
      expect(all.series.length, 2);
      expect(all.events, 6);
    });

    test('busiest day/hour/weekday, ties resolve to the earliest', () {
      final s = engine.stats(example, const YearPeriod(2026));
      expect(s.busiestDay!.count, 2);
      expect(s.busiestDay!.start.day, 3);
      expect(s.busiestMonth!.start.month, 1); // Jan and Feb tie at 3
      expect(s.busiestHour, 19);
      expect(s.byHour.reduce((a, b) => a + b), 6);
      expect(s.byWeekday.reduce((a, b) => a + b), 6);
    });

    test('DST: events near midnight land in the local day (Paris)', () {
      const paris = AnalyticsEngine(ParisClock());
      // 2026-03-29 is the spring-forward day. 22:30 UTC on the 29th is
      // 00:30 CEST on the 30th; 22:30 UTC on the 27th is 23:30 CET.
      final f = AnalyticsFacts.fromRows([
        (
          utcMs: utc(2026, 3, 27, 22, 30),
          video: 1,
          channel: 1,
          topic: null,
          category: null,
        ),
        (
          utcMs: utc(2026, 3, 29, 22, 30),
          video: 2,
          channel: 1,
          topic: null,
          category: null,
        ),
        // 22:30 UTC on Mar 31 is 00:30 on Apr 1 in Paris: belongs to April.
        (
          utcMs: utc(2026, 3, 31, 22, 30),
          video: 3,
          channel: 1,
          topic: null,
          category: null,
        ),
      ]);
      final march = paris.stats(f, const MonthPeriod(2026, 3));
      expect(march.events, 2);
      expect(march.series[26].count, 1); // Mar 27
      expect(march.series[29].count, 1); // Mar 30
      expect(march.series[28].count, 0); // Mar 29
      expect(march.byHour[0], 1);
      expect(march.byHour[23], 1);
      expect(paris.stats(f, const MonthPeriod(2026, 4)).events, 1);
    });

    test('fall-back day has 25 hours and still one bucket', () {
      const paris = AnalyticsEngine(ParisClock());
      // 2026-10-25: 00:30 UTC = 02:30 CEST, 01:30 UTC = 02:30 CET.
      final f = AnalyticsFacts.fromRows([
        (
          utcMs: utc(2026, 10, 25, 0, 30),
          video: 1,
          channel: 1,
          topic: null,
          category: null,
        ),
        (
          utcMs: utc(2026, 10, 25, 1, 30),
          video: 2,
          channel: 1,
          topic: null,
          category: null,
        ),
      ]);
      final s = paris.stats(f, const MonthPeriod(2026, 10));
      expect(s.series[24].count, 2);
      expect(s.byHour[2], 2);
      expect(s.activeDays, 1);
    });

    test('empty period', () {
      final s = engine.stats(example, const MonthPeriod(2025, 6));
      expect(s.isEmpty, isTrue);
      expect(s.busiestDay, isNull);
      expect(s.coverage, 0);
      expect(s.series.every((b) => b.count == 0), isTrue);
    });

    test('custom period previous has equal length', () {
      const p = CustomPeriod((2026, 2, 10), (2026, 2, 20));
      expect(p.previous, const CustomPeriod((2026, 1, 31), (2026, 2, 10)));
      expect(const MonthPeriod(2026, 1).previous, const MonthPeriod(2025, 12));
    });
  });

  group('topic dynamics (ANALYTICS_SPEC §4)', () {
    List<({int utcMs, int? video, int? channel, int? topic, int? category})>
    evs(int topic, int y, int m, int count, {int startVideo = 0}) => [
      for (var i = 0; i < count; i++)
        (
          utcMs: utc(y, m, 1 + i % 27, 12),
          video: startVideo + i,
          channel: 1,
          topic: topic,
          category: 100,
        ),
    ];

    test('new needs a first appearance in the period and 3 events', () {
      final f = AnalyticsFacts.fromRows([
        ...evs(1, 2026, 1, 10),
        ...evs(2, 2026, 2, 3, startVideo: 100),
        ...evs(3, 2026, 2, 2, startVideo: 200),
        ...evs(1, 2026, 2, 5, startVideo: 300),
      ]);
      final d = engine.dynamics(f, const MonthPeriod(2026, 2));
      expect(d.newTopics, [2]); // 3 events; topic 3 has only 2
    });

    test('returning needs a gap of more than 90 days', () {
      final f = AnalyticsFacts.fromRows([
        ...evs(1, 2025, 9, 5),
        ...evs(1, 2026, 2, 4, startVideo: 50),
        ...evs(2, 2026, 1, 5, startVideo: 100),
        ...evs(2, 2026, 2, 4, startVideo: 150),
      ]);
      final d = engine.dynamics(f, const MonthPeriod(2026, 2));
      expect(d.returning, [1]);
    });

    test('emerging and declining at a 2x smoothed share change', () {
      final f = AnalyticsFacts.fromRows([
        // Jan: topic 1 = 30, topic 2 = 10. Feb: topic 1 = 2, topic 2 = 38.
        // Topic 2: ln(39/42) - ln(11/42) = 1.27 >= ln 2 (emerging).
        // A topic going from 50% to 95% would NOT qualify: shares cannot
        // double past 100%, which the spec's smoothed ratio reflects.
        ...evs(1, 2026, 1, 30),
        ...evs(2, 2026, 1, 10, startVideo: 100),
        ...evs(1, 2026, 2, 2, startVideo: 200),
        ...evs(2, 2026, 2, 38, startVideo: 300),
      ]);
      final d = engine.dynamics(f, const MonthPeriod(2026, 2));
      expect(d.emerging, [2]);
      expect(d.declining, [1]);
      expect(d.distinctive, 2);
      expect(d.distinctiveLift, greaterThan(1));
    });

    test('recurring across active months', () {
      final f = AnalyticsFacts.fromRows([
        for (var m = 1; m <= 6; m++) ...evs(1, 2026, m, 2, startVideo: m * 10),
        ...evs(2, 2026, 6, 5, startVideo: 500),
      ]);
      final d = engine.dynamics(f, const YearPeriod(2026));
      expect(d.recurring, contains(1));
      expect(d.recurring, isNot(contains(2)));
    });

    test('all-time has no new, returning or trend lists', () {
      final d = engine.dynamics(example, const AllTimePeriod());
      expect(d.newTopics, isEmpty);
      expect(d.emerging, isEmpty);
      expect(d.distinctive, isNull);
    });
  });
}
