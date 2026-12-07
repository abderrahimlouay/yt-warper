# Technical Architecture

## 1. Overview

A single Flutter Android app with a layered, feature-first structure. There is no server. A thin first-party Android (Kotlin) plugin hosts on-device inference runtimes; everything else is Dart.

```mermaid
flowchart TB
  subgraph UI[Presentation - Flutter widgets, Material 3]
    OV[Overview] --- HI[History] --- IN[Interests] --- WR[Wrapped] --- SE[Settings]
  end
  subgraph ST[State - Riverpod providers/notifiers]
  end
  subgraph DOM[Domain - pure Dart]
    AN[Analytics engine]
    CL[Classification pipeline]
    IMP[Import use cases]
    TAX[Taxonomy service]
  end
  subgraph DATA[Data]
    REPO[Repositories]
    DB[(Drift / SQLite)]
    PARSE[Takeout parser - isolate]
    FS[App-private files: models/]
  end
  subgraph NATIVE[Android native plugin - Kotlin]
    LIE[LocalInferenceEngine host]
    LRT[LiteRT-LM runtime]
  end
  UI --> ST --> DOM --> DATA
  CL -->|LocalInferenceEngine port| LIE --> LRT
  LRT --> FS
  PARSE --> DB
```

## 2. Layers and responsibilities

| Layer | Responsibility | Must not |
|---|---|---|
| Presentation | Widgets, navigation (built-in `Navigator` + `NavigationBar`; `go_router` only if deep links are needed), theming, charts | Run SQL, parse files, call native code directly |
| State | Riverpod notifiers exposing immutable view state; cancellation of jobs | Contain business rules |
| Domain | Analytics formulas, classification orchestration, taxonomy, validation of AI output, dedup key derivation | Import Flutter or platform packages (pure Dart → fast unit tests) |
| Data | Drift DAOs, repositories, the streaming parser, file I/O, model file management | Expose Drift types to UI |
| Native | Load model files, run inference, report capabilities and memory | Make any network call; hold business logic |

Proposed package layout (documentation only, not created):
```
lib/
  app/            (theme, router, bootstrap)
  core/           (result types, logging policy, clock, hashing)
  features/
    import/       (data/ domain/ presentation/)
    history/
    analytics/    (overview + interests)
    wrapped/
    classification/
    models/       (local model management)
    settings/
  infrastructure/ (drift database, native bridge)
android/          (Kotlin plugin: inference host)
test/ integration_test/ tool/fixtures/
```

## 3. Data flow

1. **Import:** SAF URI → `ContentResolver` input stream (via a file-reading plugin or a small platform channel) → isolate streaming parser → normalized records → batched Drift transactions → `data_revision++`.
2. **Recompute:** aggregate providers observe `data_revision` and filter state; heavy aggregations run in SQL (GROUP BY on indexed columns) with results cached in memory and keyed by (filter, tz, analytics_version, data_revision).
3. **Classify:** job runner selects videos whose `(content_hash, tier versions)` has no current classification → rules tier in Dart → optional embedding/LLM tier via `LocalInferenceEngine` → validator → `classifications` insert → effective views update → providers refresh.
4. **Wrapped:** a `WrappedBuilder` domain service composes card models from analytics queries; widgets only render them.

## 4. State management

Riverpod 3.x (`flutter_riverpod 3.5.0`, MIT — verified on pub.dev 2026-12-07) — ADR-005.
- `AsyncNotifier`s for screens; `StreamProvider`s from Drift `watch()` queries for live updates.
- A global `FilterState` (period, products, ads, timezone) drives analytics providers.
- Long jobs (import, classification) are modelled as a `JobController` with explicit states (`idle → preview → running(progress) → completed|failed|cancelled`), persisted in the `jobs` table for resumption.

## 5. Dependencies (proposal; verify each before adding)

| Need | Candidate | Status (2026-12-07) |
|---|---|---|
| SDK | Flutter 3.50 / Dart 3.14 | Flutter version from docs.flutter.dev "What's new" (summary-level confidence); **verify locally** with `flutter --version` |
| Persistence | `drift` 2.35.4 (MIT), depends on `sqlite3 ^3.4.0` | Verified on pub.dev. Native SQLite bundling mechanism (`sqlite3_flutter_libs` vs build hooks in sqlite3 v3) **unresolved** — check the drift setup docs at implementation time |
| State | `flutter_riverpod` 3.5.0 (MIT) | Verified |
| Charts | `fl_chart` 1.2.0 | Version seen on pub.dev changelog; **license unverified** |
| Routing | `go_router` | **Unverified** (pub.dev fetch failed) |
| Dynamic color | `dynamic_color` | **Unverified**; Flutter's `ColorScheme.fromSeed` is a fallback |
| Zip reading | `archive` or platform `java.util.zip` via channel | **Unverified**; the native `ZipInputStream` avoids a dependency |
| File picking | Small custom SAF channel (`ACTION_OPEN_DOCUMENT` / `ACTION_CREATE_DOCUMENT`) | Preferred over `file_picker` to avoid extra permissions and to stream `content://` URIs; `file_picker` unverified |
| Inference | LiteRT-LM Kotlin (`com.google.ai.edge.litertlm:litertlm-android`) | Official Kotlin API listed as Stable; pin a version at implementation (ADR-009) |

Dependency rule: each dependency gets an entry in `docs/DEPENDENCIES.md` (created during Phase 0) with version, license, maintenance status, the permissions its manifest adds, and whether it contains networking code.

## 6. Offline behaviour

- The release manifest has no `INTERNET` permission (ADR-002). Flutter's project template declares `INTERNET` only in the `debug` and `profile` manifests, for hot reload and DevTools (**verified** in the generated project, Flutter 3.50.2). The merged-manifest check makes the guarantee independent of this. Any plugin that adds it to the merged release manifest is removed with `tools:node="remove"`, and a Gradle check fails the build if the merged release manifest contains it.
- No code path depends on connectivity. No connectivity checks exist.
- External intents (open YouTube link, open Takeout page, share image) hand data to other apps only on explicit user action. These are documented in PRIVACY_AND_SECURITY §6.

## 7. Local inference abstraction

Dart domain port (illustrative, non-executable):
```
abstract interface class LocalInferenceEngine {
  EngineCapabilities get capabilities;          // embed? generate? maxTokens, backend
  Future<ModelLoadResult> load(LocalModelRef ref, LoadOptions o);
  Future<List<Float32List>> embed(List<String> texts, {required String task});
  Future<GenerationResult> generate(String prompt, GenerationLimits limits); // maxOutputTokens, timeout
  Future<void> unload();
}
```
Implementations:
- `NoModelEngine`: capabilities = none. It is the default, and the rules tier still runs.
- `LiteRtLmEngine`: Pigeon-generated channel to the Kotlin host, which uses the LiteRT-LM `Engine` for generation and the embedding API.
- `FakeEngine` (tests): deterministic outputs, including malformed outputs.
- Possible future: `LlamaCppEngine` (GGUF), behind the same port.

Model lifecycle: import → hash → compatibility test → enabled → loaded lazily when a job starts → unloaded after the job or on `onTrimMemory`. Only one model is loaded at a time.

Resource-aware scheduling: jobs run while the app is in the foreground (MVP) in batches, with pause and cancel. They pause on low battery (< 20%, not charging), on a thermal status of `SEVERE` or above (`PowerManager.getCurrentThermalStatus`, API 29+), or on memory pressure. Background execution through WorkManager is deferred.

## 8. Import pipeline

Stages: `open → sniff (json/zip/html) → preview (stream, count, keys into temp table) → confirm → import batches → finalize (counters, data_revision) → enqueue rules classification`. Each stage is a pure function over a stream, so it is testable in isolation. Details are in TAKEOUT_IMPORT_SPEC.

## 9. Error handling

- Typed `Result<T, AppFailure>` at the domain boundary. Failure categories: `invalidInput`, `unsupportedFormat`, `storage`, `cancelled`, `modelIncompatible`, `modelOutputInvalid`, `outOfMemory`, `internal`.
- UI maps categories to plain-language messages. Raw exception text is never shown if it may contain content.
- Logging policy: release builds log only categories, counts, and durations. A lint/test greps for logging calls that interpolate titles/URLs.
- Crashes are not reported anywhere. A local, user-viewable diagnostics screen shows the last errors by category (no content).
