import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:yt_warper/features/ai/domain/local_inference_engine.dart';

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
  Future<ModelKind> modelKind(String path) async =>
      path.contains('llm') ? ModelKind.llm : ModelKind.embedding;

  @override
  Future<int> load(String path, {ModelKind kind = ModelKind.embedding}) async {
    if (failLoad) throw const InferenceException('load_failed');
    loads++;
    loadedKind = kind;
    return 42;
  }

  // ------------------------------------------------------------ fake LLM

  ModelKind? loadedKind;

  /// Every user prompt sent to the fake LLM (synthetic test data only).
  final List<String> prompts = [];

  /// Replaces the reply when set (to test malformed output).
  String Function(String prompt)? replyOverride;

  /// Reply to summary requests.
  String summaryReply = 'You had 12 watch events in 2025.';

  /// Keyword → slug rules of the fake classifier; anything else is "none".
  Map<String, String> answers = const {
    'pasta': 'food/cooking',
    'nonna': 'food/cooking',
    'pancakes': 'food/cooking',
    'goal': 'sports/football',
    'real madrid': 'sports/football',
    'python': 'technology/programming',
    'provence': 'travel/travel',
    'speedrun': 'gaming/video-games',
    'الثقوب': 'science/space-astronomy',
    'الإنجليزية': 'education/languages',
    'oil change': 'vehicles/cars',
  };

  @override
  Future<GenerationResult> generate({
    required String system,
    required String prompt,
    String? jsonSchema,
    int maxOutputTokens = 256,
  }) async {
    if (loadedKind != ModelKind.llm) {
      throw const InferenceException('not_loaded');
    }
    prompts.add(prompt);
    final override = replyOverride;
    if (override != null) {
      return GenerationResult(text: override(prompt), constrained: true, ms: 1);
    }
    if (!system.startsWith('You sort')) {
      return GenerationResult(text: summaryReply, constrained: false, ms: 1);
    }
    final items =
        (jsonDecode(prompt) as Map<String, Object?>)['items']! as List<Object?>;
    final out = [
      for (final it in items.cast<Map<String, Object?>>())
        {
          'item_id': it['item_id'],
          'topic':
              answers.entries
                  .where(
                    (e) =>
                        (it['title']! as String).toLowerCase().contains(e.key),
                  )
                  .map((e) => e.value)
                  .firstOrNull ??
              'none',
          'confidence': 'high',
        },
    ];
    return GenerationResult(
      text: jsonEncode({'items': out}),
      constrained: true,
      ms: 1,
    );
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
