# Local AI Evaluation

Checked: **2026-12-07**. Figures are copied from official pages where stated. Everything else is marked unresolved. No benchmark in this document was run by this project; all project measurements are pending (§6).

## 1. Sources

| Topic | Source |
|---|---|
| LiteRT-LM overview, model table, backends, languages | https://developers.google.com/edge/litert-lm/overview (ai.google.dev redirects here) |
| LiteRT-LM Android (Kotlin) guide | https://developers.google.com/edge/litert-lm/android |
| LiteRT-LM embedding models | https://developers.google.com/edge/litert-lm/embedding_models |
| Gemma 4 on LiteRT-LM (license, per-device figures) | https://developers.google.com/edge/litert-lm/models/gemma-4 |
| LiteRT (TFLite successor) Android | https://developers.google.com/edge/litert/android |
| MediaPipe LLM Inference status | Official page now redirects to LiteRT-LM content. Deprecation reported by secondary sources (e.g. [DEV article](https://dev.to/charleshartmann/mediapipe-llm-inference-is-maintenance-only-start-on-litert-lm-and-add-this-abi-check-48h2)); an official deprecation statement was **not** retrieved |
| llama.cpp Android | https://github.com/ggml-org/llama.cpp/blob/master/docs/android.md |
| ONNX Runtime Mobile | https://onnxruntime.ai/docs/get-started/with-mobile.html, NNAPI EP page |
| flutter_gemma (community) | https://pub.dev/documentation/flutter_gemma/1.11.2/ and sibling packages `flutter_gemma_litertlm`, `flutter_gemma_embeddings` |

## 2. Runtime comparison

| Runtime | Android support (verified) | Formats | Acceleration | Flutter integration | Notes / unresolved |
|---|---|---|---|---|---|
| **LiteRT-LM** | Kotlin API **Stable**, for "Native Android apps"; Maven `com.google.ai.edge.litertlm:litertlm-android` | `.litertlm` (LiteRT Community on Hugging Face; convert from safetensors with `litert-torch`) | CPU, GPU (requires `uses-native-library` for `libOpenCL.so`, `libvndksupport.so`), NPU on Android | Flutter listed as "Community (flutter_gemma)"; otherwise our own Kotlin bridge | Min API level, ABIs, runtime license: **unresolved** (check the GitHub repo). Function calling with constrained decoding documented; generic JSON-schema output unresolved. Embeddings via `engine.computeEmbedding`. |
| **LiteRT (TFLite)** | `CompiledModel` API; v2.4.1 (2026-11-25); min SDK 24 for v2.x | `.tflite` | CPU/GPU/NPU | Via plugin | Good for small encoder/classifier models; LLM orchestration is LiteRT-LM's job |
| **MediaPipe LLM Inference (Android)** | Reported as deprecated/maintenance-only in favour of LiteRT-LM | `.task` | — | flutter_gemma (older versions) | **Do not adopt** for new work |
| **llama.cpp** | Android via `examples/llama.android` or NDK cross-compile (`arm64-v8a`, `android-28` in the documented example) | GGUF | CPU (docs mention SME2 for Arm); GPU backends not confirmed by the Android doc | Community Dart bindings (unverified) or our own JNI bridge | License not shown on the fetched page (**verify**; believed MIT). Broadest model choice. |
| **ONNX Runtime Mobile** | iOS and Android; NNAPI EP requires Android 8.1+ (9+ recommended) | `.onnx` / `.ort` | NNAPI, XNNPACK, QNN (details unverified) | Community `onnxruntime` package (unverified) | Good for small encoders (e.g. sentence-embedding models); tokenizer must be implemented separately |
| **Pure Dart rules + statistics** | Everywhere | — | — | Native | Zero model, deterministic; the baseline Tier 0 |

## 3. Candidate models (official figures)

### Embeddings (LiteRT-LM embedding table)
| Model | Modality | Size | Text-embedding latency (official) |
|---|---|---|---|
| **EmbeddingGemma 2 Text (270M)** | text | **165 MB** | S26 Ultra CPU 27.1 ms, GPU 25.9 ms; Pixel 11 Pro TPU 8.3 ms (the table does not say which variant was measured) |
| EmbeddingGemma 2 Text-Vision (440M) | text, image | 388 MB | — |
| EmbeddingGemma 2 (740M) | text, image, video, audio | 485 MB | — |

Task prefixes are documented (`task: classification | text:`, `task: clustering | text:`, …). **License of EmbeddingGemma 2 is unresolved** (the original EmbeddingGemma used the Gemma Terms of Use per third-party listings; the model card must be checked).

### Small LLMs (LiteRT-LM model table; prefill/decode tokens/s)
| Model | Size | Example device figures |
|---|---|---|
| FunctionGemma (base) | 289 MB | S25 Ultra CPU 2238 / 154 |
| Qwen2.5-0.5B | 521 MB | S24 Ultra CPU 251 / 30 |
| Qwen3-0.6B | 586 MB | Vivo X300 Pro CPU 165 / 9, GPU 580 / 21 |
| Gemma3-1B | 1005 MB | S24 Ultra CPU 177 / 33, GPU 1191 / 24 |
| Qwen2.5-1.5B | 1598 MB | S25 Ultra CPU 298 / 34, GPU 1668 / 31 |
| **Gemma4-E2B** | 2583 MB | S26 Ultra CPU 557 / 47 (TTFT 1.8 s, peak CPU memory 1733 MB); GPU 3808 / 52 (TTFT 0.3 s, 676 MB) |
| Gemma4-E4B | 3654 MB | S26 Ultra CPU 195 / 18 (peak 3283 MB) |

Gemma 4 is **Apache-2.0** (verified on the Gemma 4 page). Licenses for Qwen, Gemma 3, and FunctionGemma packages: **verify each model card**.

All official figures come from flagship devices. **Mid-range performance is unknown and must be measured.**

## 4. Paths evaluated

| Path | Quality (expected) | Resources | Predictability | Verdict |
|---|---|---|---|---|
| A. Rules + local embeddings | Good for topic assignment given title + channel; strong with channel propagation and user corrections | ~165 MB model; ~25 ms/item on flagship → ~40 min for 100k titles at that speed on CPU (estimate; measure) | High (deterministic vectors) | **Recommended core** |
| B. Small quantized LLM only | Richer tags and summaries; risk of hallucinated topics from short titles | 0.5–2.6 GB file; 1–2 GB peak RAM; seconds per item → many hours for a large library; thermal load | Low–medium | Not suitable as the sole path |
| C. Hybrid (A + LLM for ambiguous items and summaries) | Best | Same as A, plus the LLM only for perhaps 5–15% of items (estimate) | Medium | **Recommended target for Release 3** |

## 5. Recommendation

1. **MVP:** Tier 0 rules plus channel propagation. No model and no native inference code. This proves the product works without AI.
2. **Release 2:** LiteRT-LM via a **first-party thin Kotlin plugin** (Pigeon channel) implementing `LocalInferenceEngine`, with **EmbeddingGemma 2 Text (270M, 165 MB)** as the reference embedding model, subject to license confirmation. Why a first-party bridge instead of `flutter_gemma`: the official Kotlin API is stable; we need full control to guarantee that no network code path exists (community plugins commonly include model download helpers); and the bridge surface is small (load, embed, generate, unload). `flutter_gemma` remains a fallback if bridge effort proves high. If chosen, it must be audited and run under the no-INTERNET manifest.
3. **Release 3:** optional small LLM for ambiguous items. Reference candidates are Gemma4-E2B (Apache-2.0; 2.58 GB) for capable devices and Qwen3-0.6B or Gemma3-1B for mid-range devices, chosen by measurement and license review.
4. **Alternative runtime:** llama.cpp (GGUF), behind the same interface, if LiteRT-LM's minimum API level, ABI coverage, or model availability proves restrictive.

## 6. Benchmark methodology (to be executed in Phase 3)

- **Devices** (OPEN_QUESTIONS Q4): (1) the user's own phone; (2) a mid-range 6 GB RAM device (e.g. a recent Snapdragon 6-series or Dimensity 7000-series); (3) a low-end 4 GB device to confirm graceful refusal. The emulator is used for functionality only, never for performance figures.
- **Workload:** 1,000 synthetic titles (multilingual including Arabic, French and English), plus a 100k-item scaling run for embeddings.
- **Metrics:** model load time (cold and warm), per-item latency p50/p95, throughput (items/min), peak RSS (`Debug.getNativeHeapAllocatedSize` + `dumpsys meminfo`), battery drop %/1,000 items (on battery, screen on, fixed brightness), thermal status transitions, APK size delta, crash/OOM rate, and classification agreement with a hand-labelled set (≥ 300 items).
- **Acceptance (proposed):** embedding p95 < 150 ms/item on the mid-range device; LLM < 5 s/item p95 or the feature is restricted to devices that pass; no thermal status ≥ `SEVERE` during a 10-minute run.

## 7. Model import, integrity, storage

- Import only through the SAF picker, copied into the app-private `files/models/`, and never read in place from shared storage.
- Compute SHA-256 while copying. If the user pastes an expected checksum (e.g. from the model card), it is compared. A small built-in allowlist of known-good hashes for reference models can show a "recognized model" badge (data, not network).
- Validate the format by header and extension and attempt a sandboxed load with a timeout. Native crashes in the runtime can kill the process, so the compatibility test runs and records state before loading, and a crash on next launch marks the model incompatible.
- Storage: show the model size and free space. Deleting the model frees space immediately. Only one model per kind is enabled at a time.
- Licensing: the user acquires the model themselves (e.g. from Hugging Face on a computer), so the app does not redistribute weights. The app displays the declared license and requires acknowledgement. Bundling any model in the APK is **not** planned; that would require redistribution rights and would inflate the APK.

## 8. Offline guarantees

- The runtimes run locally once the file is present. Network behaviour is irrelevant at the OS level because the process lacks the `INTERNET` permission, so socket creation fails. Community reports consistently show `EACCES` when it is missing. This is verified by the airplane-mode and no-permission tests in TESTING_STRATEGY §7.
- No in-app download, update check, or telemetry. Any runtime that requires a network service (e.g. license checks) is disqualified.

## 9. Graceful degradation and replacement

- Capability probe: RAM (`ActivityManager.MemoryInfo`), ABI, API level, and GPU/NPU availability decide which tiers are offered. Unsupported tiers are hidden with an explanation.
- `LocalInferenceEngine` isolates runtime choice, so swapping LiteRT-LM for llama.cpp or ONNX affects only the native plugin and one Dart adapter.

## 10. Verified choices (Phase 3, 2026-12-07)

| Item | Verified value | Source |
|---|---|---|
| Runtime | LiteRT-LM Android `com.google.ai.edge.litertlm:litertlm-android:0.20.1` (latest on Google Maven) | `maven-metadata.xml` on dl.google.com |
| Runtime license | Apache-2.0 | github.com/google-ai-edge/LiteRT-LM LICENSE |
| Runtime minSdk / ABIs | minSdk 24; native code for arm64-v8a and x86_64 only (no armeabi-v7a) | AAR manifest and `jni/` folder |
| Runtime permissions / networking | AAR manifest declares no permissions; no `java.net` URL/Socket/HttpURLConnection use in its classes; only JSON-schema and compiler URLs in the native library strings | Inspection of the 0.20.1 AAR |
| Runtime dependencies | LiteRT 2.4.1, LiteRT GPU 2.4.1, Gson 2.14.0, kotlin-reflect, kotlinx-coroutines-android | AAR POM |
| Embedding API | `EmbeddingEngine(EmbeddingEngineConfig(modelPath, backend, cacheDir))`, `initialize()`, `computeEmbeddingBatch(List<List<InputData>>, EmbeddingOptions(normalize, outputSize))` → `float[]` | `javap` on the AAR classes |
| Model | `litert-community/embeddinggemma-2-text-270m-litert-lm`, file `embeddinggemma-2-text-270m.litertlm`, 164,626,432 bytes, SHA-256 `2d079ee2f6f066b1f368e8d7c819f55214eaef1d0513b312321901f30ab286fb` | Hugging Face API |
| Model license / gating | Apache-2.0; not gated (no sign-up or terms acceptance). The older v1 `embeddinggemma-300m` is gated under the Gemma terms and is not used | Model cards |
| Model properties | 270M parameters (int4 QAT), text only, 100+ languages, Matryoshka outputs 128/256/512/768 | Model card |

**Resolves OPEN_QUESTIONS Q6.** The app uses the CPU backend (works everywhere). GPU and NPU need extra manifest entries and per-device testing, so they are deferred. Vectors are 256 dimensions (Matryoshka), normalised by the runtime and validated by the app. Input format: `task: classification | text: <title> — <channel>`.

**Alternatives considered:** multilingual MiniLM / multilingual-e5-small ONNX files (~118 MB int8) would need ONNX Runtime plus a separate SentencePiece tokenizer in the app. EmbeddingGemma 2 on LiteRT-LM is a single file with the tokenizer inside and an official stable Kotlin API.

**APK size impact:** the universal release APK is 112.8 MB; split per ABI, arm64-v8a is 41.9 MB, armeabi-v7a 25.6 MB, x86_64 47.4 MB. NFR-6 (< 40 MB per ABI) is slightly exceeded on arm64; distribute split APKs or an AAB.

## 11. Verified choices (Phase 4, 2026-12-07)

| Item | Verified value | Source |
|---|---|---|
| LLM API | `Engine(EngineConfig(modelPath, backend, maxNumTokens, cacheDir))`, `createConversation(ConversationConfig(systemInstruction, samplerConfig, maxOutputToken, thinkingConfig, enableResponseFormat))`, `sendMessage(text, responseFormat = ResponseFormat.json(schema))` | `javap` on the 0.20.1 AAR and `Config.kt`/`Conversation.kt` at tag v0.20.1 |
| Constrained output | `ResponseFormat.json(schema)` and `ResponseFormat.regex(pattern)`; requires `enableResponseFormat = true` on the conversation. **Resolves the open point in AI_AND_TOPIC_CLASSIFICATION §5**; the validator stays mandatory | Same |
| Model type detection | `ModelInfo.from(path)` returns `ModelInfo.Llm` or `ModelInfo.Embedding` from the file's metadata | `ModelInfo.kt` at v0.20.1 |
| Reference LLM | `litert-community/gemma-4-E2B-it-litert-lm`, file `gemma-4-E2B-it.litertlm` (CPU), 2,588,147,712 bytes, SHA-256 `181938105e0eefd105961417e8da75903eacda102c4fce9ce90f50b97139a63c`, Apache-2.0, not gated | Hugging Face API, revision `2e12bfd8` |

**Not chosen as reference:** Qwen3.5-0.8B (`Qwen3.5-0.8B_mixed48_h1024.litertlm`, 486,539,264 bytes, Apache-2.0) is smaller, but its model card reports that a new conversation on a reused engine inherits the recurrent state of the previous one in released LiteRT-LM versions; the app reuses one engine across batches. Gemma 3 1B/270M packages are gated under the Gemma terms. Any other `.litertlm` LLM can still be imported (unrecognised, with licence acknowledgement) and must pass the same test.

Measured results are in BENCHMARKS.md.
