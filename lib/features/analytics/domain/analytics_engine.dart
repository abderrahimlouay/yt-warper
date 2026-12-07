import 'dart:math' as math;
import 'dart:typed_data';

import 'local_clock.dart';
import 'period.dart';

/// Compact, sorted (ascending time) event table for analytics. Missing
/// values are -1. Events already passed the base filter (no ads, chosen
/// products) — ANALYTICS_SPEC §1.
class AnalyticsFacts {
  AnalyticsFacts({
    required this.utcMs,
    required this.video,
    required this.channel,
    required this.topic,
    required this.category,
  });

  factory AnalyticsFacts.fromRows(
    List<({int utcMs, int? video, int? channel, int? topic, int? category})>
    rows,
  ) {
    final sorted = [...rows]..sort((a, b) => a.utcMs.compareTo(b.utcMs));
    final n = sorted.length;
    final f = AnalyticsFacts(
      utcMs: Int64List(n),
      video: Int32List(n),
      channel: Int32List(n),
      topic: Int32List(n),
      category: Int32List(n),
    );
    for (var i = 0; i < n; i++) {
      final r = sorted[i];
      f.utcMs[i] = r.utcMs;
      f.video[i] = r.video ?? -1;
      f.channel[i] = r.channel ?? -1;
      f.topic[i] = r.topic ?? -1;
      f.category[i] = r.category ?? -1;
    }
    return f;
  }

  final Int64List utcMs;
  final Int32List video;
  final Int32List channel;

  /// Effective topic node (a topic, or a category when only the category is
  /// known).
  final Int32List topic;
  final Int32List category;

  int get length => utcMs.length;

  // Local calendar fields, computed once per clock (see [localize]).
  LocalClock? _clock;
  late Int32List localDay;
  late Int32List localMonth;
  late Uint8List localHour;
  late Uint8List localWeekday;

  /// Converts every timestamp to local calendar fields once, so repeated
  /// period computations avoid per-event DateTime work. Idempotent per clock.
  AnalyticsFacts localize(LocalClock clock) {
    if (_clock == clock) return this;
    final n = length;
    localDay = Int32List(n);
    localMonth = Int32List(n);
    localHour = Uint8List(n);
    localWeekday = Uint8List(n);
    for (var i = 0; i < n; i++) {
      final local = clock.toLocal(utcMs[i]);
      localDay[i] =
          DateTime.utc(
            local.year,
            local.month,
            local.day,
          ).millisecondsSinceEpoch ~/
          Duration.millisecondsPerDay;
      localMonth[i] = local.year * 12 + local.month - 1;
      localHour[i] = local.hour;
      localWeekday[i] = local.weekday;
    }
    _clock = clock;
    return this;
  }

  /// First index with time >= [ms].
  int lowerBound(int ms) {
    var lo = 0;
    var hi = length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (utcMs[mid] < ms) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return lo;
  }
}

typedef Bucket = ({DateTime start, int count});
typedef Ranked = ({int id, int events, int videos});

/// Metrics for one period (ANALYTICS_SPEC §3). Every field is a count or a
/// ratio of counts; nothing estimates watch time.
class PeriodStats {
  const PeriodStats({
    required this.events,
    required this.distinctVideos,
    required this.unavailableEvents,
    required this.distinctChannels,
    required this.activeDays,
    required this.longestStreak,
    required this.rewatchedVideos,
    required this.busiestDay,
    required this.busiestMonth,
    required this.busiestWeekday,
    required this.busiestHour,
    required this.series,
    required this.dailySeries,
    required this.byHour,
    required this.byWeekday,
    required this.topChannels,
    required this.classifiedEvents,
    required this.topics,
    required this.categories,
    required this.firstEventUtcMs,
    required this.lastEventUtcMs,
  });

  /// M1
  final int events;

  /// M2
  final int distinctVideos;

  /// M3
  final int unavailableEvents;

  /// M4
  final int distinctChannels;

  /// M5
  final int activeDays;

  /// M7
  final int longestStreak;

  /// M8
  final int rewatchedVideos;

  /// M9 (ties resolved to the earliest)
  final Bucket? busiestDay;
  final Bucket? busiestMonth;

  /// 1 = Monday … 7 = Sunday.
  final int? busiestWeekday;
  final int? busiestHour;

  /// M10: daily or monthly buckets, zeros included.
  final List<Bucket> series;
  final bool dailySeries;
  final List<int> byHour;

  /// Index 0 = Monday.
  final List<int> byWeekday;

  /// M11, ranked by events then distinct videos then id.
  final List<Ranked> topChannels;

  /// M13 numerator.
  final int classifiedEvents;

  /// M14 per topic node; `videos` = distinct videos.
  final List<Ranked> topics;
  final List<Ranked> categories;
  final int? firstEventUtcMs;
  final int? lastEventUtcMs;

  /// M6
  double get eventsPerActiveDay => activeDays == 0 ? 0 : events / activeDays;

  /// M13
  double get coverage => events == 0 ? 0 : classifiedEvents / events;

  bool get isEmpty => events == 0;
}

/// Topic dynamics for a period (ANALYTICS_SPEC §4). Lists hold topic node ids.
class TopicDynamics {
  const TopicDynamics({
    required this.newTopics,
    required this.returning,
    required this.emerging,
    required this.declining,
    required this.recurring,
    required this.distinctive,
    required this.distinctiveLift,
  });

  final List<int> newTopics;
  final List<int> returning;
  final List<int> emerging;
  final List<int> declining;
  final List<int> recurring;
  final int? distinctive;
  final double? distinctiveLift;

  static const empty = TopicDynamics(
    newTopics: [],
    returning: [],
    emerging: [],
    declining: [],
    recurring: [],
    distinctive: null,
    distinctiveLift: null,
  );
}

class AnalyticsResult {
  const AnalyticsResult({
    required this.period,
    required this.current,
    required this.previous,
    required this.dynamics,
  });

  final Period period;
  final PeriodStats current;

  /// Null for all-time.
  final PeriodStats? previous;
  final TopicDynamics dynamics;
}

/// Versioned thresholds (ANALYTICS_SPEC §4). Shown in "About this number".
class AnalyticsThresholds {
  static const int version = 1;
  static const int newMinEvents = 3;
  static const int returningMinEvents = 3;
  static const int returningGapDays = 90;
  static const int trendMinEvents = 5;
  static const double trendLogRatio = math.ln2;
  static const double recurringMonthShare = 0.5;
  static const int recurringMinActiveMonths = 3;
  static const int distinctiveMinEvents = 5;
  static const double distinctiveMinShare = 0.03;
  static const int topListSize = 10;
}

class AnalyticsEngine {
  const AnalyticsEngine(this.clock);

  final LocalClock clock;

  static int _dayNumber(DateTime local) =>
      DateTime.utc(local.year, local.month, local.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;

  static DateTime _monthStart(int key) => DateTime(key ~/ 12, key % 12 + 1);

  ({int from, int to}) _bounds(AnalyticsFacts f, Period p) {
    if (p is AllTimePeriod) return (from: 0, to: f.length);
    final (y1, m1, d1) = p.start;
    final (y2, m2, d2) = p.end;
    return (
      from: f.lowerBound(clock.startOfLocalDayUtcMs(y1, m1, d1)),
      to: f.lowerBound(clock.startOfLocalDayUtcMs(y2, m2, d2)),
    );
  }

  AnalyticsResult compute(AnalyticsFacts f, Period period) {
    f.localize(clock);
    final current = stats(f, period);
    final previous = period is AllTimePeriod ? null : stats(f, period.previous);
    return AnalyticsResult(
      period: period,
      current: current,
      previous: previous,
      dynamics: dynamics(f, period),
    );
  }

  PeriodStats stats(AnalyticsFacts f, Period period) {
    f.localize(clock);
    final (:from, :to) = _bounds(f, period);
    final videoCounts = <int, int>{};
    final channelEvents = <int, int>{};
    final channelVideos = <int, Set<int>>{};
    final topicEvents = <int, int>{};
    final topicVideos = <int, Set<int>>{};
    final categoryEvents = <int, int>{};
    final categoryVideos = <int, Set<int>>{};
    final dayCounts = <int, int>{};
    final monthCounts = <int, int>{};
    final byHour = List<int>.filled(24, 0);
    final byWeekday = List<int>.filled(7, 0);
    var unavailable = 0;
    var classified = 0;

    for (var i = from; i < to; i++) {
      dayCounts.update(f.localDay[i], (n) => n + 1, ifAbsent: () => 1);
      monthCounts.update(f.localMonth[i], (n) => n + 1, ifAbsent: () => 1);
      byHour[f.localHour[i]]++;
      byWeekday[f.localWeekday[i] - 1]++;
      final v = f.video[i];
      if (v < 0) {
        unavailable++;
      } else {
        videoCounts.update(v, (n) => n + 1, ifAbsent: () => 1);
      }
      final c = f.channel[i];
      if (c >= 0) {
        channelEvents.update(c, (n) => n + 1, ifAbsent: () => 1);
        if (v >= 0) (channelVideos[c] ??= {}).add(v);
      }
      final t = f.topic[i];
      if (t >= 0) {
        classified++;
        topicEvents.update(t, (n) => n + 1, ifAbsent: () => 1);
        if (v >= 0) (topicVideos[t] ??= {}).add(v);
        final cat = f.category[i];
        if (cat >= 0) {
          categoryEvents.update(cat, (n) => n + 1, ifAbsent: () => 1);
          if (v >= 0) (categoryVideos[cat] ??= {}).add(v);
        }
      }
    }

    final events = to - from;

    // Longest run of consecutive active days.
    final days = dayCounts.keys.toList()..sort();
    var longest = 0;
    var run = 0;
    for (var i = 0; i < days.length; i++) {
      run = i > 0 && days[i] == days[i - 1] + 1 ? run + 1 : 1;
      if (run > longest) longest = run;
    }

    Bucket? busiest(Map<int, int> counts, DateTime Function(int) toDate) {
      int? bestKey;
      var best = 0;
      for (final k in counts.keys.toList()..sort()) {
        if (counts[k]! > best) {
          best = counts[k]!;
          bestKey = k;
        }
      }
      return bestKey == null ? null : (start: toDate(bestKey), count: best);
    }

    int? argmax(List<int> xs) {
      var best = 0;
      int? idx;
      for (var i = 0; i < xs.length; i++) {
        if (xs[i] > best) {
          best = xs[i];
          idx = i;
        }
      }
      return idx;
    }

    // Series with zero-filled buckets.
    final series = <Bucket>[];
    final daily = period.dailyBuckets;
    if (events > 0 || period is! AllTimePeriod) {
      if (daily) {
        final (y, m, d) = period.start;
        final (ey, em, ed) = period.end;
        final first = _dayNumber(DateTime(y, m, d));
        final last = _dayNumber(DateTime(ey, em, ed));
        for (var n = first; n < last; n++) {
          final date = DateTime.fromMillisecondsSinceEpoch(
            n * Duration.millisecondsPerDay,
            isUtc: true,
          );
          series.add((
            start: DateTime(date.year, date.month, date.day),
            count: dayCounts[n] ?? 0,
          ));
        }
      } else {
        int firstKey;
        int lastKey;
        if (period is AllTimePeriod) {
          firstKey = f.localMonth[from];
          lastKey = f.localMonth[to - 1];
        } else {
          final (y, m, _) = period.start;
          final (ey, em, ed) = period.end;
          firstKey = y * 12 + m - 1;
          lastKey = ey * 12 + em - 1 - (ed == 1 ? 1 : 0);
        }
        for (var k = firstKey; k <= lastKey; k++) {
          series.add((start: _monthStart(k), count: monthCounts[k] ?? 0));
        }
      }
    }

    List<Ranked> rank(Map<int, int> ev, Map<int, Set<int>> vids, int limit) {
      final list =
          [
            for (final MapEntry(:key, :value) in ev.entries)
              (id: key, events: value, videos: vids[key]?.length ?? 0),
          ]..sort((a, b) {
            var c = b.events.compareTo(a.events);
            if (c != 0) return c;
            c = b.videos.compareTo(a.videos);
            return c != 0 ? c : a.id.compareTo(b.id);
          });
      return limit > 0 && list.length > limit ? list.sublist(0, limit) : list;
    }

    final weekday = argmax(byWeekday);
    return PeriodStats(
      events: events,
      distinctVideos: videoCounts.length,
      unavailableEvents: unavailable,
      distinctChannels: channelEvents.length,
      activeDays: dayCounts.length,
      longestStreak: longest,
      rewatchedVideos: videoCounts.values.where((n) => n >= 2).length,
      busiestDay: busiest(dayCounts, (n) {
        final d = DateTime.fromMillisecondsSinceEpoch(
          n * Duration.millisecondsPerDay,
          isUtc: true,
        );
        return DateTime(d.year, d.month, d.day);
      }),
      busiestMonth: busiest(monthCounts, _monthStart),
      busiestWeekday: weekday == null ? null : weekday + 1,
      busiestHour: argmax(byHour),
      series: series,
      dailySeries: daily,
      byHour: byHour,
      byWeekday: byWeekday,
      topChannels: rank(
        channelEvents,
        channelVideos,
        AnalyticsThresholds.topListSize,
      ),
      classifiedEvents: classified,
      topics: rank(topicEvents, topicVideos, 0),
      categories: rank(categoryEvents, categoryVideos, 0),
      firstEventUtcMs: events == 0 ? null : f.utcMs[from],
      lastEventUtcMs: events == 0 ? null : f.utcMs[to - 1],
    );
  }

  /// ANALYTICS_SPEC §4.
  TopicDynamics dynamics(AnalyticsFacts f, Period period) {
    if (f.length == 0) return TopicDynamics.empty;
    f.localize(clock);
    final (:from, :to) = _bounds(f, period);
    if (from >= to) return TopicDynamics.empty;

    final countP = <int, int>{};
    var totalP = 0;
    for (var i = from; i < to; i++) {
      final t = f.topic[i];
      if (t < 0) continue;
      totalP++;
      countP.update(t, (n) => n + 1, ifAbsent: () => 1);
    }

    final firstSeen = <int, int>{};
    final lastBefore = <int, int>{};
    final countUpToEnd = <int, int>{};
    var totalUpToEnd = 0;
    for (var i = 0; i < to; i++) {
      final t = f.topic[i];
      if (t < 0) continue;
      firstSeen.putIfAbsent(t, () => f.utcMs[i]);
      if (i < from) lastBefore[t] = f.utcMs[i];
      totalUpToEnd++;
      countUpToEnd.update(t, (n) => n + 1, ifAbsent: () => 1);
    }

    final allTime = period is AllTimePeriod;
    final startMs = f.utcMs[from];
    final periodStartMs = allTime
        ? startMs
        : clock.startOfLocalDayUtcMs(
            period.start.$1,
            period.start.$2,
            period.start.$3,
          );

    final newTopics = <int>[];
    final returning = <int>[];
    for (final MapEntry(key: t, value: n) in countP.entries) {
      if (!allTime &&
          n >= AnalyticsThresholds.newMinEvents &&
          firstSeen[t]! >= periodStartMs) {
        newTopics.add(t);
      }
      final last = lastBefore[t];
      if (!allTime &&
          n >= AnalyticsThresholds.returningMinEvents &&
          last != null &&
          periodStartMs - last >
              AnalyticsThresholds.returningGapDays *
                  Duration.millisecondsPerDay) {
        returning.add(t);
      }
    }

    // Emerging / declining against the previous period (log ratio with
    // Laplace smoothing).
    final emerging = <int>[];
    final declining = <int>[];
    if (!allTime) {
      final prev = _bounds(f, period.previous);
      final countPrev = <int, int>{};
      var totalPrev = 0;
      for (var i = prev.from; i < prev.to; i++) {
        final t = f.topic[i];
        if (t < 0) continue;
        totalPrev++;
        countPrev.update(t, (n) => n + 1, ifAbsent: () => 1);
      }
      final k = {...countP.keys, ...countPrev.keys}.length;
      if (k > 0 && totalPrev > 0) {
        for (final t in {...countP.keys, ...countPrev.keys}) {
          final nP = countP[t] ?? 0;
          final nPrev = countPrev[t] ?? 0;
          final r =
              math.log((nP + 1) / (totalP + k)) -
              math.log((nPrev + 1) / (totalPrev + k));
          if (r >= AnalyticsThresholds.trendLogRatio &&
              nP >= AnalyticsThresholds.trendMinEvents) {
            emerging.add(t);
          } else if (r <= -AnalyticsThresholds.trendLogRatio &&
              nPrev >= AnalyticsThresholds.trendMinEvents) {
            declining.add(t);
          }
        }
      }
    }

    // Recurring: present in at least half of the active months among the
    // last 12 months ending at the period end.
    final recurring = <int>[];
    final endKey = f.localMonth[to - 1];
    final activeMonths = <int>{};
    final topicMonths = <int, Set<int>>{};
    for (var i = to - 1; i >= 0; i--) {
      final key = f.localMonth[i];
      if (key <= endKey - 12) break;
      activeMonths.add(key);
      final t = f.topic[i];
      if (t >= 0) (topicMonths[t] ??= {}).add(key);
    }
    if (activeMonths.length >= AnalyticsThresholds.recurringMinActiveMonths) {
      for (final MapEntry(key: t, value: months) in topicMonths.entries) {
        if (months.length >=
            AnalyticsThresholds.recurringMonthShare * activeMonths.length) {
          recurring.add(t);
        }
      }
    }

    // Distinctive: highest lift of the period share over the share up to
    // the period end.
    int? distinctive;
    double? bestLift;
    if (!allTime && totalP > 0 && totalUpToEnd > 0) {
      for (final MapEntry(key: t, value: n) in countP.entries) {
        final share = n / totalP;
        if (n < AnalyticsThresholds.distinctiveMinEvents ||
            share < AnalyticsThresholds.distinctiveMinShare) {
          continue;
        }
        final lift = share / (countUpToEnd[t]! / totalUpToEnd);
        if (bestLift == null ||
            lift > bestLift ||
            (lift == bestLift && t < distinctive!)) {
          bestLift = lift;
          distinctive = t;
        }
      }
    }

    int byCount(int a, int b) {
      final c = (countP[b] ?? 0).compareTo(countP[a] ?? 0);
      return c != 0 ? c : a.compareTo(b);
    }

    return TopicDynamics(
      newTopics: newTopics..sort(byCount),
      returning: returning..sort(byCount),
      emerging: emerging..sort(byCount),
      declining: declining..sort(byCount),
      recurring: recurring..sort(byCount),
      distinctive: distinctive,
      distinctiveLift: bestLift,
    );
  }
}
