import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/local_inference_engine.dart';

/// LiteRT-LM through the app's own Kotlin bridge (InferenceHost.kt, ADR-009).
class LiteRtLmEngine implements LocalInferenceEngine {
  const LiteRtLmEngine();

  static const MethodChannel _channel = MethodChannel('yt_warper/inference');

  Future<T?> _call<T>(String method, [Map<String, Object?>? args]) async {
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on PlatformException catch (e) {
      throw InferenceException(e.code);
    } on MissingPluginException {
      throw const InferenceException('runtime_unavailable');
    }
  }

  @override
  Future<EngineCapabilities> capabilities() async {
    final m = await _call<Map<Object?, Object?>>('capabilities');
    if (m == null) return EngineCapabilities.none;
    int i(String k) => (m[k] as num?)?.toInt() ?? 0;
    return EngineCapabilities(
      runtimeSupported: m['runtimeSupported'] == true,
      apiLevel: i('apiLevel'),
      totalRamMb: i('totalRamMb'),
      availableRamMb: i('availableRamMb'),
      freeStorageMb: i('freeStorageMb'),
      abis: [
        for (final a in (m['abis'] as List<Object?>?) ?? const [])
          if (a is String) a,
      ],
    );
  }

  @override
  Future<SystemState> systemState() async {
    final m = await _call<Map<Object?, Object?>>('systemState');
    if (m == null) return SystemState.unknown;
    return SystemState(
      batteryPercent: (m['batteryPercent'] as num?)?.toInt() ?? -1,
      charging: m['charging'] == true,
      thermalStatus: (m['thermalStatus'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  Future<ImportedModelFile?> importModelFile() async {
    final m = await _call<Map<Object?, Object?>>('pickModel');
    if (m == null) return null;
    final path = m['path'];
    final sha = m['sha256'];
    final size = m['sizeBytes'];
    if (path is! String || sha is! String || size is! num) {
      throw const InferenceException('internal');
    }
    return ImportedModelFile(
      path: path,
      displayName: m['displayName'] as String? ?? 'model.litertlm',
      sizeBytes: size.toInt(),
      sha256: sha,
    );
  }

  @override
  Future<ModelKind> modelKind(String path) async =>
      switch (await _call<String>('modelKind', {'path': path})) {
        'llm' => ModelKind.llm,
        'embedding' => ModelKind.embedding,
        _ => ModelKind.unknown,
      };

  @override
  Future<int> load(String path, {ModelKind kind = ModelKind.embedding}) async {
    final m = await _call<Map<Object?, Object?>>('load', {
      'path': path,
      'kind': kind.name,
    });
    return (m?['loadMs'] as num?)?.toInt() ?? 0;
  }

  /// Output larger than this is rejected before any parsing.
  static const int maxOutputChars = 16 * 1024;

  @override
  Future<GenerationResult> generate({
    required String system,
    required String prompt,
    String? jsonSchema,
    int maxOutputTokens = 256,
  }) async {
    final m = await _call<Map<Object?, Object?>>('generate', {
      'system': system,
      'prompt': prompt,
      'schema': jsonSchema,
      'maxOutputTokens': maxOutputTokens,
    });
    final text = m?['text'];
    if (text is! String || text.length > maxOutputChars) {
      throw const InferenceException('inference_failed');
    }
    return GenerationResult(
      text: text,
      constrained: m?['constrained'] == true,
      ms: (m?['ms'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  Future<List<Float32List>> embed(
    List<String> texts, {
    required int dims,
  }) async {
    if (texts.isEmpty) return const [];
    final m = await _call<Map<Object?, Object?>>('embed', {
      'texts': texts,
      'outputSize': dims,
    });
    final data = m?['data'];
    final outDims = (m?['dims'] as num?)?.toInt() ?? 0;
    final count = (m?['count'] as num?)?.toInt() ?? 0;
    // Model output is untrusted: validate shape before use.
    if (data is! Uint8List ||
        count != texts.length ||
        outDims <= 0 ||
        data.lengthInBytes != count * outDims * 4) {
      throw const InferenceException('inference_failed');
    }
    final all = data.buffer.asByteData(data.offsetInBytes, data.lengthInBytes);
    return [
      for (var i = 0; i < count; i++)
        Float32List.fromList([
          for (var j = 0; j < outDims; j++)
            all.getFloat32((i * outDims + j) * 4, Endian.little),
        ]),
    ];
  }

  @override
  Future<void> unload() => _call<void>('unload');

  @override
  Future<bool> deleteModelFile(String path) async =>
      await _call<bool>('deleteModel', {'path': path}) ?? false;
}

final localInferenceEngineProvider = Provider<LocalInferenceEngine>(
  (ref) => const LiteRtLmEngine(),
);
