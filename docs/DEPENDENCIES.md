# Dependencies

Every dependency is reviewed before it is added (CLAUDE.md). Columns: resolved version, license (read from the package's LICENSE file in the local pub cache), maintenance, Android permissions it adds, and whether its Dart code contains networking APIs (`HttpClient`, `Socket`; checked by searching the package's `lib/`).

Checked: 2026-12-07.

## Runtime

| Package | Version | License | Maintainer / status | Permissions added | Networking code | Why |
|---|---|---|---|---|---|---|
| Flutter SDK | 3.50.2 (Dart 3.14.2) | BSD-3-Clause | Google, stable channel | Template adds `INTERNET` to debug/profile only; release removes and checks it | Engine/framework: not relied on (permission absent) | ADR-003 |
| `material_ui` | 1.12.0 | BSD-3-Clause (The Flutter Authors) | Official. Material library decoupled from the framework into `flutter/packages`; added by the Flutter 3.50 template | None (pure Dart) | None found | Material 3 widgets |
| `flutter_riverpod` | 3.5.0 | MIT | Riverpod project; Flutter Favorite | None (pure Dart) | None found | State management (ADR-005) |
| ↳ `riverpod` | 3.5.0 | MIT | transitive | None | None found | |
| ↳ `state_notifier` | 1.0.0 | MIT | transitive (Riverpod author) | None | None found | |
| ↳ `cupertino_ui` | 1.1.7 | BSD-3-Clause (Flutter Authors) | transitive via `material_ui` | None | None found | |
| `drift` | 2.35.4 | MIT | Active (Simon Binder) | None (pure Dart) | `remote.dart` is a transport-agnostic isolate protocol; no sockets or HTTP | Database (ADR-004), added Phase 1 |
| `drift_flutter` | 0.3.1 | MIT | Same author | None | None found | Opens the DB in a background isolate at the app documents dir |
| ↳ `sqlite3` | 3.9.3 | MIT; SQLite itself is public domain | Same author | None | None in Dart code. **Build-time only:** its build hook downloads prebuilt SQLite binaries from the package's GitHub releases and checks them against SHA-256 hashes shipped in the package. The running app makes no request. SQLCipher and SQLite3MultipleCiphers are selectable via hook options (relevant to ADR-012) | |
| ↳ `sqlite3_flutter_libs` | 0.6.0+eol | MIT | Empty shim, "no longer does anything" after sqlite3 v3 | None | None | Pulled in by `drift_flutter` |
| `path_provider` (+ `_android` 2.3.1) | 2.1.6 | BSD-3-Clause (Flutter Authors) | Official | None (INTERNET appears only in its example app, which is not merged) | None found | Temporary directory for CSV export |
| `androidx.core:core` (Android) | 1.13.1 | Apache-2.0 | Google; already resolved transitively through the Flutter embedding, declared explicitly to compile `FileProvider` | None | None | Sharing a Wrapped card image |
| `com.google.ai.edge.litertlm:litertlm-android` (Android) | 0.20.1 | Apache-2.0 | Google (official Kotlin API, stable) | None (AAR manifest) | No `java.net` use found in classes; native strings contain only JSON-schema and compiler URLs | On-device embeddings (ADR-009) |
| ↳ LiteRT / LiteRT GPU, Gson, kotlin-reflect, kotlinx-coroutines-android | 2.4.1 / 2.4.1, 2.14.0, 2.4.0, 1.11.0 | Apache-2.0 | transitive | None (merged release manifest check passes) | — | |
| ↳ **Excluded:** `com.google.android.play:ai-delivery` 0.1.1-alpha01 (via `litert-api`), with `asset-delivery`, `core-common`, `play-services-basement/tasks` and `androidx.work:work-runtime` | — | — | transitive | WorkManager adds startup init and services | Play-hosted model download | Excluded in `android/app/build.gradle.kts` (2026-12-07). It is an in-app model-download path (forbidden by ADR-002), and R8 stripped WorkManager's Room database, so release builds crashed at startup. Not needed for local file loading; verified on Pixel 6a. |
| `crypto` | 3.0.8 | BSD-3-Clause (Dart authors) | Official | None | None | SHA-256 event keys |
| `path` | 1.9.1 | BSD-3-Clause (Dart authors) | Official | None | None | |

R8 keep rules for LiteRT-LM's JNI-referenced classes live in `android/app/proguard-rules.pro`; without them the first embedding call aborts (`ClassNotFoundException: InputData$Text`).

## Development only

| Package | Version | License | Notes |
|---|---|---|---|
| `flutter_test` | SDK | BSD-3-Clause | |
| `flutter_lints` | 6.0.0 | BSD-3-Clause | Base lint set; strict options in `analysis_options.yaml` |
| `drift_dev` | 2.35.3 | MIT | Code generation for Drift (`dart run build_runner build`) |
| `build_runner` | 2.17.1 | BSD-3-Clause (Dart authors) | Runs code generators |

## Removed from the template

- `cupertino_icons`: iOS-style icon font, not needed for an Android-only app.

## Candidates not yet added (verify before adding)

| Package | Phase | Status |
|---|---|---|
| `fl_chart` 1.2.0 | — | Not needed: custom charts (ADR-016) |
| `go_router` | later | Unverified. The Phase 0 shell uses the built-in `Navigator` and `NavigationBar` instead |
| `dynamic_color` | 2 | Unverified |
| LiteRT-LM Android (`com.google.ai.edge.litertlm:litertlm-android`) | 3 | API level, ABIs, and license unresolved (OPEN_QUESTIONS Q6) |

## CI actions

| Action | Version | Notes |
|---|---|---|
| `actions/checkout` | v7 | GitHub official, Node 24 |
| `actions/setup-java` | v6 | GitHub official, Node 24, Temurin 21 |
| Flutter SDK | `git clone` of tag 3.50.2 | Avoids a third-party setup action |
