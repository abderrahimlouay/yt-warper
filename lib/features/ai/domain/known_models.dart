/// Models whose published checksums the app recognises (LOCAL_AI_EVALUATION
/// §7). Matching a checksum shows a "recognised model" badge; nothing is ever
/// downloaded. Values checked on 2026-12-07 against the Hugging Face API for
/// litert-community/embeddinggemma-2-text-270m-litert-lm (Apache-2.0, not
/// gated).
class KnownModel {
  const KnownModel({
    required this.key,
    required this.name,
    required this.fileName,
    required this.sha256,
    required this.sizeBytes,
    required this.license,
    required this.source,
  });

  final String key;
  final String name;
  final String fileName;
  final String sha256;
  final int sizeBytes;
  final String license;
  final String source;
}

const List<KnownModel> knownModels = [
  KnownModel(
    key: 'embeddinggemma-2-text-270m',
    name: 'EmbeddingGemma 2 Text (270M)',
    fileName: 'embeddinggemma-2-text-270m.litertlm',
    sha256: '2d079ee2f6f066b1f368e8d7c819f55214eaef1d0513b312321901f30ab286fb',
    sizeBytes: 164626432,
    license: 'Apache-2.0',
    source:
        'huggingface.co/litert-community/embeddinggemma-2-text-270m-litert-lm',
  ),
];

/// The model the app suggests (shown with download instructions).
const KnownModel recommendedEmbeddingModel = KnownModel(
  key: 'embeddinggemma-2-text-270m',
  name: 'EmbeddingGemma 2 Text (270M)',
  fileName: 'embeddinggemma-2-text-270m.litertlm',
  sha256: '2d079ee2f6f066b1f368e8d7c819f55214eaef1d0513b312321901f30ab286fb',
  sizeBytes: 164626432,
  license: 'Apache-2.0',
  source:
      'huggingface.co/litert-community/embeddinggemma-2-text-270m-litert-lm',
);

KnownModel? recognizeModel(String sha256) {
  final s = sha256.toLowerCase();
  for (final m in knownModels) {
    if (m.sha256 == s) return m;
  }
  return null;
}

/// EmbeddingGemma task prefix for classification-style embeddings
/// (LiteRT-LM embedding docs: "task: classification | text:").
String embeddingInput(String? title, String? channel) {
  final t = (title ?? '').trim();
  final c = (channel ?? '').trim();
  final body = c.isEmpty ? t : '$t — $c';
  return 'task: classification | text: $body';
}
