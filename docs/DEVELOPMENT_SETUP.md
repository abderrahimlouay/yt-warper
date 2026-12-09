# Development Setup (proposal — nothing installed yet)

Initially observed (2026-12-07): OpenJDK 21 only; no Flutter, Dart, or Android SDK.

## 1. Toolchain (installed 2026-12-07, user-approved)
| Component | Version | Location / notes |
|---|---|---|
| Flutter (stable) | 3.50.2 | `~/development/flutter`, from the official release archive, SHA-256 verified against `releases_linux.json` |
| Dart | 3.14.2 | bundled with Flutter |
| Android command-line tools | 24.0.0 (Android CLI 1.1) | `~/Android/Sdk/cmdline-tools/latest` |
| Platform tools | 37.0.3 | |
| SDK platform | android-36 | API level listed in Flutter's Android setup docs |
| Build tools | 36.1.0 | |
| Emulator | 37.3.10 | no system image or AVD created yet |
| JDK | OpenJDK 21 (system) | |

- `ANDROID_HOME` and `PATH` are set in a marked block in `~/.bashrc`. Android SDK licences were accepted with the user's approval.
- `sdkmanager` is deprecated; the replacement is the `android sdk` command in the same directory. It collects usage metrics unless `--no-metrics` is passed (used for every command so far).
- NDK and CMake are **not** pre-installed. The Android Gradle build installs the exact NDK version the Flutter template pins on first build, which avoids a version mismatch.
- Web, Linux, macOS, Windows, and iOS targets are disabled in Flutter config (Android-only, ADR-003).
- `flutter doctor`: Android toolchain OK. It warns that a second `adb` exists at `/usr/lib/android-sdk` (apt package `adb`); the SDK one comes first on PATH. It also reports no connected device until a phone or emulator is attached.
- Telemetry: Flutter, Dart, and the Android CLI have usage reporting that is on by default. This is a development-environment setting only; disabling it is the user's choice (`flutter config --no-analytics`, `dart --disable-analytics`).

## 2. Repository
- Own repository initialized 2026-12-07 (remote `abderrahimlouay/yt-warper`, branch `main`). Add a `.gitignore` for Flutter/Android. Never commit model files, real Takeout exports, or keystore secrets.
- Proposed structure: see TECHNICAL_ARCHITECTURE §2. Add `tool/fixtures/` (synthetic generator) and `tool/checks/` (manifest permission check).

## 3. Build types
| Type | Manifest INTERNET | Use |
|---|---|---|
| debug | yes (Flutter tooling) | Development, hot reload |
| profile | yes (Flutter tooling) | Performance profiling |
| release | **no** (removed in `src/release/AndroidManifest.xml`, checked by Gradle and `tool/checks/check_apk_permissions.sh`) | Distribution, airplane-mode runs |

A `qa` build type (release manifest, debuggable) is **deferred**: the Flutter Gradle plugin derives the build mode from the build type, so a debuggable custom type would compile in debug mode. Release builds are verified by the static checks plus the in-app privacy status.

Useful commands: `flutter analyze`, `flutter test`, `flutter build apk --release` (add `--split-per-abi` for smaller per-device APKs), and `bash tool/checks/check_apk_permissions.sh`.

## 4. Distribution
Sideloaded APK published on GitHub Releases (ADR-019): an arm64-v8a APK from `flutter build apk --release --split-per-abi`, with a `.sha256` file, after `tool/checks/check_apk_permissions.sh` passes on it. It is signed with the developer machine's Android debug keystore (`~/.android/debug.keystore`), the same key as earlier personal installs; back that file up, because a lost key means existing installs cannot be updated. If Play Store distribution is ever wanted, the Data safety form would declare "no data collected or shared", which matches the no-INTERNET design. This is out of the current scope.

## 5. Real data handling for developers
Real Takeout exports never enter the repository, fixtures, logs, screenshots, or issue reports. Use the synthetic generator.
