#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DIST="$(cd "$ROOT/../.." && pwd)/dist"
export ANDROID_HOME="${ANDROID_HOME:-/opt/android-sdk}"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
mkdir -p "$DIST"
cd "$ROOT"
chmod +x ./gradlew
./gradlew --no-daemon assembleDebug
APK="$ROOT/app/build/outputs/apk/debug/app-debug.apk"
cp -f "$APK" "$DIST/gozer-phase1-v0.1-debug.apk"
ls -lh "$DIST/gozer-phase1-v0.1-debug.apk"
echo "APK_READY $DIST/gozer-phase1-v0.1-debug.apk"
