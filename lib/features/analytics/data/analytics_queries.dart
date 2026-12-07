import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/analytics_engine.dart';

/// What the UI needs to know about a taxonomy node.
class TopicInfo {
  const TopicInfo({
    required this.id,
    required this.slug,
    required this.name,
    required this.level,
    required this.categoryId,
    required this.categoryName,
    required this.isSensitive,
  });

  final int id;
  final String slug;
  final String name;

  /// category / topic / subtopic
  final String level;
  final int categoryId;
  final String categoryName;
  final bool isSensitive;

  bool get isCategory => level == 'category';

  /// Label used in lists: category-only assignments read "History (general)".
  String get label => isCategory ? '$name (general)' : name;
}

typedef TagCount = ({int tagId, String display, int events});

extension AnalyticsQueries on AppDatabase {
  /// Emits whenever data that analytics depend on changes.
  Stream<void> watchAnalyticsInputs() => customSelect(
    'SELECT 1',
    readsFrom: {
      watchEvents,
      videos,
      classifications,
      classificationTags,
      userVideoCorrections,
      userVideoTags,
      userChannelRules,
      topics,
      tags,
    },
  ).watch().map((_) {});

  Future<Map<int, TopicInfo>> topicInfo() async {
    final rows = await select(topics).get();
    final byId = {for (final r in rows) r.id: r};
    TopicRow categoryOf(TopicRow r) {
      var node = r;
      var guard = 0;
      while (node.parentId != null && guard++ < 5) {
        node = byId[node.parentId] ?? node;
      }
      return node;
    }

    return {
      for (final r in rows)
        r.id: () {
          final cat = categoryOf(r);
          return TopicInfo(
            id: r.id,
            slug: r.slug,
            name: r.displayName,
            level: r.level,
            categoryId: cat.id,
            categoryName: cat.displayName,
            isSensitive: r.isSensitive || cat.isSensitive,
          );
        }(),
    };
  }

  /// Base-filtered events (ANALYTICS_SPEC §1): ads excluded; YouTube, plus
  /// YouTube Music when [includeMusic].
  Future<AnalyticsFacts> analyticsFacts({required bool includeMusic}) async {
    final infos = await topicInfo();
    final effective = await customSelect(
      'SELECT video_id, topic_id FROM effective_video_topics '
      'WHERE topic_id IS NOT NULL',
    ).get();
    final topicByVideo = {
      for (final r in effective)
        r.read<int>('video_id'): r.read<int>('topic_id'),
    };
    final rows = await customSelect(
      'SELECT e.watched_at_utc AS t, e.video_id AS v, vv.channel_id AS c '
      'FROM watch_events e LEFT JOIN videos vv ON vv.id = e.video_id '
      'WHERE e.is_ad = 0 AND e.product IN '
      "(${includeMusic ? "'youtube', 'youtube_music'" : "'youtube'"}) "
      'ORDER BY e.watched_at_utc',
    ).get();
    return AnalyticsFacts.fromRows([
      for (final r in rows)
        () {
          final v = r.read<int?>('v');
          final topic = v == null ? null : topicByVideo[v];
          return (
            utcMs: r.read<int>('t'),
            video: v,
            channel: r.read<int?>('c'),
            topic: topic,
            category: topic == null ? null : infos[topic]?.categoryId,
          );
        }(),
    ]);
  }

  Future<Map<int, String>> channelNames() async {
    final rows = await select(channels).get();
    return {for (final r in rows) r.id: r.name ?? 'Unknown channel'};
  }

  /// Most frequent effective tags by watch events in [fromUtcMs, toUtcMs).
  Future<List<TagCount>> topTags({
    required int fromUtcMs,
    required int toUtcMs,
    required bool includeMusic,
    int limit = 10,
  }) async {
    final rows = await customSelect(
      'SELECT t.id AS id, t.display AS display, COUNT(*) AS n '
      'FROM watch_events e '
      'JOIN effective_video_tags vt ON vt.video_id = e.video_id '
      'JOIN tags t ON t.id = vt.tag_id '
      'WHERE e.is_ad = 0 AND e.watched_at_utc >= ? AND e.watched_at_utc < ? '
      'AND e.product IN '
      "(${includeMusic ? "'youtube', 'youtube_music'" : "'youtube'"}) "
      'GROUP BY t.id ORDER BY n DESC, t.display LIMIT ?',
      variables: [
        Variable.withInt(fromUtcMs),
        Variable.withInt(toUtcMs),
        Variable.withInt(limit),
      ],
    ).get();
    return [
      for (final r in rows)
        (
          tagId: r.read<int>('id'),
          display: r.read<String>('display'),
          events: r.read<int>('n'),
        ),
    ];
  }
}
