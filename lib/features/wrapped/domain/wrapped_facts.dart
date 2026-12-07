import 'wrapped_builder.dart';

/// The facts a Wrapped summary may use (AI_AND_TOPIC_CLASSIFICATION §13):
/// only what the period's cards already show, after the sensitive-topic
/// filter. No titles, no watch time, nothing beyond the cards.
Map<String, Object?> wrappedSummaryFacts(
  List<WrappedCard> cards,
  String periodLabel,
) {
  final facts = <String, Object?>{'period': periodLabel};
  for (final card in cards) {
    switch (card) {
      case NumbersCard():
        facts['watch_events'] = card.events;
        facts['different_videos'] = card.videos;
        facts['channels'] = card.channels;
        facts['active_days'] = card.activeDays;
        facts['longest_streak_days'] = card.longestStreak;
      case TopChannelsCard(:final channels):
        facts['top_channels'] = [for (final c in channels.take(3)) c.name];
      case TopInterestsCard(:final topics):
        facts['leading_topics'] = [
          for (final t in topics)
            {'topic': t.name, 'percent_of_events_with_a_topic': t.percent},
        ];
      case DistinctiveTopicCard(:final name):
        facts['most_distinctive_topic'] = name;
      case NewTopicsCard(:final names):
        facts['new_topics'] = names;
      case InterestsChangedCard(
        :final growing,
        :final fading,
        :final returning,
      ):
        if (growing.isNotEmpty) facts['growing_topics'] = growing;
        if (fading.isNotEmpty) facts['fading_topics'] = fading;
        if (returning.isNotEmpty) facts['returning_topics'] = returning;
      case RhythmCard() || ClosingCard():
        break;
    }
  }
  return facts;
}
