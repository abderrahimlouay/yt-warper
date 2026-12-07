import '../../analytics/data/analytics_queries.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/period.dart';

/// Story cards (PRODUCT_REQUIREMENTS FR-26–FR-29, UI_UX_SPEC §5). Every claim
/// is derived from [AnalyticsResult]; cards without enough data are omitted.
sealed class WrappedCard {
  const WrappedCard();
  String get aboutTitle;
  String get aboutBody;
}

class NumbersCard extends WrappedCard {
  const NumbersCard({
    required this.events,
    required this.videos,
    required this.channels,
    required this.activeDays,
    required this.longestStreak,
  });

  final int events;
  final int videos;
  final int channels;
  final int activeDays;
  final int longestStreak;

  @override
  String get aboutTitle => 'Your period in numbers';
  @override
  String get aboutBody =>
      'Watch events are entries in your YouTube history (ads excluded); one '
      'entry does not say how long you watched. Different videos, channels '
      'and active days are counted from the same entries. The streak is the '
      'longest run of consecutive days with at least one watch event.';
}

typedef NamedCount = ({String name, int events, int videos});

class TopChannelsCard extends WrappedCard {
  const TopChannelsCard(this.channels);
  final List<NamedCount> channels;

  @override
  String get aboutTitle => 'Top channels';
  @override
  String get aboutBody =>
      'Channels ranked by watch events in this period, then by the number of '
      'different videos.';
}

typedef TopicShare = ({String name, int percent, int events});

class TopInterestsCard extends WrappedCard {
  const TopInterestsCard(this.topics, this.coveragePercent);
  final List<TopicShare> topics;
  final int coveragePercent;

  @override
  String get aboutTitle => 'Your leading interests';
  @override
  String get aboutBody =>
      'Topics come from video titles and channel names, analysed on this '
      'phone, plus your own corrections. Percentages are shares of the '
      '$coveragePercent% of watch events that have a topic. Personal topics '
      'are hidden unless you allow them in Settings.';
}

class DistinctiveTopicCard extends WrappedCard {
  const DistinctiveTopicCard({
    required this.name,
    required this.lift,
    required this.events,
  });
  final String name;
  final double lift;
  final int events;

  @override
  String get aboutTitle => 'Most distinctive topic';
  @override
  String get aboutBody =>
      'The topic whose share in this period is highest compared with its '
      'share in your history up to the end of the period '
      '(${lift.toStringAsFixed(1)}× here), among topics with at least '
      '${AnalyticsThresholds.distinctiveMinEvents} watch events and '
      '${(AnalyticsThresholds.distinctiveMinShare * 100).round()}% of the '
      'period.';
}

class NewTopicsCard extends WrappedCard {
  const NewTopicsCard(this.names);
  final List<String> names;

  @override
  String get aboutTitle => 'Topics you discovered';
  @override
  String get aboutBody =>
      'Topics that appear for the first time in your history in this period, '
      'with at least ${AnalyticsThresholds.newMinEvents} watch events.';
}

class InterestsChangedCard extends WrappedCard {
  const InterestsChangedCard({
    required this.growing,
    required this.fading,
    required this.returning,
  });
  final List<String> growing;
  final List<String> fading;
  final List<String> returning;

  @override
  String get aboutTitle => 'How your interests changed';
  @override
  String get aboutBody =>
      'Growing / fading: the topic\'s share of classified watch events at '
      'least doubled or halved compared with the previous period of the '
      'same length, with at least ${AnalyticsThresholds.trendMinEvents} '
      'events. Returning: back after more than '
      '${AnalyticsThresholds.returningGapDays} days without it.';
}

class RhythmCard extends WrappedCard {
  const RhythmCard({
    required this.busiestBucket,
    required this.busiestBucketIsDay,
    required this.busiestBucketCount,
    required this.busiestWeekday,
    required this.busiestHour,
  });
  final DateTime? busiestBucket;
  final bool busiestBucketIsDay;
  final int busiestBucketCount;
  final int? busiestWeekday;
  final int? busiestHour;

  @override
  String get aboutTitle => 'Your rhythm';
  @override
  String get aboutBody =>
      'The day or month, weekday and hour with the most watch events, in '
      'this phone\'s time zone. Ties go to the earliest.';
}

class ClosingCard extends WrappedCard {
  const ClosingCard({
    required this.events,
    required this.topChannel,
    required this.topTopic,
    required this.newTopics,
  });
  final int events;
  final String? topChannel;
  final String? topTopic;
  final int newTopics;

  @override
  String get aboutTitle => 'Summary';
  @override
  String get aboutBody =>
      'A summary of the previous cards. Everything was computed on this '
      'phone from your imported history.';
}

abstract final class WrappedBuilder {
  /// Below this many watch events, no recap is generated (USER_FLOWS §7).
  static const int minEvents = 20;

  /// Topic cards need this many classified events and this coverage.
  static const int minClassifiedEvents = 20;
  static const double minCoverage = 0.2;

  static List<WrappedCard>? build({
    required AnalyticsResult result,
    required Map<int, TopicInfo> topics,
    required Map<int, String> channelNames,
    required bool showSensitive,
  }) {
    final s = result.current;
    if (s.events < minEvents) return null;
    final d = result.dynamics;

    bool allowed(int id) {
      final info = topics[id];
      return info != null && (showSensitive || !info.isSensitive);
    }

    String name(int id) => topics[id]?.label ?? 'Topic';
    List<String> names(List<int> ids) =>
        ids.where(allowed).take(5).map(name).toList();

    final cards = <WrappedCard>[
      NumbersCard(
        events: s.events,
        videos: s.distinctVideos,
        channels: s.distinctChannels,
        activeDays: s.activeDays,
        longestStreak: s.longestStreak,
      ),
    ];

    if (s.topChannels.isNotEmpty) {
      cards.add(
        TopChannelsCard([
          for (final c in s.topChannels.take(5))
            (
              name: channelNames[c.id] ?? 'Unknown channel',
              events: c.events,
              videos: c.videos,
            ),
        ]),
      );
    }

    final topicsReliable =
        s.classifiedEvents >= minClassifiedEvents && s.coverage >= minCoverage;
    if (topicsReliable) {
      final top = s.topics.where((t) => allowed(t.id)).take(5).toList();
      if (top.isNotEmpty) {
        cards.add(
          TopInterestsCard([
            for (final t in top)
              (
                name: name(t.id),
                percent: (t.events / s.classifiedEvents * 100).round(),
                events: t.events,
              ),
          ], (s.coverage * 100).round()),
        );
      }
      final distinctive = d.distinctive;
      if (distinctive != null &&
          allowed(distinctive) &&
          (d.distinctiveLift ?? 0) >= 1.2 &&
          result.period is! AllTimePeriod) {
        final events =
            s.topics.where((t) => t.id == distinctive).firstOrNull?.events ?? 0;
        cards.add(
          DistinctiveTopicCard(
            name: name(distinctive),
            lift: d.distinctiveLift!,
            events: events,
          ),
        );
      }
      final discovered = names(d.newTopics);
      if (discovered.isNotEmpty) cards.add(NewTopicsCard(discovered));
      final growing = names(d.emerging);
      final fading = names(d.declining);
      final returning = names(d.returning);
      if (growing.isNotEmpty || fading.isNotEmpty || returning.isNotEmpty) {
        cards.add(
          InterestsChangedCard(
            growing: growing,
            fading: fading,
            returning: returning,
          ),
        );
      }
    }

    final bucket = s.dailySeries ? s.busiestDay : s.busiestMonth;
    cards.add(
      RhythmCard(
        busiestBucket: bucket?.start,
        busiestBucketIsDay: s.dailySeries,
        busiestBucketCount: bucket?.count ?? 0,
        busiestWeekday: s.busiestWeekday,
        busiestHour: s.busiestHour,
      ),
    );

    final topTopic = topicsReliable
        ? s.topics.where((t) => allowed(t.id)).firstOrNull
        : null;
    cards.add(
      ClosingCard(
        events: s.events,
        topChannel: s.topChannels.isEmpty
            ? null
            : channelNames[s.topChannels.first.id],
        topTopic: topTopic == null ? null : name(topTopic.id),
        newTopics: topicsReliable ? names(d.newTopics).length : 0,
      ),
    );
    return cards;
  }
}
