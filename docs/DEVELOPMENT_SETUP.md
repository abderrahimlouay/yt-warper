# Development Setup (proposal — nothing installed yet)

Observed on this machine (2026-12-07): OpenJDK 21 is installed. Flutter and Dart are not on PATH, and the Android SDK was not found in `~/Android`.

## 1. Toolchain to install (user action, requires approval)
- Flutter stable (3.50 per docs.flutter.dev as of 2026-11-11; confirm with `flutter --version`), installed by following https://docs.flutter.dev/get-started/install/linux/android.
- Android Studio or the command-line SDK tools: platform tools, a current SDK platform, NDK (needed in Phase 3 for native inference), and CMake if llama.cpp is ever evaluated.
- `flutter doctor` must pass before Phase 0.

## 2. Repository
- Own repository initialized 2026-12-07 (remote `abderrahimlouay/yt-warper`, branch `main`). Add a `.gitignore` for Flutter/Android. Never commit model files, real Takeout exports, or keystore secrets.
- Proposed structure: see TECHNICAL_ARCHITECTURE §2. Add `tool/fixtures/` (synthetic generator) and `tool/checks/` (manifest permission check).

## 3. Build types
| Type | Manifest INTERNET | Use |
|---|---|---|
| debug | yes (Flutter tooling) | Development, hot reload |
| profile | yes (Flutter tooling) | Performance profiling |
| **qa** | **no** (release manifest) | Instrumented privacy tests, airplane-mode runs |
| release | **no** | Distribution |

Whether Flutter's tooling supports a custom `qa` build type cleanly, or a release build with test hooks is needed instead, is to be validated in Phase 0.

## 4. Distribution
Sideloaded APK/AAB signed with a local keystore for personal use. If Play Store distribution is ever wanted, the Data safety form would declare "no data collected or shared", which matches the no-INTERNET design. This is out of the current scope.

## 5. Real data handling for developers
Real Takeout exports never enter the repository, fixtures, logs, screenshots, or issue reports. Use the synthetic generator.
