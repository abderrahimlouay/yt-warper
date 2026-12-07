#!/usr/bin/env bash
# ADR-002: verify that a built APK declares no network permissions.
# Complements the merged-manifest Gradle check by inspecting the final artifact.
#
# Usage: tool/checks/check_apk_permissions.sh [path/to/app-release.apk]
set -euo pipefail

APK="${1:-build/app/outputs/flutter-apk/app-release.apk}"
FORBIDDEN=(
  android.permission.INTERNET
  android.permission.ACCESS_NETWORK_STATE
  android.permission.ACCESS_WIFI_STATE
  android.permission.CHANGE_NETWORK_STATE
)

if [[ ! -f "$APK" ]]; then
  echo "APK not found: $APK" >&2
  exit 2
fi

SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}}"
AAPT2="$(ls -d "$SDK"/build-tools/*/aapt2 2>/dev/null | sort -V | tail -1 || true)"
if [[ -z "$AAPT2" ]]; then
  echo "aapt2 not found under $SDK/build-tools" >&2
  exit 2
fi

PERMS="$("$AAPT2" dump permissions "$APK")"
echo "Permissions declared by $APK:"
echo "$PERMS" | sed 's/^/  /'

status=0
for p in "${FORBIDDEN[@]}"; do
  if grep -q "name='$p'" <<<"$PERMS"; then
    echo "FAIL: forbidden permission $p (ADR-002)" >&2
    status=1
  fi
done

# Backup must be disabled (docs/PRIVACY_AND_SECURITY.md §5).
TREE="$("$AAPT2" dump xmltree --file AndroidManifest.xml "$APK")"
if grep -qE 'allowBackup\([^)]*\)=false' <<<"$TREE"; then
  echo "allowBackup=false"
else
  echo "FAIL: android:allowBackup is not false" >&2
  status=1
fi
if ! grep -q 'dataExtractionRules' <<<"$TREE"; then
  echo "FAIL: android:dataExtractionRules missing" >&2
  status=1
fi

# No Play model delivery / WorkManager components (ADR-002; they arrive
# transitively through LiteRT and are excluded in android/app/build.gradle.kts).
if grep -qE 'androidx\.work\.|com\.google\.android\.play\.' <<<"$TREE"; then
  echo "FAIL: WorkManager or Play delivery components in the manifest" >&2
  status=1
fi

if [[ $status -eq 0 ]]; then
  echo "PASS: no network permissions; backup disabled; data extraction rules present; no Play delivery/WorkManager."
fi
exit $status
