import 'dart:math' as math;
import 'dart:typed_data';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/core/database/database_providers.dart';
import 'package:yt_warper/features/ai/application/ai_service.dart';
import 'package:yt_warper/features/ai/data/ai_store.dart';
import 'package:yt_warper/features/ai/data/litert_lm_engine.dart';
import 'package:yt_warper/features/ai/domain/known_models.dart';
import 'package:yt_warper/features/ai/domain/local_inference_engine.dart';
import 'package:yt_warper/features/ai/domain/vector_index.dart';
import 'package:yt_warper/features/classification/application/classification_service.dart';
import 'package:yt_warper/features/classification/data/classification_store.dart';
import 'package:yt_warper/features/classification/data/corrections_store.dart';

/// Deterministic stand-in for a real model: hashes words into a vector, so
/// titles sharing words are similar. Lets the pipeline be tested offline.
class FakeEngine implements LocalInferenceEngine {
  bool failLoad = false;
  bool hot = false;
  bool emitNaN = false;
  int loads = 0;
  int embedded = 0;

  @override
  Future<EngineCapabilities> capabilities() async => const EngineCapabilities(
    runtimeSupported: true,
    apiLevel: 37,
    totalRamMb: 6000,
    availableRamMb: 3000,
    freeStorageMb: 10000,
    abis: ['arm64-v8a'],
  );

  @override
  Future<SystemState> systemState() async => SystemState(
    batteryPercent: 80,
    charging: false,
    thermalStatus: hot ? 3 : 0,
  );

  @override
  Future<ImportedModelFile?> importModelFile() async => null;

  @override
  Future<int> load(String path) async {
    if (failLoad) throw const InferenceException('load_failed');
    loads++;
    return 42;
  }

  @override
  Future<List<Float32List>> embed(
    List<String> texts, {
    required int dims,
  }) async {
    embedded += texts.length;
    return [
      for (final t in texts)
        () {
          final v = Float32List(dims);
          final words = t
              .toLowerCase()
              .replaceFirst('task: classification | text: ', '')
              .split(RegExp(r'[^a-z0-9]+'))
              .where((w) => w.length > 2);
          for (final w in words) {
            v[w.hashCode.abs() % dims] += 1;
          }
          var n = 0.0;
          for (final x in v) {
            n += x * x;
          }
          n = math.sqrt(n);
          for (var i = 0; i < dims; i++) {
            v[i] = n == 0 ? (i == 0 ? 1 : 0) : v[i] / n;
          }
          if (emitNaN) v[0] = double.nan;
          return v;
        }(),
    ];
  }

  @override
  Future<void> unload() async {}

  @override
  Future<bool> deleteModelFile(String path) async => true;
}

void main() {
  group('vector utilities', () {
    test('encode/decode round trip and validation', () {
      final v = Float32List.fromList([0.6, 0.8]);
      expect(decodeVector(encodeVector(v)), v);
      expect(isValidEmbedding(v, 2), isTrue);
      expect(isValidEmbedding(Float32List.fromList([1, 1]), 2), isFalse);
      expect(
        isValidEmbedding(Float32List.fromList([double.nan, 0]), 2),
        isFalse,
      );
      expect(isValidEmbedding(v, 3), isFalse);
    });

    test('nearest returns best matches first, honouring filters', () {
      final idx = VectorIndex.fromVectors({
        1: Float32List.fromList([1, 0]),
        2: Float32List.fromList([0.8, 0.6]),
        3: Float32List.fromList([0, 1]),
      }, 2);
      final q = Float32List.fromList([1, 0]);
      expect(idx.nearest(q, 2).map((r) => r.id), [1, 2]);
      expect(idx.nearest(q, 2, exclude: {1}).map((r) => r.id), [2, 3]);
      expect(idx.nearest(q, 5, where: (id) => id == 3).single.id, 3);
    });

    test('neighbour voting needs agreement', () {
      Float32List unit(double a) =>
          Float32List.fromList([math.cos(a), math.sin(a)]);
      final vectors = {
        for (var i = 0; i < 6; i++) i: unit(0.01 * i),
        10: unit(0.02),
        for (var i = 20; i < 23; i++) i: unit(0.03 * (i - 20)),
      };
      final idx = VectorIndex.fromVectors(vectors, 2);
      const c = NeighborClassifier(k: 8, minSupporters: 4);
      // Six neighbours labelled 7, two labelled 8 -> topic 7.
      final labels = {for (var i = 0; i < 6; i++) i: 7, 20: 8, 21: 8, 22: 8};
      expect(c.classify(idx.vectorOf(10)!, idx, labels, self: 10)!.topicId, 7);
      // An even split is not enough.
      final split = {0: 7, 1: 7, 2: 7, 20: 8, 21: 8, 22: 8};
      expect(c.classify(idx.vectorOf(10)!, idx, split, self: 10), isNull);
    });

    test('embedding input uses the classification task prefix', () {
      expect(
        embeddingInput('Pasta recipe', 'Kitchen'),
        'task: classification | text: Pasta recipe — Kitchen',
      );
      expect(
        recognizeModel(recommendedEmbeddingModel.sha256)?.license,
        'Apache-2.0',
      );
      expect(recognizeModel('00'), isNull);
    });
  });

  group('AI job', () {
    late AppDatabase db;
    late FakeEngine engine;
    late ProviderContainer container;
    late int channel;

    Future<int> video(String id, String title, {int? ch}) => db
        .into(db.videos)
        .insert(
          VideosCompanion.insert(
            videoKey: 'yt:$id',
            youtubeVideoId: Value(id),
            channelId: Value(ch ?? channel),
            currentTitle: Value(title),
            product: 'youtube',
            lastSeenAt: 0,
          ),
        );

    Future<LocalModelRow> addModel() async {
      final id = await db.addModel(
        ImportedModelFile(
          path: '/data/models/m.litertlm',
          displayName: 'embeddinggemma-2-text-270m.litertlm',
          sizeBytes: recommendedEmbeddingModel.sizeBytes,
          sha256: recommendedEmbeddingModel.sha256,
        ),
      );
      return (db.select(
        db.localModels,
      )..where((t) => t.id.equals(id))).getSingle();
    }

    AiJob job() => container.read(aiJobProvider.notifier);

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      engine = FakeEngine();
      container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          localInferenceEngineProvider.overrideWithValue(engine),
        ],
      );
      channel = await db
          .into(db.channels)
          .insert(
            ChannelsCompanion.insert(
              channelKey: 'h:mix',
              name: const Value('Mixed bag'),
              firstSeenAt: 0,
              lastSeenAt: 0,
            ),
          );
    });

    tearDown(() async {
      container.dispose();
      await db.close();
    });

    test('recognised model is labelled and tested', () async {
      final m = await addModel();
      expect(m.recognizedAs, recommendedEmbeddingModel.key);
      expect(m.license, 'Apache-2.0');
      expect(await job().testModel(m), isTrue);
      final after = await (db.select(
        db.localModels,
      )..where((t) => t.id.equals(m.id))).getSingle();
      expect(after.status, 'compatible');
      expect(after.loadMs, 42);
    });

    test('a failing load marks the model incompatible', () async {
      engine.failLoad = true;
      final m = await addModel();
      expect(await job().testModel(m), isFalse);
      final after = await (db.select(
        db.localModels,
      )..where((t) => t.id.equals(m.id))).getSingle();
      expect(after.status, 'incompatible');
      expect(after.lastError, 'load_failed');
      expect(container.read(aiJobProvider), isA<AiFailed>());
    });

    test('a crash during a test is detected at the next start', () async {
      final m = await addModel();
      await db.updateModel(
        m.id,
        const LocalModelsCompanion(status: Value('testing')),
      );
      await db.markCrashedModelTests();
      final after = await (db.select(
        db.localModels,
      )..where((t) => t.id.equals(m.id))).getSingle();
      expect((after.status, after.lastError), ('incompatible', 'crashed'));
    });

    test(
      'embeds, caches, and classifies only videos without a topic',
      () async {
        // Five clear cooking videos (rules: medium/high) and one vague video
        // on another channel sharing only non-keyword words with them, so
        // neither the rules nor channel propagation can classify it.
        for (var i = 0; i < 5; i++) {
          await video('Cook_000000$i', 'Pasta recipe with nonna vittoria $i');
        }
        final other = await db
            .into(db.channels)
            .insert(
              ChannelsCompanion.insert(
                channelKey: 'h:other',
                firstSeenAt: 0,
                lastSeenAt: 0,
              ),
            );
        final vague = await video(
          'Vague_00001',
          'Nonna vittoria surprise',
          ch: other,
        );
        final corrected = await video(
          'Fixed_00001',
          'A completely unrelated title',
          ch: other,
        );
        await ClassificationService(db).runRules();
        final ids = await db.topicIdsBySlug();
        await db.setVideoTopic(corrected, topicId: ids['history/modern']);

        final m = await addModel();
        await job().testModel(m);
        await db.setModelEnabled(m.id, true);
        await job().run();

        final state = container.read(aiJobProvider) as AiIdle;
        expect(state.lastEmbedded, 7);
        expect(state.lastClassified, greaterThanOrEqualTo(1));
        final c = await db.videoClassification(vague);
        expect(c.topicId, ids['food/cooking']);
        expect(c.source, TopicSource.embedding);
        // The user's correction is untouched.
        expect(
          (await db.videoClassification(corrected)).topicId,
          ids['history/modern'],
        );

        // Second run: nothing new to embed.
        final before = engine.embedded;
        await job().run();
        expect(engine.embedded, before);
        expect((container.read(aiJobProvider) as AiIdle).lastEmbedded, 0);
      },
    );

    test('pauses when the phone is hot and resumes later', () async {
      for (var i = 0; i < 40; i++) {
        await video('Many_${i.toString().padLeft(6, '0')}', 'Video $i');
      }
      final m = await addModel();
      await job().testModel(m);
      await db.setModelEnabled(m.id, true);
      engine.hot = true;
      await job().run();
      expect(container.read(aiJobProvider), isA<AiPaused>());
      expect(await db.loadEmbeddings(m.id), isEmpty);
      engine.hot = false;
      await job().run();
      expect((await db.loadEmbeddings(m.id)).length, 40);
    });

    test('invalid vectors from the model are discarded', () async {
      await video('Bad_0000001', 'Anything');
      final m = await addModel();
      await job().testModel(m);
      await db.setModelEnabled(m.id, true);
      engine.emitNaN = true;
      await job().run();
      expect(await db.loadEmbeddings(m.id), isEmpty);
    });

    test('deleting a model removes its embeddings and topics', () async {
      for (var i = 0; i < 5; i++) {
        await video('Cook_000000$i', 'Pasta recipe with nonna vittoria $i');
      }
      final other = await db
          .into(db.channels)
          .insert(
            ChannelsCompanion.insert(
              channelKey: 'h:other',
              firstSeenAt: 0,
              lastSeenAt: 0,
            ),
          );
      final vague = await video(
        'Vague_00001',
        'Nonna vittoria surprise',
        ch: other,
      );
      await ClassificationService(db).runRules();
      final m = await addModel();
      await job().testModel(m);
      await db.setModelEnabled(m.id, true);
      await job().run();
      expect(
        (await db.videoClassification(vague)).source,
        TopicSource.embedding,
      );
      await db.deleteModelRow(m.id);
      expect(await db.select(db.videoEmbeddings).get(), isEmpty);
      expect((await db.videoClassification(vague)).topicId, isNull);
    });

    test('only one embedding model is enabled at a time', () async {
      final a = await addModel();
      final b = await addModel();
      await db.setModelEnabled(a.id, true);
      await db.setModelEnabled(b.id, true);
      final rows = await db.select(db.localModels).get();
      expect(rows.where((r) => r.enabled).map((r) => r.id), [b.id]);
    });
  });
}
