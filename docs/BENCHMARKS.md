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
