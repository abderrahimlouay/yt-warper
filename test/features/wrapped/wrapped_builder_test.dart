import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/features/analytics/data/analytics_queries.dart';
import 'package:yt_warper/features/analytics/domain/analytics_engine.dart';
import 'package:yt_warper/features/analytics/domain/local_clock.dart';
import 'package:yt_warper/features/analytics/domain/period.dart';
import 'package:yt_warper/features/wrapped/domain/wrapped_builder.dart';

const _engine = AnalyticsEngine(FixedOffsetClock(Duration.zero));

TopicInfo _topic(int id, String name, {bool sensitive = false}) => TopicInfo(
  id: id,
  slug: 'c/$id',
  name: name,
  level: 'topic',
  categoryId: 100,
  categoryName: 'Cat',
  isSensitive: sensitive,
);

final _topics = {
  1: _topic(1, 'Programming'),
  2: _topic(2, 'Islam', sensitive: true),
  3: _topic(3, 'Cooking'),
};

AnalyticsFacts _facts({required int count, int? Function(int i)? topic}) =>
    AnalyticsFacts.fromRows([
      for (var i = 0; i < count; i++)
        (
          utcMs: DateTime.utc(
            2026,
            1 + i % 12,
            1 + i % 27,
            i % 24,
          ).millisecondsSinceEpoch,
          video: i % 50,
          channel: i % 5,
          topic: topic?.call(i),
          category: topic?.call(i) == null ? null : 100,
        ),
    ]);

List<WrappedCard>? _build(AnalyticsFacts f, {bool sensitive = false}) =>
    WrappedBuilder.build(
      result: _engine.compute(f, const YearPeriod(2026)),
      topics: _topics,
      channelNames: {for (var i = 0; i < 5; i++) i: 'Channel $i'},
      showSensitive: sensitive,
    );

void main() {
  test('no recap below the minimum number of events', () {
    expect(_build(_facts(count: WrappedBuilder.minEvents - 1)), isNull);
    expect(_build(_facts(count: WrappedBuilder.minEvents)), isNotNull);
  });

  test('cards come in the documented order and end with a summary', () {
    final cards = _build(_facts(count: 300, topic: (i) => 1 + i % 3))!;
    expect(cards.first, isA<NumbersCard>());
    expect(cards[1], isA<TopChannelsCard>());
    expect(cards[2], isA<TopInterestsCard>());
    expect(cards.last, isA<ClosingCard>());
    expect(cards[cards.length - 2], isA<RhythmCard>());
    final numbers = cards.first as NumbersCard;
    expect(numbers.events, 300);
  });

  test('sensitive topics are hidden unless allowed', () {
    final f = _facts(count: 300, topic: (i) => 1 + i % 3);
    final hidden = _build(f)!.whereType<TopInterestsCard>().single;
    expect(hidden.topics.map((t) => t.name), isNot(contains('Islam')));
    final shown = _build(
      f,
      sensitive: true,
    )!.whereType<TopInterestsCard>().single;
    expect(shown.topics.map((t) => t.name), contains('Islam'));
    // Percentages stay relative to all classified events either way.
    expect(
      hidden.topics.firstWhere((t) => t.name == 'Cooking').percent,
      shown.topics.firstWhere((t) => t.name == 'Cooking').percent,
    );
  });

  test('topic cards are omitted when coverage is too low', () {
    final cards = _build(
      _facts(count: 300, topic: (i) => i % 10 == 0 ? 1 : null),
    )!;
    expect(cards.whereType<TopInterestsCard>(), isEmpty);
    expect((cards.last as ClosingCard).topTopic, isNull);
  });

  test('no topic cards without any classification', () {
    final cards = _build(_facts(count: 100))!;
    expect(cards.map((c) => c.runtimeType), [
      NumbersCard,
      TopChannelsCard,
      RhythmCard,
      ClosingCard,
    ]);
  });

  test('every card explains itself', () {
    for (final c in _build(_facts(count: 300, topic: (i) => 1 + i % 3))!) {
      expect(c.aboutTitle, isNotEmpty);
      expect(c.aboutBody.length, greaterThan(40));
      expect(c.aboutBody.toLowerCase(), isNot(contains('time watched')));
    }
  });
}
