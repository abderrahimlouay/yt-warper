import 'dart:typed_data';

/// Device facts that decide whether on-device AI is offered
/// (LOCAL_AI_EVALUATION §9).
class EngineCapabilities {
  const EngineCapabilities({
    required this.runtimeSupported,
    required this.apiLevel,
    required this.totalRamMb,
    required this.availableRamMb,
    required this.freeStorageMb,
    required this.abis,
  });

  static const none = EngineCapabilities(
    runtimeSupported: false,
    apiLevel: 0,
    totalRamMb: 0,
    availableRamMb: 0,
    freeStorageMb: 0,
    abis: [],
  );

  final bool runtimeSupported;
  final int apiLevel;
  final int totalRamMb;
  final int availableRamMb;
  final int freeStorageMb;
  final List<String> abis;
}

/// Battery and thermal state, checked between batches.
class SystemState {
  const SystemState({
    required this.batteryPercent,
    required this.charging,
    required this.thermalStatus,
  });

  static const unknown = SystemState(
    batteryPercent: -1,
    charging: true,
    thermalStatus: 0,
  );

  final int batteryPercent;
  final bool charging;

  /// Android PowerManager thermal status: 0 none … 3 severe … 6 shutdown.
  final int thermalStatus;

  /// Why long-running AI work should pause now, or null to continue.
  String? get pauseReason {
    if (thermalStatus >= 3) return 'The phone is hot';
    if (!charging && batteryPercent >= 0 && batteryPercent < 20) {
      return 'Battery below 20%';
    }
    return null;
  }
}

/// A model file copied into app-private storage.
class ImportedModelFile {
  const ImportedModelFile({
    required this.path,
    required this.displayName,
    required this.sizeBytes,
    required this.sha256,
  });

  final String path;
  final String displayName;
  final int sizeBytes;
  final String sha256;
}

/// Failure categories from the inference host. Never contains model output
/// or user content.
class InferenceException implements Exception {
  const InferenceException(this.code);

  final String code;

  String get message => switch (code) {
    'runtime_unavailable' =>
      'On-device AI is not supported on this phone (it needs a 64-bit '
          'processor).',
    'out_of_memory' => 'Not enough free memory to run the model.',
    'load_failed' =>
      'The model file could not be loaded. It may be damaged or made for '
          'another runtime.',
    'unknown_kind' =>
      'This file is neither an embedding model nor a language model that '
          'the app can use.',
    'too_slow' =>
      'The model is too slow on this phone (the test took more than '
          '90 seconds).',
    'invalid_output' =>
      'The model did not give usable answers in the test, so it is not '
          'used.',
    'busy' => 'The on-device model is busy. Try again in a moment.',
    'unsupported_format' => 'Only .litertlm model files are supported.',
    'storage_full' => 'Not enough free storage for this model.',
    'too_large' => 'The model file is too large.',
    'missing_file' => 'The model file is missing. Import it again.',
    'inference_failed' => 'The model could not process the input.',
    'not_loaded' => 'The model is not loaded.',
    _ => 'Something went wrong with the on-device model.',
  };

  @override
  String toString() => 'InferenceException($code)';
}

/// Model kinds read from the file's own metadata.
enum ModelKind { embedding, llm, unknown }

/// Text produced by a local LLM. Untrusted: always validated before use and
/// never logged.
class GenerationResult {
  const GenerationResult({
    required this.text,
    required this.constrained,
    required this.ms,
  });

  final String text;

  /// Whether the runtime enforced the JSON schema.
  final bool constrained;
  final int ms;
}

/// Port for on-device inference runtimes (TECHNICAL_ARCHITECTURE §7). The
/// domain never depends on a specific runtime.
abstract interface class LocalInferenceEngine {
  Future<EngineCapabilities> capabilities();

  Future<SystemState> systemState();

  /// Opens the system picker and copies the chosen file into app storage.
  /// Null when cancelled.
  Future<ImportedModelFile?> importModelFile();

  /// Reads the model kind from the file's metadata.
  Future<ModelKind> modelKind(String path);

  /// Loads a model; returns load time in milliseconds. One model is loaded
  /// at a time.
  Future<int> load(String path, {ModelKind kind = ModelKind.embedding});

  /// One greedy, stateless generation with a loaded LLM. With [jsonSchema]
  /// the runtime constrains the output when it can.
  Future<GenerationResult> generate({
    required String system,
    required String prompt,
    String? jsonSchema,
    int maxOutputTokens = 256,
  });

  /// L2-normalised embeddings with [dims] dimensions, one per text.
  Future<List<Float32List>> embed(List<String> texts, {required int dims});

  Future<void> unload();

  Future<bool> deleteModelFile(String path);
}

/// Default when no model is installed: no capabilities, rules tier only.
class NoModelEngine implements LocalInferenceEngine {
  const NoModelEngine();

  @override
  Future<EngineCapabilities> capabilities() async => EngineCapabilities.none;

  @override
  Future<SystemState> systemState() async => SystemState.unknown;

  @override
  Future<ImportedModelFile?> importModelFile() async => null;

  @override
  Future<ModelKind> modelKind(String path) async => ModelKind.unknown;

  @override
  Future<int> load(String path, {ModelKind kind = ModelKind.embedding}) =>
      Future.error(const InferenceException('runtime_unavailable'));

  @override
  Future<GenerationResult> generate({
    required String system,
    required String prompt,
    String? jsonSchema,
    int maxOutputTokens = 256,
  }) => Future.error(const InferenceException('not_loaded'));

  @override
  Future<List<Float32List>> embed(List<String> texts, {required int dims}) =>
      Future.error(const InferenceException('not_loaded'));

  @override
  Future<void> unload() async {}

  @override
  Future<bool> deleteModelFile(String path) async => false;
}
