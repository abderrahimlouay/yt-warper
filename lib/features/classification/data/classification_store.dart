import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../import/domain/watch_record.dart';
import '../domain/seed_taxonomy.dart';

/// Rationale stored on rows whose topic comes from channel propagation.
const String channelPatternRationale = 'Channel pattern';

/// Classification schema/prompt versions for the rules tier
/// (AI_AND_TOPIC_CLASSIFICATION §6, §9).
const int classificationSchemaVersion = 1;
const int rulesPromptVersion = 0;

/// Inputs the rules tier needs for one video.
typedef VideoClassInput = ({
  int videoId,
  String? title,
  String? channelName,
  Product product,
  String? currentHash,
});

/// One rules result to persist.
typedef RulesWrite = ({
  int videoId,
  String inputHash,
  String? topicSlug,
  String confidence,
  double score,
  List<String> tags,
  String rationale,
});

String normalizeTag(String s) =>
    s.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

extension ClassificationStore on AppDatabase {
  // ------------------------------------------------------------- settings

  Future<String?> getSetting(String key) async {
    final row = await (select(
      appSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) => into(
    appSettings,
  ).insertOnConflictUpdate(AppSettingsCompanion.insert(key: key, value: value));

  Stream<Map<String, String>> watchSettings() =>
      select(appSettings)
          .watch()
          .map((rows) => {for (final r in rows) r.key: r.value});

  // ------------------------------------------------------------- taxonomy

  /// Inserts or refreshes the seed taxonomy (idempotent). User-created topics
  /// are never touched.
  Future<void> ensureSeedTaxonomy() async {
    final current = int.tryParse(
      await getSetting('taxonomy_seed_version') ?? '',
    );
    if (current != null && current >= taxonomyVersion) return;
    await transaction(() async {
      Future<int> upsert(
        String slug,
        String name,
        String level,
        int? parentId,
        bool sensitive,
      ) async {
        await customStatement(
          'INSERT INTO topics (slug, parent_id, level, display_name, origin, '
          'taxonomy_version, is_sensitive) '
          "VALUES (?, ?, ?, ?, 'seed', ?, ?) "
          'ON CONFLICT(slug) DO UPDATE SET '
          'display_name = excluded.display_name, '
          'parent_id = excluded.parent_id, '
          'is_sensitive = excluded.is_sensitive, '
          'taxonomy_version = excluded.taxonomy_version '
          "WHERE topics.origin = 'seed'",
          [slug, parentId, level, name, taxonomyVersion, sensitive ? 1 : 0],
        );
        final row = await (select(
          topics,
        )..where((t) => t.slug.equals(slug))).getSingle();
        return row.id;
      }

      for (final c in seedTaxonomy) {
        final catId = await upsert(
          c.slug,
          c.name,
          'category',
          null,
          c.sensitive,
        );
        for (final t in c.topics) {
          await upsert(t.slug, t.name, 'topic', catId, c.sensitive);
        }
      }
      await setSetting('taxonomy_seed_version', '$taxonomyVersion');
    });
  }

  Future<Map<String, int>> topicIdsBySlug() async {
    final rows = await select(topics).get();
    return {for (final r in rows) r.slug: r.id};
  }

  Stream<List<TopicRow>> watchTopics() => (select(
    topics,
  )..orderBy([(t) => OrderingTerm.asc(t.displayName)])).watch();

  // -------------------------------------------------------- rules tier I/O

  Future<List<VideoClassInput>> videosForRules() async {
    final rows = await customSelect(
      'SELECT v.id AS id, v.current_title AS title, c.name AS channel, '
      'v.product AS product, '
      '(SELECT k.input_hash FROM classifications k WHERE k.video_id = v.id '
      "AND k.method = 'rules' AND k.is_current = 1) AS hash "
      'FROM videos v LEFT JOIN channels c ON c.id = v.channel_id',
    ).get();
    return [
      for (final r in rows)
        (
          videoId: r.read<int>('id'),
          title: r.read<String?>('title'),
          channelName: r.read<String?>('channel'),
          product: Product.fromDb(r.read<String>('product')),
          currentHash: r.read<String?>('hash'),
        ),
    ];
  }

  /// Persists rules results: retires the previous current row per video and
  /// inserts the new one with provenance and tags (append-only history).
  Future<void> writeRulesResults(List<RulesWrite> writes, int nowMs) async {
    if (writes.isEmpty) return;
    final topicIds = await topicIdsBySlug();
    await transaction(() async {
      // Tags first, so classification_tags can reference them by id.
      final displayByNorm = <String, String>{};
      for (final w in writes) {
        for (final t in w.tags) {
          displayByNorm.putIfAbsent(normalizeTag(t), () => t);
        }
      }
      final tagIds = await _ensureTags(displayByNorm, origin: 'rules');

      await batch((b) {
        for (final w in writes) {
          b.customStatement(
            'UPDATE classifications SET is_current = 0 '
            "WHERE video_id = ? AND method = 'rules' AND is_current = 1",
            [w.videoId],
          );
          final topicId = w.topicSlug == null ? null : topicIds[w.topicSlug];
          b.customStatement(
            'INSERT INTO classifications (video_id, method, local_model_id, '
            'taxonomy_version, schema_version, prompt_version, input_hash, '
            'topic_id, subtopic_id, confidence, score, insufficient_evidence, '
            'rationale, summary, created_at, is_current) '
            "VALUES (?, 'rules', NULL, ?, ?, ?, ?, ?, NULL, ?, ?, ?, ?, NULL, ?, 1)",
            [
              w.videoId,
              taxonomyVersion,
              classificationSchemaVersion,
              rulesPromptVersion,
              w.inputHash,
              topicId,
              w.confidence,
              w.score,
              if (topicId == null) 1 else 0,
              w.rationale,
              nowMs,
            ],
          );
          for (final t in w.tags) {
            final tagId = tagIds[normalizeTag(t)];
            if (tagId == null) continue;
            b.customStatement(
              'INSERT OR IGNORE INTO classification_tags '
              '(classification_id, tag_id, score) '
              'SELECT id, ?, NULL FROM classifications '
              "WHERE video_id = ? AND method = 'rules' AND is_current = 1",
              [tagId, w.videoId],
            );
          }
        }
      });
    });
    markTablesUpdated([classifications, classificationTags, tags]);
  }

  /// Returns tag ids by normalised name, creating missing tags. Aliases
  /// (from merges and renames) resolve to their target tag.
  Future<Map<String, int>> _ensureTags(
    Map<String, String> displayByNorm, {
    required String origin,
  }) async {
    if (displayByNorm.isEmpty) return {};
    final aliasRows = await select(tagAliases).get();
    final alias = {for (final a in aliasRows) a.aliasNormalized: a.tagId};
    final missing = displayByNorm.keys.where((n) => !alias.containsKey(n));
    await batch((b) {
      for (final n in missing) {
        b.customStatement(
          'INSERT OR IGNORE INTO tags (normalized, display, origin) '
          'VALUES (?, ?, ?)',
          [n, displayByNorm[n], origin],
        );
      }
    });
    final rows = await select(tags).get();
    final byNorm = {for (final r in rows) r.normalized: r.id};
    final out = <String, int>{};
    for (final n in displayByNorm.keys) {
      final id = alias[n] ?? byNorm[n];
      if (id != null) out[n] = id;
    }
    return out;
  }

  /// Channel propagation (AI_AND_TOPIC_CLASSIFICATION §4, rule 4): if at
  /// least [minShare] of a channel's confidently classified videos (and at
  /// least [minVideos]) share a topic, its unclassified videos get that topic
  /// with low confidence. Recomputed from scratch each run, so propagated
  /// topics follow later corrections of the underlying data.
  Future<int> propagateChannelTopics({
    double minShare = 0.6,
    int minVideos = 3,
  }) async {
    final rows = await customSelect(
      'SELECT k.id AS id, v.channel_id AS channel, k.topic_id AS topic, '
      'k.insufficient_evidence AS insufficient, k.rationale AS rationale '
      'FROM classifications k JOIN videos v ON v.id = k.video_id '
      "WHERE k.method = 'rules' AND k.is_current = 1 "
      "AND v.channel_id IS NOT NULL AND v.product = 'youtube'",
    ).get();

    final counts = <int, Map<int, int>>{};
    final totals = <int, int>{};
    final candidates = <({int id, int channel})>[];
    for (final r in rows) {
      final channel = r.read<int>('channel');
      final propagated =
          r.read<String?>('rationale') == channelPatternRationale;
      final insufficient = r.read<int>('insufficient') == 1;
      if (propagated || insufficient) {
        candidates.add((id: r.read<int>('id'), channel: channel));
        continue;
      }
      final topic = r.read<int?>('topic');
      if (topic == null) continue;
      totals.update(channel, (n) => n + 1, ifAbsent: () => 1);
      (counts[channel] ??= {}).update(topic, (n) => n + 1, ifAbsent: () => 1);
    }

    int? dominant(int channel) {
      final total = totals[channel] ?? 0;
      if (total < minVideos) return null;
      for (final MapEntry(:key, :value) in counts[channel]!.entries) {
        if (value >= minShare * total) return key;
      }
      return null;
    }

    var propagated = 0;
    await batch((b) {
      for (final c in candidates) {
        final topic = dominant(c.channel);
        if (topic != null) {
          propagated++;
          b.customStatement(
            'UPDATE classifications SET topic_id = ?, '
            "insufficient_evidence = 0, confidence = 'low', rationale = ? "
            'WHERE id = ?',
            [topic, channelPatternRationale, c.id],
          );
        } else {
          b.customStatement(
            'UPDATE classifications SET topic_id = NULL, '
            "insufficient_evidence = 1, confidence = 'low', "
            "rationale = CASE WHEN rationale = ? THEN 'Too little evidence' "
            'ELSE rationale END WHERE id = ?',
            [channelPatternRationale, c.id],
          );
        }
      }
    });
    markTablesUpdated([classifications]);
    return propagated;
  }
}
