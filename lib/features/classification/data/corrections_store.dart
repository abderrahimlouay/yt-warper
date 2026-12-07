import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import 'classification_store.dart';

/// Where the effective topic of a video comes from.
enum TopicSource { user, channelRule, rules, embedding, llm, none }

TopicSource _source(String? s) => switch (s) {
  'user' => TopicSource.user,
  'channel_rule' => TopicSource.channelRule,
  'rules' => TopicSource.rules,
  'embedding' => TopicSource.embedding,
  'llm' => TopicSource.llm,
  _ => TopicSource.none,
};

typedef VideoTag = ({int tagId, String display, bool userAdded});

/// Everything the correction sheet shows for one video.
class VideoClassification {
  const VideoClassification({
    required this.videoId,
    required this.channelId,
    required this.channelName,
    required this.topicId,
    required this.source,
    required this.confidence,
    required this.machineRationale,
    required this.machineInsufficient,
    required this.channelRuleTopicId,
    required this.tags,
    required this.removedTags,
  });

  final int videoId;
  final int? channelId;
  final String? channelName;
  final int? topicId;
  final TopicSource source;
  final String? confidence;
  final String? machineRationale;
  final bool machineInsufficient;
  final int? channelRuleTopicId;
  final List<VideoTag> tags;

  /// Machine tags the user removed (can be restored).
  final List<VideoTag> removedTags;
}

typedef TagUsage = ({int tagId, String display, String origin, int videos});

String _slugPart(String s) {
  final out = s
      .toLowerCase()
      .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  return out.isEmpty ? 'topic' : out;
}

/// User corrections (AI_AND_TOPIC_CLASSIFICATION §8). Stored apart from
/// machine output; never overwritten by reprocessing.
extension CorrectionsStore on AppDatabase {
  int get _now => DateTime.now().millisecondsSinceEpoch;

  Future<VideoClassification> videoClassification(int videoId) async {
    final eff = await customSelect(
      'SELECT e.topic_id, e.source, e.confidence, v.channel_id, c.name '
      'FROM effective_video_topics e JOIN videos v ON v.id = e.video_id '
      'LEFT JOIN channels c ON c.id = v.channel_id WHERE e.video_id = ?',
      variables: [Variable.withInt(videoId)],
    ).getSingle();
    final channelId = eff.read<int?>('channel_id');
    final machine =
        await (select(classifications)
              ..where(
                (t) => t.videoId.equals(videoId) & t.isCurrent.equals(true),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.id)])
              ..limit(1))
            .getSingleOrNull();
    final rule = channelId == null
        ? null
        : await (select(
            userChannelRules,
          )..where((t) => t.channelId.equals(channelId))).getSingleOrNull();
    final tagRows = await customSelect(
      'SELECT t.id, t.display, '
      "EXISTS(SELECT 1 FROM user_video_tags u WHERE u.video_id = ? AND u.tag_id = t.id AND u.\"action\" = 'add') AS user_added "
      'FROM effective_video_tags e JOIN tags t ON t.id = e.tag_id '
      'WHERE e.video_id = ? ORDER BY t.display',
      variables: [Variable.withInt(videoId), Variable.withInt(videoId)],
    ).get();
    final removedRows = await customSelect(
      'SELECT t.id, t.display FROM user_video_tags u JOIN tags t ON t.id = u.tag_id '
      "WHERE u.video_id = ? AND u.\"action\" = 'remove' ORDER BY t.display",
      variables: [Variable.withInt(videoId)],
    ).get();
    return VideoClassification(
      videoId: videoId,
      channelId: channelId,
      channelName: eff.read<String?>('name'),
      topicId: eff.read<int?>('topic_id'),
      source: _source(eff.read<String?>('source')),
      confidence: eff.read<String?>('confidence'),
      machineRationale: machine?.rationale,
      machineInsufficient: machine?.insufficientEvidence ?? true,
      channelRuleTopicId: rule?.topicId,
      tags: [
        for (final r in tagRows)
          (
            tagId: r.read<int>('id'),
            display: r.read<String>('display'),
            userAdded: r.read<int>('user_added') == 1,
          ),
      ],
      removedTags: [
        for (final r in removedRows)
          (
            tagId: r.read<int>('id'),
            display: r.read<String>('display'),
            userAdded: false,
          ),
      ],
    );
  }

  /// Sets the user's topic for a video; null topic + [unclassified] false
  /// removes the correction so machine results apply again.
  Future<void> setVideoTopic(
    int videoId, {
    int? topicId,
    bool unclassified = false,
  }) async {
    if (topicId == null && !unclassified) {
      await (delete(
        userVideoCorrections,
      )..where((t) => t.videoId.equals(videoId))).go();
      return;
    }
    await into(userVideoCorrections).insertOnConflictUpdate(
      UserVideoCorrectionsCompanion.insert(
        videoId: Value(videoId),
        topicId: Value(unclassified ? null : topicId),
        markUnclassified: Value(unclassified),
        createdAt: _now,
        updatedAt: _now,
      ),
    );
  }

  Future<void> setChannelRule(int channelId, int? topicId) async {
    if (topicId == null) {
      await (delete(
        userChannelRules,
      )..where((t) => t.channelId.equals(channelId))).go();
      return;
    }
    await into(userChannelRules).insertOnConflictUpdate(
      UserChannelRulesCompanion.insert(
        channelId: Value(channelId),
        topicId: topicId,
        createdAt: _now,
      ),
    );
  }

  /// Adds a user tag (creating it, or resolving an alias) to a video.
  Future<void> addUserTag(int videoId, String display) async {
    final norm = normalizeTag(display);
    if (norm.isEmpty) return;
    await transaction(() async {
      final alias = await (select(
        tagAliases,
      )..where((t) => t.aliasNormalized.equals(norm))).getSingleOrNull();
      var tagId = alias?.tagId;
      if (tagId == null) {
        await into(tags).insert(
          TagsCompanion.insert(
            normalized: norm,
            display: display.trim(),
            origin: 'user',
          ),
          mode: InsertMode.insertOrIgnore,
        );
        tagId = (await (select(
          tags,
        )..where((t) => t.normalized.equals(norm))).getSingle()).id;
      }
      await into(userVideoTags).insertOnConflictUpdate(
        UserVideoTagsCompanion.insert(
          videoId: videoId,
          tagId: tagId,
          action: 'add',
        ),
      );
    });
  }

  /// Removes a tag from a video: a user-added tag is simply dropped; a machine
  /// tag is hidden with a `remove` correction.
  Future<void> removeTagFromVideo(int videoId, int tagId) async {
    final existing =
        await (select(userVideoTags)
              ..where((t) => t.videoId.equals(videoId) & t.tagId.equals(tagId)))
            .getSingleOrNull();
    if (existing?.action == 'add') {
      await (delete(
        userVideoTags,
      )..where((t) => t.videoId.equals(videoId) & t.tagId.equals(tagId))).go();
      return;
    }
    await into(userVideoTags).insertOnConflictUpdate(
      UserVideoTagsCompanion.insert(
        videoId: videoId,
        tagId: tagId,
        action: 'remove',
      ),
    );
  }

  /// Undoes a `remove` correction.
  Future<void> restoreTag(int videoId, int tagId) => (delete(
    userVideoTags,
  )..where((t) => t.videoId.equals(videoId) & t.tagId.equals(tagId))).go();

  Future<List<TagUsage>> tagUsage() async {
    final rows = await customSelect(
      'SELECT t.id, t.display, t.origin, '
      '(SELECT COUNT(DISTINCT video_id) FROM effective_video_tags e '
      ' WHERE e.tag_id = t.id) AS videos '
      'FROM tags t ORDER BY videos DESC, t.display',
      readsFrom: {tags, classificationTags, userVideoTags, classifications},
    ).get();
    return [
      for (final r in rows)
        (
          tagId: r.read<int>('id'),
          display: r.read<String>('display'),
          origin: r.read<String>('origin'),
          videos: r.read<int>('videos'),
        ),
    ];
  }

  /// Renames a tag. If another tag already has the new name, the two are
  /// merged into it. The old name becomes an alias so future machine output
  /// and imports resolve to the surviving tag.
  Future<void> renameTag(int tagId, String newDisplay) async {
    final norm = normalizeTag(newDisplay);
    if (norm.isEmpty) return;
    await transaction(() async {
      final tag = await (select(
        tags,
      )..where((t) => t.id.equals(tagId))).getSingle();
      final target = await (select(
        tags,
      )..where((t) => t.normalized.equals(norm))).getSingleOrNull();
      if (target == null || target.id == tagId) {
        await (update(tags)..where((t) => t.id.equals(tagId))).write(
          TagsCompanion(
            normalized: Value(norm),
            display: Value(newDisplay.trim()),
          ),
        );
        if (tag.normalized != norm) {
          await into(tagAliases).insertOnConflictUpdate(
            TagAliasesCompanion.insert(
              aliasNormalized: tag.normalized,
              tagId: tagId,
            ),
          );
        }
        return;
      }
      // Merge into target.
      await customStatement(
        'INSERT OR IGNORE INTO classification_tags (classification_id, tag_id, score) '
        'SELECT classification_id, ?, score FROM classification_tags WHERE tag_id = ?',
        [target.id, tagId],
      );
      await customStatement(
        'INSERT OR IGNORE INTO user_video_tags (video_id, tag_id, "action") '
        'SELECT video_id, ?, "action" FROM user_video_tags WHERE tag_id = ?',
        [target.id, tagId],
      );
      await customStatement(
        'UPDATE tag_aliases SET tag_id = ? WHERE tag_id = ?',
        [target.id, tagId],
      );
      await into(tagAliases).insertOnConflictUpdate(
        TagAliasesCompanion.insert(
          aliasNormalized: tag.normalized,
          tagId: target.id,
        ),
      );
      await (delete(tags)..where((t) => t.id.equals(tagId))).go();
    });
    markTablesUpdated([tags, tagAliases, classificationTags, userVideoTags]);
  }

  /// Creates a user topic under a category; returns its id.
  Future<int> createUserTopic(int categoryId, String name) async {
    final category = await (select(
      topics,
    )..where((t) => t.id.equals(categoryId))).getSingle();
    var slug = '${category.slug}/u-${_slugPart(name)}';
    var i = 2;
    while (await (select(
          topics,
        )..where((t) => t.slug.equals(slug))).getSingleOrNull() !=
        null) {
      slug = '${category.slug}/u-${_slugPart(name)}-${i++}';
    }
    return into(topics).insert(
      TopicsCompanion.insert(
        slug: slug,
        parentId: Value(categoryId),
        level: 'topic',
        displayName: name.trim(),
        origin: 'user',
        taxonomyVersion: 0,
        isSensitive: Value(category.isSensitive),
      ),
    );
  }
}
