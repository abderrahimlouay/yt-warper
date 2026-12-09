# Architecture Decision Records

Status values: **Accepted**, **Proposed**, **Open**. All ADRs that were Proposed were accepted when the user approved the documentation on 2026-12-07. Notes about implementation follow each ADR where relevant.

---
### ADR-001 — Strictly local, offline application
- **Context:** The user requires everything to run on the device. Viewing history is highly sensitive.
- **Options:** (a) local only; (b) local plus optional remote AI; (c) a backend.
- **Decision:** (a). There is no backend, remote AI, telemetry, cloud sync, or in-app download.
- **Consequences:** AI quality is bounded by on-device models. There is no automatic history retrieval, and no metadata enrichment.
- **Status:** Accepted.

### ADR-002 — Release build has no INTERNET permission
- **Context:** Policies alone cannot guarantee that dependencies never use the network.
- **Options:** (a) trust code review; (b) a runtime firewall in the app (impossible without VPN-service hacks); (c) omit the permission so the OS blocks sockets.
- **Decision:** (c), plus `tools:node="remove"`, a merged-manifest CI check, and a socket test.
- **Consequences:** Features that need the network are impossible by construction. Debug builds keep `INTERNET` for Flutter tooling. Release-build verification uses the Gradle merged-manifest check, `tool/checks/check_apk_permissions.sh` on the built APK, and the in-app privacy status (Settings → Privacy). The `qa` build type is deferred, because Flutter derives its build mode from the build type. An on-device socket test is pending until a device or emulator is available.
- **Implementation (Phase 0):** `android/app/src/release/AndroidManifest.xml` (`tools:node="remove"`), the check in `android/app/build.gradle.kts`, and CI.
- **Status:** Accepted.

### ADR-003 — Flutter + Material 3, Android only
- **Context:** The brief proposes Flutter. The owner targets Android.
- **Options:** Flutter; native Kotlin/Compose.
- **Decision:** Flutter (3.50.2, Dart 3.14.2, verified locally). Material widgets come from the official `material_ui` package, which Flutter 3.50 decoupled from the framework. Native Kotlin is limited to a small inference/SAF plugin.
- **Consequences:** Charts and story UI are productive in Flutter. On-device AI needs a native bridge either way. Compose would have given first-class LiteRT-LM access, but the brief chose Flutter and the bridge surface is small.
- **Status:** Accepted.

### ADR-004 — Drift over SQLite
- **Options:** Drift; raw `sqflite`; Isar or Hive; ObjectBox.
- **Decision:** Drift 2.35.x (MIT), for type-safe SQL, views, stream queries, and first-class migration testing tools. Aggregation-heavy analytics suit SQL.
- **Consequences:** Code generation (`build_runner`). The native SQLite bundling details must be verified at setup.
- **Status:** Accepted.

### ADR-005 — Riverpod for state
- **Options:** Riverpod 3; Bloc; Provider; signals.
- **Decision:** Riverpod 3.5 (MIT), for its async providers, good testability via overrides, and fit with Drift streams.
- **Consequences:** The team must follow one style (notifier classes; codegen optional — decide in Phase 0).
- **Status:** Accepted.

### ADR-006 — Takeout JSON (and zip) as the MVP source; HTML deferred
- **Context:** Takeout supports HTML or JSON for activity data. JSON is structured. HTML parsing is brittle and localized.
- **Decision:** Accept `watch-history.json` and Takeout `.zip` archives. `.tgz` is not supported in the MVP: it is an optional Takeout format, while zip is the default and is readable with platform APIs. HTML is detected and the user is guided to re-export as JSON.
- **Consequences:** Users who already exported HTML must re-export.
- **Status:** Accepted.

### ADR-007 — Event/video separation and deterministic event keys
- **Decision:** Separate `watch_events` and `videos`. `event_key = sha256(product|time_ms|video_key|normalized_title)` with `ON CONFLICT DO NOTHING`. Fallback video identity for missing IDs is described in TAKEOUT_IMPORT_SPEC §7.
- **Consequences:** Imports are idempotent and order-independent. There is an edge case of merged same-millisecond duplicates.
- **Implementation note (Phase 1):** the key omits the title when a video ID exists (`v1|product|ms|yt:id`), because titles can change between exports. Details in TAKEOUT_IMPORT_SPEC §12.
- **Status:** Accepted.

### ADR-008 — Tiered classification
- **Decision:** Tier 0 rules (always) → Tier 1 local embeddings (optional) → Tier 2 local LLM (optional, ambiguous items only). User corrections take precedence over all tiers.
- **Consequences:** The app is useful without AI. Quality improves incrementally.
- **Status:** Accepted.

### ADR-009 — LiteRT-LM through a first-party Kotlin bridge
- **Options:** LiteRT-LM via own bridge; `flutter_gemma` (community); llama.cpp; ONNX Runtime; MediaPipe LLM Inference.
- **Decision:** LiteRT-LM via own bridge (official, stable Kotlin API; embeddings plus generation in one runtime; CPU/GPU/NPU). The MediaPipe LLM Inference API is excluded because it is reported deprecated. llama.cpp is the documented fallback.
- **Consequences:** Some Kotlin work (Pigeon). The min API level, ABIs and license of LiteRT-LM must be verified (OPEN_QUESTIONS Q6).
- **Status:** Accepted (implementation in Phase 3).

### ADR-010 — Models are user-imported files only
- **Decision:** Models are imported through SAF, copied to app-private storage, and SHA-256 verified. Nothing is downloaded, bundled, or updated automatically.
- **Status:** Accepted (user requirement).

### ADR-011 — No thumbnails or remote metadata; external intents only on user action
- **Context:** Thumbnails (`i.ytimg.com`) or the Data API would require the network and leak viewing data.
- **Decision:** No remote assets. Wrapped visuals are generated (typography, shapes, charts). "Open in YouTube" and "Open Takeout" use `ACTION_VIEW` intents after confirmation.
- **Consequences:** The UI is less image-rich. There is no video duration (this also prevents the watch-time temptation).
- **Status:** Accepted.

### ADR-012 — No database encryption in the MVP
- **Decision:** Rely on Android FBE, the sandbox, and backup exclusion. Revisit SQLCipher with an app lock.
- **Status:** Accepted (see PRIVACY_AND_SECURITY §4; OPEN_QUESTIONS Q7).

### ADR-013 — Four navigation destinations
- **Decision:** Overview, History, Interests (merging Discover and Insights), Wrapped. Settings goes in the app bar.
- **Rationale:** Insights without topics would often be empty in no-AI mode. Merging avoids a thin tab.
- **Status:** Accepted.

### ADR-014 — Ads excluded and YouTube Music separated by default
- **Decision:** Ad records are stored but excluded from all metrics by default. YouTube Music is excluded from default metrics but can be toggled on (OPEN_QUESTIONS Q3).
- **Status:** Accepted.

### ADR-015 — Zip entries are extracted to app-private cache under fixed names
- **Context:** Takeout delivers a `.zip`. Dart needs a file it can stream, and Android gives a `content://` stream.
- **Options:** (a) a Dart zip library reading the whole archive into memory; (b) copy the picked document to cache and stream-extract only matching JSON entries on the Kotlin side; (c) require users to unzip manually.
- **Decision:** (b). Only `.json` entries whose first bytes look like an activity array are written, as `cache/import/<n>.json`. Entry names are never used as paths, and extraction is capped at 20,000 entries and 2 GB. The cache is cleared after each import.
- **Consequences:** Temporary disk use up to the size of the history JSON, inside the app sandbox and excluded from backup. No extra Dart dependency. Zip-slip is impossible by construction.
- **Status:** Accepted (implemented in Phase 1).

### ADR-016 — Custom-painted charts instead of a chart library
- **Context:** The dashboard needs bar charts and ranked bars only. `fl_chart`'s license was unverified, and every dependency must be reviewed (CLAUDE.md).
- **Decision:** A ~150-line `CustomPaint` bar chart and `LinearProgressIndicator`-based ranked bars, with semantics summaries.
- **Consequences:** No dependency and full control over honest axes (zero baseline). Richer charts (stacked shares) need more custom code later.
- **Status:** Accepted (Phase 2).

### ADR-017 — Screen-reader detection through Android touch exploration
- **Context:** Flutter's `accessibleNavigation` is true whenever any accessibility service runs. Screen-time apps (e.g. on the test Pixel 6a) turned the Wrapped story into the list layout for users who do not use a screen reader.
- **Decision:** Ask Android's `AccessibilityManager.isTouchExplorationEnabled` over the existing platform channel. A toggle in both layouts lets users switch.
- **Status:** Accepted (Phase 2).

### ADR-018 — Optional local LLM tier through LiteRT-LM's Conversation API
- **Context:** Phase 4 adds a small LLM for videos that rules and embeddings leave without a topic, and for neutral Wrapped summaries (AI_AND_TOPIC_CLASSIFICATION §4 Tier 2). LiteRT-LM 0.20.1 (already shipped for ADR-009) also runs LLMs (`Engine`, `Conversation`) and offers constrained output (`ResponseFormat.json(schema)` with `enableResponseFormat`).
- **Options:** (a) LiteRT-LM `Conversation` in the existing Kotlin bridge; (b) llama.cpp (GGUF) as a second native runtime; (c) `flutter_gemma`.
- **Decision:** (a). One model is loaded at a time (embedding or LLM), on the CPU backend. The model kind is read from the file's own metadata (`ModelInfo.from`) at import, never from its name. Greedy decoding (top-k 1), thinking disabled where the model supports it, and a JSON schema whose topic field is an enum of the taxonomy slugs plus `none`. Constrained decoding is best effort: if the runtime rejects the schema the call is repeated without it, and the Dart validator is always the authority. Reference model: Gemma 4 E2B (`gemma-4-E2B-it.litertlm`, Apache-2.0, not gated). Gate: the compatibility test answers a fixed synthetic batch of 8 titles; the model cannot be enabled if that takes more than 90 s.
- **Consequences:** No new dependency and no new permission. The LLM only fills gaps: it never overrides user corrections, channel rules, rules or embedding results. Its confidence is capped at medium. It runs only when the user taps Run (or Resume), never automatically at app start or after an import. Summaries are built from the Wrapped cards' facts only, are labelled "AI-generated", and are never part of shared images. A Wrapped summary is rejected if it contains a number that is not in its facts.
- **Status:** Accepted (Phase 4, 2026-12-07).

### ADR-019 — Download through GitHub Releases, signed with the existing key
- **Context:** The user asked for a way to download the app from GitHub. Release builds have been signed with the developer machine's debug keystore, and Android only installs an update signed with the same key. Switching to a new keystore would force the existing install to be uninstalled, wiping its database and imported models.
- **Options:** (a) publish with the existing key; (b) create a dedicated release keystore first.
- **Decision:** (a), chosen by the user on 2026-12-09. Each release attaches an arm64-v8a APK (split per ABI, so it is about 42 MB instead of 113 MB universal) and its SHA-256 checksum, after the APK permission check passes. The README links to the latest release.
- **Consequences:** No code change beyond the signing comment, no new permission, no Play Store. The debug keystore must be backed up; losing it means users must uninstall to update. Moving to a dedicated key later is possible only with a one-time reinstall. Split APKs get ABI-specific version codes (arm64-v8a = 2000 + build number).
- **Status:** Accepted (2026-12-09).
