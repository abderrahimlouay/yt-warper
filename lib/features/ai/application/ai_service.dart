import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../data/ai_store.dart';
import '../data/litert_lm_engine.dart';
import '../domain/local_inference_engine.dart';
import '../domain/vector_index.dart';

/// State of the on-device AI job shown in Settings → On-device AI.
sealed class AiJobState {
  const AiJobState();
}

class AiIdle extends AiJobState {
  const AiIdle({this.lastClassified, this.lastEmbedded});
  final int? lastClassified;
  final int? lastEmbedded;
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

  @override
  AiJobState build() => const AiIdle();

  AppDatabase get _db => ref.read(appDatabaseProvider);
  LocalInferenceEngine get _engine => ref.read(localInferenceEngineProvider);

  bool get busy =>
      state is AiTesting || state is AiEmbedding || state is AiClassifying;

  /// Loads the model and embeds a test sentence. The status is written as
  /// `testing` first so a native crash is detected at the next start.
  Future<bool> testModel(LocalModelRow model) async {
    if (busy) return false;
    state = const AiTesting();
    await _db.updateModel(
      model.id,
      const LocalModelsCompanion(status: Value('testing')),
    );
    try {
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

  void stop() {
    if (state is AiEmbedding) {
      _stop = true;
      final s = state as AiEmbedding;
      state = AiEmbedding(s.done, s.total, stopping: true);
    }
  }

  /// Embeds new or changed videos, then classifies videos without a topic.
  /// Resumable: finished batches are stored, so a later run continues.
  Future<void> run() async {
    if (busy) return;
    final model = await _db.enabledEmbeddingModel();
    if (model == null) return;
    _stop = false;
    var embedded = 0;
    try {
      final pending = await _db.videosNeedingEmbedding(model);
      if (pending.isNotEmpty) {
        state = AiEmbedding(0, pending.length);
        await _engine.load(model.filePath);
        for (var i = 0; i < pending.length; i += batchSize) {
          if (_stop) {
            state = const AiPaused('Stopped. Your progress is kept.');
            return;
          }
          final pause = (await _engine.systemState()).pauseReason;
          if (pause != null) {
            state = AiPaused('$pause. Your progress is kept.');
            return;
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
      state = AiIdle(lastClassified: results.length, lastEmbedded: embedded);
    } on InferenceException catch (e) {
      state = AiFailed(e.message);
    } finally {
      await _engine.unload().catchError((Object _) {});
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
