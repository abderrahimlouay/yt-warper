import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../classification/data/classification_store.dart';
import '../../classification/domain/seed_taxonomy.dart';
import '../domain/known_models.dart';
import '../domain/llm_tasks.dart';
import '../domain/local_inference_engine.dart';
import '../domain/vector_index.dart';

typedef EmbeddingInput = ({int videoId, String text, String hash});
typedef LlmTarget = ({int videoId, String title, String? channel, String hash});
typedef LlmResult = ({
  int videoId,
  String hash,
  int? topicId,
  String confidence,
});

/// Prefix of cached Wrapped summaries in app_settings.
const String aiSummaryKeyPrefix = 'ai_summary:';

/// Persistence for local models, embeddings and embedding-tier
/// classifications (DATA_MODEL §3, AI_AND_TOPIC_CLASSIFICATION §4 Tier 1).
extension AiStore on AppDatabase {
  int get _now => DateTime.now().millisecondsSinceEpoch;

  Stream<List<LocalModelRow>> watchModels() => (select(
    localModels,
  )..orderBy([(t) => OrderingTerm.desc(t.importedAt)])).watch();

  Future<LocalModelRow?> enabledModel(String kind) =>
      (select(localModels)
            ..where(
              (t) =>
                  t.kind.equals(kind) &
                  t.enabled.equals(true) &
                  t.status.equals('compatible'),
            )
            ..limit(1))
          .getSingleOrNull();

  Future<LocalModelRow?> enabledEmbeddingModel() => enabledModel('embedding');

  Future<LocalModelRow?> enabledLlmModel() => enabledModel('llm');

  /// [kind] comes from the file's metadata (`embedding` or `llm`).
  Future<int> addModel(ImportedModelFile f, {String kind = 'embedding'}) {
    final known = recognizeModel(f.sha256);
    return into(localModels).insert(
      LocalModelsCompanion.insert(
        kind: kind,
        runtime: 'litert-lm',
        displayName: known?.name ?? f.displayName,
        filePath: f.path,
        sizeBytes: f.sizeBytes,
        sha256: f.sha256,
        recognizedAs: Value(known?.key),
        license: Value(known?.license),
        status: 'imported',
        importedAt: _now,
      ),
    );
  }

  Future<void> updateModel(int id, LocalModelsCompanion values) =>
      (update(localModels)..where((t) => t.id.equals(id))).write(values);

  /// Only one model of each kind is enabled at a time.
  Future<void> setModelEnabled(int id, bool enabled) => transaction(() async {
    if (enabled) {
      final row = await (select(
        localModels,
      )..where((t) => t.id.equals(id))).getSingle();
      await (update(localModels)..where((t) => t.kind.equals(row.kind))).write(
        const LocalModelsCompanion(enabled: Value(false)),
      );
    }
    await updateModel(id, LocalModelsCompanion(enabled: Value(enabled)));
  });

  /// A model left in `testing` means the app died while loading it (e.g. a
  /// native crash). It is marked incompatible at the next start.
  Future<void> markCrashedModelTests() =>
      (update(localModels)..where((t) => t.status.equals('testing'))).write(
        const LocalModelsCompanion(
          status: Value('incompatible'),
          enabled: Value(false),
          lastError: Value('crashed'),
        ),
      );

  /// Removes a model row with its embeddings, the classifications it made
  /// and, for an LLM, cached Wrapped summaries.
  Future<void> deleteModelRow(int id) => transaction(() async {
    final row = await (select(
      localModels,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    await (delete(classifications)..where(
          (t) =>
              t.method.isIn(const ['embedding', 'llm']) &
              t.localModelId.equals(id),
        ))
        .go();
    if (row?.kind == 'llm') await clearAiSummaries();
    await (delete(localModels)..where((t) => t.id.equals(id))).go();
  });

  Future<void> clearAiSummaries() => (delete(
    appSettings,
  )..where((t) => t.key.like('$aiSummaryKeyPrefix%'))).go();

  // ---------------------------------------------------------------- LLM tier

  /// Seed taxonomy nodes offered to the LLM (categories and topics).
  Future<List<TaxonomyNode>> llmTaxonomy() async {
    final rows =
        await (select(topics)
              ..where((t) => t.origin.equals('seed'))
              ..orderBy([(t) => OrderingTerm.asc(t.slug)]))
            .get();
    return [for (final r in rows) (slug: r.slug, name: r.displayName)];
  }

  static String llmHash(String modelSha, String title, String? channel) =>
      sha256
          .convert(
            utf8.encode(
              'llm|$modelSha|$llmPromptVersion|$taxonomyVersion|$title|'
              '${channel ?? ''}',
            ),
          )
          .toString();

  /// YouTube videos still without a topic after every other tier and not
  /// corrected by the user, minus those already asked with the same input,
  /// prompt, taxonomy and model. Most-watched first.
  Future<List<LlmTarget>> videosForLlm(LocalModelRow model) async {
    final rows = await customSelect(
      'SELECT v.id AS id, v.current_title AS title, c.name AS channel, '
      '(SELECT COUNT(*) FROM watch_events w WHERE w.video_id = v.id) AS n, '
      '(SELECT x.input_hash FROM classifications x WHERE x.video_id = v.id '
      "AND x.method = 'llm' AND x.is_current = 1 AND x.local_model_id = ? "
      'LIMIT 1) AS hash '
      'FROM effective_video_topics e JOIN videos v ON v.id = e.video_id '
      'LEFT JOIN channels c ON c.id = v.channel_id '
      "WHERE v.product = 'youtube' AND v.current_title IS NOT NULL "
      'AND e.topic_id IS NULL AND NOT EXISTS (SELECT 1 FROM '
      'user_video_corrections u WHERE u.video_id = v.id) '
      'ORDER BY n DESC, v.id',
      variables: [Variable.withInt(model.id)],
    ).get();
    final out = <LlmTarget>[];
    for (final r in rows) {
      final title = r.read<String>('title');
      final channel = r.read<String?>('channel');
      final hash = llmHash(model.sha256, title, channel);
      if (r.read<String?>('hash') != hash) {
        out.add((
          videoId: r.read<int>('id'),
          title: title,
          channel: channel,
          hash: hash,
        ));
      }
    }
    return out;
  }

  /// Stores one batch of LLM answers. Unanswered or "none" items are stored
  /// as insufficient evidence so they are not asked again with the same
  /// inputs. Earlier LLM rows for these videos become history.
  Future<void> writeLlmClassifications(
    LocalModelRow model,
    List<LlmResult> results,
  ) async {
    if (results.isEmpty) return;
    await transaction(() async {
      await customStatement(
        'UPDATE classifications SET is_current = 0 '
        "WHERE method = 'llm' AND is_current = 1 AND video_id IN "
        '(${List.filled(results.length, '?').join(',')})',
        [for (final r in results) r.videoId],
      );
      await batch((b) {
        for (final r in results) {
          final none = r.topicId == null;
          b.customStatement(
            'INSERT INTO classifications (video_id, method, local_model_id, '
            'taxonomy_version, schema_version, prompt_version, input_hash, '
            'topic_id, subtopic_id, confidence, score, insufficient_evidence, '
            'rationale, summary, created_at, is_current) '
            "VALUES (?, 'llm', ?, ?, ?, ?, ?, ?, NULL, ?, NULL, ?, ?, NULL, ?, 1)",
            [
              r.videoId,
              model.id,
              taxonomyVersion,
              classificationSchemaVersion,
              llmPromptVersion,
              r.hash,
              r.topicId,
              none ? 'low' : r.confidence,
              none ? 1 : 0,
              none
                  ? 'The on-device language model found no clear topic'
                  : 'Chosen by the on-device language model from the title',
              _now,
            ],
          );
        }
      });
    });
    markTablesUpdated([classifications]);
  }

  static String embeddingHash(String modelSha, int dims, String text) =>
      sha256.convert(utf8.encode('emb|$modelSha|$dims|$text')).toString();

  /// YouTube videos whose embedding is missing or outdated for [model].
  Future<List<EmbeddingInput>> videosNeedingEmbedding(
    LocalModelRow model,
  ) async {
    final rows = await customSelect(
      'SELECT v.id AS id, v.current_title AS title, c.name AS channel, '
      'e.input_hash AS hash FROM videos v '
      'LEFT JOIN channels c ON c.id = v.channel_id '
      'LEFT JOIN video_embeddings e ON e.video_id = v.id AND e.model_id = ? '
      "WHERE v.product = 'youtube' AND v.current_title IS NOT NULL",
      variables: [Variable.withInt(model.id)],
    ).get();
    final out = <EmbeddingInput>[];
    for (final r in rows) {
      final text = embeddingInput(
        r.read<String?>('title'),
        r.read<String?>('channel'),
      );
      final hash = embeddingHash(model.sha256, model.outputDims, text);
      if (r.read<String?>('hash') != hash) {
        out.add((videoId: r.read<int>('id'), text: text, hash: hash));
      }
    }
    return out;
  }

  Future<void> writeEmbeddings(
    int modelId,
    List<({int videoId, String hash, Float32List vector})> items,
  ) async {
    await batch((b) {
      for (final it in items) {
        b.insert(
          videoEmbeddings,
          VideoEmbeddingsCompanion.insert(
            videoId: it.videoId,
            modelId: modelId,
            inputHash: it.hash,
            dims: it.vector.length,
            vector: encodeVector(it.vector),
            createdAt: _now,
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<Map<int, Float32List>> loadEmbeddings(int modelId) async {
    final rows = await (select(
      videoEmbeddings,
    )..where((t) => t.modelId.equals(modelId))).get();
    return {for (final r in rows) r.videoId: decodeVector(r.vector)};
  }

  Stream<int> watchEmbeddingCount(int modelId) {
    final count = videoEmbeddings.videoId.count();
    return (selectOnly(videoEmbeddings)
          ..addColumns([count])
          ..where(videoEmbeddings.modelId.equals(modelId)))
        .watchSingle()
        .map((r) => r.read(count) ?? 0);
  }

  /// Trusted labels for neighbour voting: user corrections, channel rules,
  /// and rules results with high or medium confidence (not propagated).
  Future<Map<int, int>> labelsForPropagation() async {
    final rows = await customSelect(
      'SELECT e.video_id, e.topic_id FROM effective_video_topics e '
      'JOIN videos v ON v.id = e.video_id '
      "WHERE e.topic_id IS NOT NULL AND v.product = 'youtube' AND ("
      "e.source IN ('user', 'channel_rule') OR (e.source = 'rules' "
      "AND e.confidence IN ('high', 'medium')))",
    ).get();
    return {
      for (final r in rows) r.read<int>('video_id'): r.read<int>('topic_id'),
    };
  }

  /// YouTube videos still without a topic from rules or the user (the only
  /// ones the embedding tier may classify).
  Future<List<int>> videosWithoutTopic() async {
    final rows = await customSelect(
      'SELECT e.video_id FROM effective_video_topics e '
      'JOIN videos v ON v.id = e.video_id '
      "WHERE v.product = 'youtube' AND (e.topic_id IS NULL OR "
      "e.source = 'embedding') AND NOT EXISTS (SELECT 1 FROM "
      'user_video_corrections u WHERE u.video_id = e.video_id)',
    ).get();
    return [for (final r in rows) r.read<int>('video_id')];
  }

  /// Replaces the current embedding-tier results (older rows are kept as
  /// history with is_current = 0).
  Future<void> writeEmbeddingClassifications(
    LocalModelRow model,
    List<
      ({
        int videoId,
        int topicId,
        String confidence,
        double score,
        String rationale,
      })
    >
    results,
  ) async {
    await transaction(() async {
      await customStatement(
        'UPDATE classifications SET is_current = 0 '
        "WHERE method = 'embedding' AND is_current = 1",
      );
      await batch((b) {
        for (final r in results) {
          b.customStatement(
            'INSERT INTO classifications (video_id, method, local_model_id, '
            'taxonomy_version, schema_version, prompt_version, input_hash, '
            'topic_id, subtopic_id, confidence, score, insufficient_evidence, '
            'rationale, summary, created_at, is_current) '
            "VALUES (?, 'embedding', ?, 1, ?, 0, ?, ?, NULL, ?, ?, 0, ?, NULL, ?, 1)",
            [
              r.videoId,
              model.id,
              classificationSchemaVersion,
              model.sha256,
              r.topicId,
              r.confidence,
              r.score,
              r.rationale,
              _now,
            ],
          );
        }
      });
    });
    markTablesUpdated([classifications]);
  }

  /// Titles for a list of video ids (for "similar videos").
  Future<Map<int, ({String? title, String? channel})>> titlesForVideos(
    List<int> ids,
  ) async {
    if (ids.isEmpty) return {};
    final rows = await customSelect(
      'SELECT v.id, v.current_title, c.name FROM videos v '
      'LEFT JOIN channels c ON c.id = v.channel_id '
      'WHERE v.id IN (${List.filled(ids.length, '?').join(',')})',
      variables: [for (final i in ids) Variable.withInt(i)],
    ).get();
    return {
      for (final r in rows)
        r.read<int>('id'): (
          title: r.read<String?>('current_title'),
          channel: r.read<String?>('name'),
        ),
    };
  }
}
