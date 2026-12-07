# Roadmap

Phases are ordered by dependency. Each phase ends with its Definition of Done (DoD). The MVP consists of **Phases 0–2**.

```mermaid
flowchart LR
  P0[Phase 0: Foundations] --> P1[Phase 1: Import + Data]
  P1 --> P2[Phase 2: Analytics, Rules tagging, Wrapped = MVP]
  P2 --> P3[Phase 3: Local embeddings]
  P3 --> P4[Phase 4: Local LLM]
  P2 --> P5[Later: HTML import, encryption, background jobs, widgets]
```

## Phase −1 — Documentation (current)
DoD: the user approves these documents, and Q1 (real Takeout structure) is answered or the parser is explicitly scoped to the community-observed shape.

## Phase 0 — Foundations
- Flutter/Android toolchain setup (DEVELOPMENT_SETUP). The project repository already exists.
- Flutter app skeleton, theme, navigation shell, strict lints, CI.
- No-INTERNET guarantee: manifest removal, the merged-manifest Gradle check, `qa` build type, and the socket test.
- Backup rules (`allowBackup=false`, `dataExtractionRules`, `fullBackupContent`).
- `docs/DEPENDENCIES.md` with verified versions and licenses.
- Root `CLAUDE.md` and project skills (if approved).

DoD: an empty app builds as a release APK; CI shows the manifest check and socket test passing; no network permissions.

**Status (2026-12-07):**
- [x] Flutter 3.50.2 project (Android only), Material 3 theme, four-destination shell, Settings with a live privacy status
- [x] Strict analysis options; 9 unit/widget tests passing
- [x] Release manifest removes network permissions; Gradle merged-manifest check, verified to fail when the removal is bypassed and to pass when it strips an injected permission
- [x] `tool/checks/check_apk_permissions.sh`: release APK has no network permissions, `allowBackup=false`, data extraction rules present
- [x] Backup rules; `docs/DEPENDENCIES.md`; GitHub Actions CI workflow
- [x] CI run green on GitHub (run 47803579052, 2026-12-07)
- [x] On-device checks (Pixel 6a, Android 17 / API 37, 2026-12-07), release APK:
  - `dumpsys package`: no requested permissions; no `ALLOW_BACKUP` flag
  - the app process's supplementary groups do **not** include 3003 (`inet`), the group Android requires for socket creation, so the kernel refuses any network socket. This replaces the planned socket test.
  - Settings → Privacy shows "No internet permission" and "Backup disabled"; all four tabs render in dark theme
- [ ] `qa` build type: deferred (see ADR-002 note)

## Phase 1 — Import and data
- Drift schema v1, DAOs, effective-classification views, migration test scaffolding.
- SAF open/create document channel; JSON and zip sniffing; streaming parser; preview; import with batches, cancel and resume.
- Dedup keys; import provenance; delete import; reset; export.
- History screen (list, search, filters, video detail).
- Synthetic fixture generator plus performance runs at 100k and 500k.

DoD: all TAKEOUT_IMPORT_SPEC tests and TESTING_STRATEGY §2–3, §5 and §9 pass; 100k import is measured against NFR-3; a real-export smoke test (user-run, locally) succeeds.

**Status (2026-12-07):**
- [x] Drift schema v1, batched idempotent import, delete import, delete all data, CSV export
- [x] Android picker with JSON and zip support (safe extraction to private cache), streaming parser in a background isolate, preview, cancel and resume
- [x] History (search, product and ad filters, day groups, paging), video detail with "Open in YouTube" via intent, Overview library counts, Settings → Your data
- [x] 54 tests (parser, URL and ID extraction, keys, idempotency, overlap and order independence, delete import, live-stream refresh, controller flow, CSV escaping) plus host benchmarks
- [x] On-device: 100k synthetic records imported in ~21 s on the Pixel 6a (NFR-3: < 60 s); idempotent re-import confirmed; still no `inet` group
- [ ] Real-export smoke test (needs your Takeout; Q1)
- [ ] Migration test scaffolding: arrives with the first migration (v2, Phase 2); `drift_dev schema dump` of v1 to be committed then
- [ ] Effective-classification views: moved to Phase 2 with the classification tables

## Phase 2 — Analytics, rules tagging, Wrapped (MVP)
- Analytics engine with all ANALYTICS_SPEC metrics; Overview; Interests.
- Seed taxonomy v1, rules lexicon, channel propagation, correction UI, tag and topic management.
- Wrapped builder and story viewer; About sheets; share image.
- Settings: theme, timezone, filters, privacy screen.
- Accessibility pass and golden tests.

DoD: TESTING_STRATEGY §4 and §6 (rules plus validator), §7 (full airplane-mode checklist) and §8 pass; no "watch time" wording anywhere (a string scan test); every metric has an About text.

**Status (2026-12-07):**
- [x] Schema v2 via the first migration (topics, tags, aliases, classifications, corrections, settings, effective-classification views). Migration and data-integrity tests pass; also verified on the Pixel 6a by upgrading a real v1 database
- [x] Seed taxonomy v1 (20 categories, 44 topics, English, French and Arabic keywords), rules classifier with category-level evidence, channel propagation, caching by input hash, provenance
- [x] Corrections: topic per video, "no topic", channel rules, add/remove/restore tags, rename and merge tags (aliases), user topics
- [x] Analytics engine: all ANALYTICS_SPEC metrics and dynamics, DST-tested; Overview dashboard; Interests (topics, channels, tags, topic detail); About sheets
- [x] Wrapped: builder, story viewer (auto-advance, tap, hold, swipe), list mode for screen readers, share with preview through a FileProvider limited to `cache/share/`
- [x] Settings: theme, include YouTube Music, personal topics in Wrapped, detect topics again, manage tags
- [x] 104 tests; "watch time" string scan; benchmarks in BENCHMARKS.md
- [ ] Full airplane-mode checklist run (TESTING_STRATEGY §7): needs your participation with the phone offline
- [ ] Golden tests: deferred (screenshots are verified on device instead)
- [ ] Analysis-timezone setting: deferred; the device timezone is used (ANALYTICS_SPEC §8)
- [ ] Android dynamic color: deferred (UI_UX_SPEC §10)

**MVP milestone = end of Phase 2.**

## Phase 3 — Local embeddings (Release 2)

**Status (2026-12-07):** implemented: LiteRT-LM 0.20.1 bridge, model import with SHA-256, compatibility test with crash guard, schema v3 (models, embeddings) with migration tests, resumable resource-aware embedding job, neighbour-vote topics, similar videos, Settings → On-device AI, reset removes model files. 118 tests pass. Verified on the Pixel 6a with the real model on 5,392 videos (BENCHMARKS.md): loads in 1.3 s, ≈ 5.3 titles/s, 1,388 videos gained a topic, no thermal pause. Pending: a 100k-video run, cluster-based topic suggestions.

- Kotlin LiteRT-LM bridge (Pigeon), `LocalInferenceEngine`, capability probe.
- Model import (SAF copy, SHA-256, license acknowledgement, compatibility test).
- Embedding jobs (resumable, resource-aware), kNN classification, cluster-based topic suggestions, similar-video search.
- Device benchmarks (LOCAL_AI_EVALUATION §6).

DoD: benchmarks recorded on ≥ 2 physical devices; acceptance thresholds met, or the feature is gated by capability; airplane-mode checklist rerun with a model.

## Phase 4 — Local LLM (Release 3)

**Status (2026-12-07):** implemented (ADR-018): LLM load and constrained generation in the Kotlin bridge, model kind read from file metadata, prompt v1 with the closed slug list, validator with a malformed-output test suite, LLM step after embeddings for videos still without a topic, Wrapped summaries (facts only, numbers checked, labelled "AI-generated"), compatibility test with a 90 s gate, schema v4 with migration tests. Verified on the Pixel 6a with Gemma 4 E2B (BENCHMARKS.md): loads in 11.4 s, test batch 8/8 in 28.6 s, ≈ 3.2 s per title, Wrapped summary in ≈ 10 s, no thermal pause. Pending: a full run over all untopiced titles; tags and cluster naming.

- Generation path in the bridge; prompt v1; constrained candidate list; validator integration; neutral summaries for Wrapped.
- Device gating by RAM and benchmark.

DoD: malformed-output test suite passes against the real model; p95 latency is within the gate on the allowed devices; summaries are labelled "AI-generated".

## Risks and mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| Takeout format differs from community-observed shape or changes | Parser breaks | Content-based sniffing; tolerant parser; Q1 verification; versioned parser; diagnostics without content |
| Dedup key instability across exports | Duplicates | Near-duplicate detection in preview; rekey migration |
| Large exports cause OOM | Import fails | Streaming parser; tested at 500k |
| A dependency adds `INTERNET` | Privacy breach | Merged-manifest CI check |
| On-device models are too slow or large for mid-range phones | AI unusable | Rules tier is complete; embeddings before the LLM; capability gating |
| Model licenses forbid intended use | Legal | User-sideloaded models; license shown and acknowledged; prefer Apache-2.0 models |
| Low classification quality from titles alone | Misleading topics | Coverage display, insufficient-evidence flag, channel propagation, corrections |
| LiteRT-LM API churn | Rework | Thin bridge behind `LocalInferenceEngine`; llama.cpp fallback |

## Deferred (explicitly)
HTML Takeout parsing; search-history import; SQLCipher; app lock; WorkManager background processing; home-screen widgets; extra UI languages; iOS, desktop and web; any network feature.
