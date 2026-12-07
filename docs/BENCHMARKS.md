# Benchmarks

Synthetic data only (`tool/fixtures/generate.dart`, `test/support/synthetic_takeout.dart`). Host numbers come from `flutter test --tags perf --run-skipped` (on-disk SQLite). Device numbers come from a release build driven through the real UI.

## Import (2026-12-07, Phase 1)

| Where | Records | File | Preview (scan) | Total import | First history page + stats | DB size |
|---|---|---|---|---|---|---|
| Host PC (Ryzen laptop, Linux) | 100,000 | 31.3 MB | 1.8 s | 6.7 s | 0.17 s | 33 MB |
| Host PC | 500,000 | 156.3 MB | 7.5 s | 40.7 s | 0.76 s | 167 MB |
| Pixel 6a (Android 17), release APK | 100,000 | 31.3 MB | ~6 s (incl. copy into app cache) | ~15 s after confirming | not measured separately; screens open without visible delay | — |

Targets (PRODUCT_REQUIREMENTS): NFR-3, import of 100k records in < 60 s on a mid-range device: **met** on the Pixel 6a (~21 s end to end). NFR-4, dashboard in < 1 s for 100k events: host 0.17 s, to be measured on device in Phase 2 when the real dashboard exists.

The release APK (all three ABIs) is 57.4 MB. NFR-6 targets < 40 MB per ABI; use `flutter build apk --split-per-abi` to measure per-ABI size.

## Analytics (2026-12-07, Phase 2)

Host PC, `test/perf/analytics_perf_test.dart`. The first computation includes the one-time local-time conversion; later ones reuse it.

| Events | First view (incl. local-time conversion) | All time | One month |
|---|---|---|---|
| 100,000 | 396 ms | 90 ms | 50 ms |
| 500,000 | 1,392 ms | 294 ms | 31 ms |

In the app, the conversion runs once per data change in a background isolate, and each period's metrics are computed in a background isolate. On the Pixel 6a with ~101,000 synthetic events, the dashboard, Interests and Wrapped opened without visible delay. A precise on-device timing for NFR-4 is still to be measured with a real export.

The release APK grew to 60.2 MB (all ABIs) with Phase 2.

## APK size (Phase 3)

Universal release APK: 112.8 MB. Per ABI (`--split-per-abi`): arm64-v8a 41.9 MB, armeabi-v7a 25.6 MB, x86_64 47.4 MB. Most of the growth is LiteRT-LM and LiteRT native libraries (arm64-v8a and x86_64 only).

## On-device embeddings (Phase 3), Pixel 6a, 2026-12-07

Model: EmbeddingGemma 2 Text 270M (`.litertlm`, 157 MB, SHA-256 verified), CPU backend, 256-dim output, batches of 16. Library: the user's own import (5,392 distinct YouTube videos). Only counts were recorded; no titles were logged.

| Measure | Result |
|---|---|
| Model load (compatibility test) | 1.3 s |
| Embedding job, 5,392 titles | ≈ 1,010 s (≈ 5.3 titles/s) |
| Neighbour-vote classification (isolate) | a few seconds after embedding |
| Videos given a topic by the embedding tier | 1,388 |
| App memory (TOTAL PSS) during the job | 516–537 MB, flat; 207 MB afterwards (model unloaded) |
| Thermal status | 0 → 1 (light); never reached the pause threshold (3) |
| Battery temperature | 30.5 °C → 36.0 °C |
| Battery | 43 % → 41 % (USB connected, not charging enough to count) |
| Second run | 0 titles re-embedded (cache hit), ≈ 10 s |

Not yet measured: a 100k-video library (expected ≈ 5 h at this rate, so the job's pause/resume matters), and GPU backend.

Bugs found by this run, both fixed: (1) release builds crashed at startup because LiteRT's transitive Play model-delivery chain (with WorkManager) was stripped by R8; the chain is now excluded (DEPENDENCIES.md). (2) R8 renamed LiteRT-LM classes looked up over JNI; keep rules added in `android/app/proguard-rules.pro`. The crash guard correctly disabled the model after crash (2).
