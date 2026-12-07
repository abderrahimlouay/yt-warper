import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../classification/data/classification_store.dart';
import '../data/ai_store.dart';
import '../data/litert_lm_engine.dart';
import '../domain/llm_tasks.dart';
import '../domain/local_inference_engine.dart';
import '../domain/vector_index.dart';

/// State of the on-device AI job shown in Settings → On-device AI.
sealed class AiJobState {
  const AiJobState();
}

class AiIdle extends AiJobState {
  const AiIdle({this.lastClassified, this.lastEmbedded, this.lastAsked});
  final int? lastClassified;
  final int? lastEmbedded;

  /// Videos the language model found a topic for in the last run.
  final int? lastAsked;
}

class AiTesting extends AiJobState {
  const AiTesting();
}

class AiEmbedding extends AiJobState {
  const AiEmbedding(this.done, this.total, {this.stopping = false});
  final int done;
  final int total;
  final bool stopping;
}

/// The language model is reading titles that still have no topic.
class AiAsking extends AiJobState {
  const AiAsking(this.done, this.total, {this.stopping = false});
  final int done;
  final int total;
  final bool stopping;
}

/// A Wrapped summary is being written.
class AiSummarizing extends AiJobState {
  const AiSummarizing();
}

class AiClassifying extends AiJobState {
  const AiClassifying();
}

class AiPaused extends AiJobState {
  const AiPaused(this.reason);
  final String reason;
}

class AiFailed extends AiJobState {
  const AiFailed(this.message);
  final String message;
}

/// Pure neighbour-voting step, run in a background isolate.
List<
  ({
    int videoId,
    int topicId,
    String confidence,
    double score,
    String rationale,
  })
>
classifyByNeighbors({
  required Map<int, Float32List> vectors,
  required int dims,
  required Map<int, int> labels,
  required List<int> targets,
  NeighborClassifier classifier = const NeighborClassifier(),
}) {
  final index = VectorIndex.fromVectors(vectors, dims);
  final out =
      <
        ({
          int videoId,
          int topicId,
          String confidence,
          double score,
          String rationale,
        })
      >[];
  for (final v in targets) {
    final q = index.vectorOf(v);
    if (q == null) continue;
    final vote = classifier.classify(q, index, labels, self: v);
    if (vote == null) continue;
    out.add((
      videoId: v,
      topicId: vote.topicId,
      confidence: vote.share >= 0.8 && vote.supporters >= 6 ? 'medium' : 'low',
      score: vote.share,
      rationale: 'Similar to ${vote.supporters} of your videos on this topic',
    ));
  }
  return out;
}

/// Orchestrates the embedding tier (ADR-008, LOCAL_AI_EVALUATION §5).
class AiJob extends Notifier<AiJobState> {
  bool _stop = false;
  static const int batchSize = 16;

  /// Latency limit for the LLM test batch (ADR-018); lowered in tests.
  int gateMs = llmGateMs;

  @override
  AiJobState build() => const AiIdle();

  AppDatabase get _db => ref.read(appDatabaseProvider);
  LocalInferenceEngine get _engine => ref.read(localInferenceEngineProvider);

  bool get busy =>
      state is AiTesting ||
      state is AiEmbedding ||
      state is AiClassifying ||
      state is AiAsking ||
      state is AiSummarizing;

  /// Loads the model and runs a fixed synthetic task: one test sentence for
  /// an embedding model, one test batch for a language model. The status is
  /// written as `testing` first so a native crash is detected at the next
  /// start.
  Future<bool> testModel(LocalModelRow model) async {
    if (busy) return false;
    state = const AiTesting();
    await _db.updateModel(
      model.id,
      const LocalModelsCompanion(status: Value('testing')),
    );
    try {
      if (model.kind == 'llm') return await _testLlm(model);
      final loadMs = await _engine.load(model.filePath);
      final v = await _engine.embed([
        'task: classification | text: test',
      ], dims: model.outputDims);
      if (v.length != 1 || !isValidEmbedding(v.first, model.outputDims)) {
        throw const InferenceException('inference_failed');
      }
      await _db.updateModel(
        model.id,
        LocalModelsCompanion(
          status: const Value('compatible'),
          loadMs: Value(loadMs),
          lastError: const Value(null),
        ),
      );
      state = const AiIdle();
      return true;
    } on InferenceException catch (e) {
      await _db.updateModel(
        model.id,
        LocalModelsCompanion(
          status: const Value('incompatible'),
          enabled: const Value(false),
          lastError: Value(e.code),
        ),
      );
      state = AiFailed(e.message);
      return false;
    } finally {
      await _engine.unload().catchError((Object _) {});
    }
  }

  Future<bool> _testLlm(LocalModelRow model) async {
    final loadMs = await _engine.load(model.filePath, kind: ModelKind.llm);
    final nodes = await _db.llmTaxonomy();
    final slugs = {for (final n in nodes) n.slug};
    final watch = Stopwatch()..start();
    final answers = await _askBatch(nodes, slugs, [
      for (final t in llmTestBatch) (title: t.title, channel: t.channel),
    ]);
    watch.stop();
    var correct = 0;
    for (var i = 0; i < llmTestBatch.length; i++) {
      final slug = answers[i]?.slug;
      if (slug != null && llmTestBatch[i].expected.contains(slug)) correct++;
    }
    final ms = watch.elapsedMilliseconds;
    final String? error = answers.isEmpty
        ? 'invalid_output'
        : ms > gateMs
        ? 'too_slow'
        : null;
    await _db.updateModel(
      model.id,
      LocalModelsCompanion(
        status: Value(error == null ? 'compatible' : 'incompatible'),
        enabled: error == null ? const Value.absent() : const Value(false),
        loadMs: Value(loadMs),
        benchMs: Value(ms),
        testCorrect: Value(correct),
        lastError: Value(error),
      ),
    );
    if (error != null) {
      state = AiFailed(InferenceException(error).message);
      return false;
    }
    state = const AiIdle();
    return true;
  }

  /// Asks the loaded LLM about one batch. Output that fails validation is
  /// retried once as two half-batches (AI_AND_TOPIC_CLASSIFICATION §13).
  /// Returns validated answers by item index; missing items had no usable
  /// answer.
  Future<Map<int, LlmAnswer>> _askBatch(
    List<TaxonomyNode> nodes,
    Set<String> slugs,
    List<LlmItem> items, {
    bool retry = true,
  }) async {
    final reply = await _engine.generate(
      system: classificationSystemPrompt(nodes),
      prompt: classificationUserPrompt(items),
      jsonSchema: classificationSchema(items.length, slugs),
      maxOutputTokens: 24 * items.length + 32,
    );
    final parsed = parseClassification(reply.text, items.length, slugs);
    if (parsed != null && parsed.length == items.length) return parsed;
    if (!retry || items.length < 2) return parsed ?? const {};
    final half = items.length ~/ 2;
    final first = await _askBatch(
      nodes,
      slugs,
      items.sublist(0, half),
      retry: false,
    );
    final second = await _askBatch(
      nodes,
      slugs,
      items.sublist(half),
      retry: false,
    );
    return {
      ...?parsed,
      ...first,
      for (final e in second.entries) e.key + half: e.value,
    };
  }

  void stop() {
    final s = state;
    if (s is AiEmbedding) {
      _stop = true;
      state = AiEmbedding(s.done, s.total, stopping: true);
    } else if (s is AiAsking) {
      _stop = true;
      state = AiAsking(s.done, s.total, stopping: true);
    }
  }

  /// Runs the enabled tiers: embeddings (new or changed videos, then
  /// neighbour voting) and, only when [includeLlm] is true, the language
  /// model (videos still without a topic). Automatic runs (app start, after
  /// an import) leave the slow language model out; it runs only when the
  /// user taps Run or Resume. Resumable: finished batches are stored, so a
  /// later run continues.
  Future<void> run({bool includeLlm = false}) async {
    if (busy) return;
    final model = await _db.enabledEmbeddingModel();
    final llm = includeLlm ? await _db.enabledLlmModel() : null;
    if (model == null && llm == null) return;
    _stop = false;
    int? classified;
    int? embedded;
    try {
      if (model != null) {
        final r = await _runEmbeddings(model);
        if (r == null) return;
        (classified, embedded) = r;
      }
      int? asked;
      if (llm != null) {
        asked = await _runLlm(llm);
        if (asked == null) return;
      }
      state = AiIdle(
        lastClassified: classified,
        lastEmbedded: embedded,
        lastAsked: asked,
      );
    } on InferenceException catch (e) {
      state = AiFailed(e.message);
    } finally {
      await _engine.unload().catchError((Object _) {});
    }
  }

  /// Null when paused or stopped (state already set).
  Future<int?> _runLlm(LocalModelRow model) async {
    final pending = await _db.videosForLlm(model);
    if (pending.isEmpty) return 0;
    final nodes = await _db.llmTaxonomy();
    final slugs = {for (final n in nodes) n.slug};
    final ids = await _db.topicIdsBySlug();
    state = AiAsking(0, pending.length);
    await _engine.load(model.filePath, kind: ModelKind.llm);
    var found = 0;
    for (var i = 0; i < pending.length; i += llmBatchSize) {
      if (_stop) {
        state = const AiPaused('Stopped. Your progress is kept.');
        return null;
      }
      final pause = (await _engine.systemState()).pauseReason;
      if (pause != null) {
        state = AiPaused('$pause. Your progress is kept.');
        return null;
      }
      final chunk = pending.sublist(
        i,
        i + llmBatchSize > pending.length ? pending.length : i + llmBatchSize,
      );
      final answers = await _askBatch(nodes, slugs, [
        for (final c in chunk) (title: c.title, channel: c.channel),
      ]);
      final results = <LlmResult>[];
      for (var j = 0; j < chunk.length; j++) {
        final a = answers[j];
        final topicId = a?.slug == null ? null : ids[a!.slug];
        if (topicId != null) found++;
        results.add((
          videoId: chunk[j].videoId,
          hash: chunk[j].hash,
          topicId: topicId,
          confidence: a?.confidence ?? 'low',
        ));
      }
      await _db.writeLlmClassifications(model, results);
      state = AiAsking(i + chunk.length, pending.length);
    }
    return found;
  }

  /// Returns (classified, embedded), or null when paused or stopped.
  Future<(int, int)?> _runEmbeddings(LocalModelRow model) async {
    var embedded = 0;
    final pending = await _db.videosNeedingEmbedding(model);
    if (pending.isNotEmpty) {
      state = AiEmbedding(0, pending.length);
      await _engine.load(model.filePath);
      for (var i = 0; i < pending.length; i += batchSize) {
        if (_stop) {
          state = const AiPaused('Stopped. Your progress is kept.');
          return null;
        }
        final pause = (await _engine.systemState()).pauseReason;
        if (pause != null) {
          state = AiPaused('$pause. Your progress is kept.');
          return null;
        }
        final chunk = pending.sublist(
          i,
          i + batchSize > pending.length ? pending.length : i + batchSize,
        );
        final vectors = await _engine.embed([
          for (final c in chunk) c.text,
        ], dims: model.outputDims);
        final items = <({int videoId, String hash, Float32List vector})>[];
        for (var j = 0; j < chunk.length; j++) {
          if (isValidEmbedding(vectors[j], model.outputDims)) {
            items.add((
              videoId: chunk[j].videoId,
              hash: chunk[j].hash,
              vector: vectors[j],
            ));
          }
        }
        await _db.writeEmbeddings(model.id, items);
        embedded += items.length;
        state = AiEmbedding(i + chunk.length, pending.length);
      }
    }
    state = const AiClassifying();
    final vectors = await _db.loadEmbeddings(model.id);
    final labels = await _db.labelsForPropagation();
    final targets = await _db.videosWithoutTopic();
    final dims = model.outputDims;
    final results = await Isolate.run(
      () => classifyByNeighbors(
        vectors: vectors,
        dims: dims,
        labels: labels,
        targets: targets,
      ),
      debugName: 'neighbor-classifier',
    );
    await _db.writeEmbeddingClassifications(model, results);
    await _engine.unload();
    return (results.length, embedded);
  }

  /// Writes a neutral summary of [facts] with the enabled language model.
  /// Cached by facts, model and prompt version. Returns null when no usable
  /// summary could be written; throws [InferenceException] for engine
  /// failures.
  Future<String?> summarize(Map<String, Object?> facts) async {
    final model = await _db.enabledLlmModel();
    if (model == null) throw const InferenceException('not_loaded');
    final key =
        aiSummaryKeyPrefix +
        sha256
            .convert(
              utf8.encode(
                '${model.sha256}|$summaryPromptVersion|${jsonEncode(facts)}',
              ),
            )
            .toString();
    final cached = await _db.getSetting(key);
    if (cached != null) return cached;
    if (busy) throw const InferenceException('busy');
    state = const AiSummarizing();
    try {
      await _engine.load(model.filePath, kind: ModelKind.llm);
      for (var attempt = 0; attempt < 2; attempt++) {
        final reply = await _engine.generate(
          system: summarySystemPrompt,
          prompt: summaryUserPrompt(facts),
          maxOutputTokens: 120,
        );
        final text = validateSummary(reply.text, facts);
        if (text != null) {
          await _db.setSetting(key, text);
          return text;
        }
      }
      return null;
    } finally {
      await _engine.unload().catchError((Object _) {});
      state = const AiIdle();
    }
  }
}

final aiJobProvider = NotifierProvider<AiJob, AiJobState>(AiJob.new);

final modelsProvider = StreamProvider<List<LocalModelRow>>(
  (ref) => ref.watch(appDatabaseProvider).watchModels(),
);

final capabilitiesProvider = FutureProvider<EngineCapabilities>((ref) async {
  try {
    return await ref.watch(localInferenceEngineProvider).capabilities();
  } on InferenceException {
    return EngineCapabilities.none;
  }
});

/// Vectors of the enabled model, for "similar videos". Reloaded when the
/// number of stored embeddings changes.
final embeddingIndexProvider = FutureProvider<VectorIndex?>((ref) async {
  final models = ref.watch(modelsProvider).value ?? const <LocalModelRow>[];
  final model = models
      .where((m) => m.enabled && m.status == 'compatible')
      .firstOrNull;
  if (model == null) return null;
  final db = ref.watch(appDatabaseProvider);
  ref.watch(embeddingCountProvider(model.id));
  final vectors = await db.loadEmbeddings(model.id);
  if (vectors.isEmpty) return null;
  return VectorIndex.fromVectors(vectors, model.outputDims);
});

final embeddingCountProvider = StreamProvider.family<int, int>(
  (ref, modelId) => ref.watch(appDatabaseProvider).watchEmbeddingCount(modelId),
);

typedef SimilarVideo = ({
  int videoId,
  String? title,
  String? channel,
  double score,
});

final similarVideosProvider = FutureProvider.autoDispose
    .family<List<SimilarVideo>, int>((ref, videoId) async {
      final index = await ref.watch(embeddingIndexProvider.future);
      final q = index?.vectorOf(videoId);
      if (index == null || q == null) return const [];
      final near = index.nearest(q, 5, exclude: {videoId});
      final titles = await ref.read(appDatabaseProvider).titlesForVideos([
        for (final n in near) n.id,
      ]);
      return [
        for (final n in near)
          (
            videoId: n.id,
            title: titles[n.id]?.title,
            channel: titles[n.id]?.channel,
            score: n.score,
          ),
      ];
    });
