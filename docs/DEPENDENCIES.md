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

## Development only

| Package | Version | License | Notes |
|---|---|---|---|
| `flutter_test` | SDK | BSD-3-Clause | |
| `flutter_lints` | 6.0.0 | BSD-3-Clause | Base lint set; strict options in `analysis_options.yaml` |

## Removed from the template

- `cupertino_icons`: iOS-style icon font, not needed for an Android-only app.

## Candidates not yet added (verify before adding)

| Package | Phase | Status |
|---|---|---|
| `drift` 2.35.4 (MIT), plus its SQLite bundling | 1 | Verified on pub.dev; native bundling mechanism unresolved |
| `fl_chart` 1.2.0 | 2 | License unverified |
| `go_router` | later | Unverified. The Phase 0 shell uses the built-in `Navigator` and `NavigationBar` instead |
| `dynamic_color` | 2 | Unverified |
| LiteRT-LM Android (`com.google.ai.edge.litertlm:litertlm-android`) | 3 | API level, ABIs, and license unresolved (OPEN_QUESTIONS Q6) |

## CI actions

| Action | Version | Notes |
|---|---|---|
| `actions/checkout` | v7 | GitHub official, Node 24 |
| `actions/setup-java` | v6 | GitHub official, Node 24, Temurin 21 |
| Flutter SDK | `git clone` of tag 3.50.2 | Avoids a third-party setup action |
