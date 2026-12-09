# yt-warper — Documentation

**Project:** Personal, fully local YouTube Wrapped for Android.
**Status:** Documentation approved by the user on 2026-12-07 ("could we start building the project"). **Phases 0–2 implemented (MVP feature-complete); Phase 3 (on-device embeddings) implemented, on-device run pending.** Pending: real-export smoke test (Q1) and the airplane-mode acceptance run (TESTING_STRATEGY §7). Later phases still require their own go-ahead.
**Documentation date:** 2026-12-07 (all "checked" dates below refer to this date unless stated otherwise).

## 1. Summary

yt-warper imports the user's own Google Takeout YouTube watch history, stores it in an on-device database, computes honest viewing statistics, optionally classifies videos into tags and topics using on-device methods (rules, local embeddings, and optionally a small local LLM), and presents the results as a Material 3 dashboard and a story-style "Wrapped" recap.

Hard constraints (see [DECISIONS.md](DECISIONS.md) ADR-001, ADR-002):

- Everything runs on the device. No backend, no remote AI, no telemetry, no cloud sync, no in-app downloads.
- The release APK does **not** declare `android.permission.INTERNET`. This is the primary offline guarantee and is tested.
- The app is fully useful with no AI model installed.
- The app never reports "time watched". Takeout does not provide it.

## 2. Reading order

| # | Document | Purpose |
|---|----------|---------|
| 1 | [PRODUCT_REQUIREMENTS.md](PRODUCT_REQUIREMENTS.md) | Vision, scope, requirements, acceptance criteria |
| 2 | [USER_FLOWS.md](USER_FLOWS.md) | Step-by-step flows with diagrams |
| 3 | [TAKEOUT_IMPORT_SPEC.md](TAKEOUT_IMPORT_SPEC.md) | Source format evidence, parsing, deduplication |
| 4 | [DATA_MODEL.md](DATA_MODEL.md) | Schema, keys, identity, corrections |
| 5 | [ANALYTICS_SPEC.md](ANALYTICS_SPEC.md) | Every metric, formula, and caveat |
| 6 | [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md) | Layers, data flow, dependencies |
| 7 | [AI_AND_TOPIC_CLASSIFICATION.md](AI_AND_TOPIC_CLASSIFICATION.md) | Taxonomy, pipeline, output contract |
| 8 | [LOCAL_AI_EVALUATION.md](LOCAL_AI_EVALUATION.md) | On-device runtime/model comparison and recommendation |
| 9 | [PRIVACY_AND_SECURITY.md](PRIVACY_AND_SECURITY.md) | Threat model, no-network design, backup |
| 10 | [UI_UX_SPEC.md](UI_UX_SPEC.md) | Material 3 design, screens, Wrapped stories |
| 11 | [TESTING_STRATEGY.md](TESTING_STRATEGY.md) | Test levels, fixtures, airplane-mode acceptance |
| 12 | [ROADMAP.md](ROADMAP.md) | Phases, dependencies, definition of done |
| 13 | [DECISIONS.md](DECISIONS.md) | Architecture Decision Records |
| 14 | [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) | Questions that need user input, with defaults |
| — | [GLOSSARY.md](GLOSSARY.md) | Terms used consistently across documents |
| — | [DEVELOPMENT_SETUP.md](DEVELOPMENT_SETUP.md) | Toolchain and repository structure |
| — | [DEPENDENCIES.md](DEPENDENCIES.md) | Reviewed dependencies: versions, licenses, permissions, networking |
| — | [BENCHMARKS.md](BENCHMARKS.md) | Measured import and query performance |
| — | [CLAUDE_MD_PROPOSAL.md](CLAUDE_MD_PROPOSAL.md) | Proposed root `CLAUDE.md` |
| — | [CLAUDE_SKILLS_PROPOSAL.md](CLAUDE_SKILLS_PROPOSAL.md) | Proposed project-local Claude Code skills and Flutter tooling |

## 3. Repository state at the start of documentation

- `/home/abderrahim/Documents/yt-warper` was **empty** (no files, no prior docs, no code).
- The directory was initially not its own git repository (git resolved it to a repository rooted at the user's home directory). **Resolved 2026-12-07:** the project now has its own repository, with remote `https://github.com/abderrahimlouay/yt-warpper` (renamed from `yt-warper` on 2026-12-09) on branch `main`, containing the README and these docs.
- No `CLAUDE.md` and no `.claude/skills/` existed in the project.
- Flutter/Android SDKs were not found on this machine (`flutter`, `dart` not on PATH; no `~/Android`). OpenJDK 21 is installed.

## 4. Major decisions (summary)

| ADR | Decision | Status |
|-----|----------|--------|
| 001 | Strictly local: no network, no backend, no remote AI | Accepted (user requirement) |
| 002 | Release build omits `INTERNET` permission; enforced by a build check | Accepted |
| 003 | Flutter + Material 3, Android only | Accepted |
| 004 | Drift (SQLite) for persistence | Accepted |
| 005 | Riverpod for state management | Accepted |
| 006 | Takeout JSON as MVP source; HTML parsing deferred | Accepted |
| 007 | Watch event ≠ video; idempotent import via deterministic event key | Accepted |
| 008 | Tiered AI: rules (always) → local embeddings (optional) → local LLM (optional, later) | Accepted |
| 009 | LiteRT-LM via a thin first-party Kotlin bridge as primary inference runtime | Accepted |
| 010 | Models are user-imported files only; never downloaded by the app | Accepted (user requirement) |
| 011 | No thumbnails or remote metadata enrichment | Accepted |
| 012 | No database encryption in MVP; rely on Android FBE + sandbox; revisit | Accepted |
| 013 | Navigation: four destinations (Overview, History, Interests, Wrapped) | Accepted |
| 014 | Ads excluded and YouTube Music separated from default metrics | Accepted |
| 015 | Zip entries extracted to private cache under fixed names | Accepted |
| 016 | Custom-painted charts, no chart library | Accepted |
| 017 | Screen-reader detection via touch exploration | Accepted |

## 5. Open questions (summary)

See [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md). Only one is blocking for the parser: **a real Takeout `watch-history.json` structure must be confirmed** (the user can inspect their own file locally; only structural observations — never content — are recorded). All other questions have safe defaults.

## 6. Evidence conventions

- **Verified** — confirmed from an official or primary source linked in the document, with the date checked.
- **Community-observed** — reported consistently by third-party projects; not officially documented. Must be confirmed with a real fixture before relying on it.
- **Unresolved** — could not be verified; must not be relied upon until resolved.
- **Recommendation** — the author's judgement, open to review.
