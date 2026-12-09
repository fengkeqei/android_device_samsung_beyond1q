#!/bin/bash
#
# Rebuild SamsungCamera-signed.apk = stock APK + classes4.dex (the
# com.samsung.android.* / Samsung-android.* shim classes) + platform signature.
#
# Run after editing anything under shim/src. The generated APK is what
# Android.bp imports (presigned + preprocessed), so a rebuilt APK only needs a
# systemimage rebuild (or, for quick tests, adb push into /system/priv-app).
set -euo pipefail

TREE="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JDK="$TREE/prebuilts/jdk/jdk21/linux-x86/bin"
JAVAC="$JDK/javac"
JAVA="$JDK/java"
D8="$TREE/prebuilts/r8/r8.jar"
ANDROID_JAR="$TREE/prebuilts/sdk/current/public/android.jar"
AAPT2="$TREE/out/host/linux-x86/bin/aapt2"
ZIPALIGN="$TREE/out/host/linux-x86/bin/zipalign"
APKSIGNER="$TREE/prebuilts/sdk/tools/linux/lib/apksigner.jar"
KEY="$TREE/build/make/target/product/security/platform.pk8"
CERT="$TREE/build/make/target/product/security/platform.x509.pem"
STOCK="$HERE/SamsungCamera.apk"

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

echo "== javac shim sources"
mkdir -p "$WORK/classes"
"$JAVAC" -nowarn -source 11 -target 11 -classpath "$ANDROID_JAR" \
    -d "$WORK/classes" $(find "$HERE/shim/src" -name '*.java')

echo "== d8 (min-api 31)"
mkdir -p "$WORK/dex"
"$JAVA" -cp "$D8" com.android.tools.r8.D8 --min-api 31 --output "$WORK/dex" \
    $(find "$WORK/classes" -name '*.class')

echo "== merge classes4.dex into stock APK (all dex stored, not deflated)"
cp "$STOCK" "$WORK/base.apk"
cp "$WORK/dex/classes.dex" "$WORK/classes4.dex"
# Samsung already ships classes.dex..classes3.dex stored; the appended dex must
# be stored too, because Soong's check_prebuilt_presigned_apk.py refuses a
# privileged prebuilt with any compressed dex ("Contains compressed dex files
# and is privileged") -- priv-app dex has to be mapped directly.
(cd "$WORK" && zip -0 -q base.apk classes4.dex)

echo "== zipalign + sign (platform key)"
"$ZIPALIGN" -f -p 4 "$WORK/base.apk" "$WORK/aligned.apk"
"$JAVA" -jar "$APKSIGNER" sign --key "$KEY" --cert "$CERT" \
    --out "$HERE/SamsungCamera-signed.apk" "$WORK/aligned.apk"

echo "== apply classes.dex/classes2.dex patches"
bash "$HERE/apply_dex_patches.sh" "$HERE/SamsungCamera-signed.apk"

echo "== apply launcher icons"
bash "$HERE/apply_icon.sh" "$HERE/SamsungCamera-signed.apk"

echo "== done: $HERE/SamsungCamera-signed.apk"
"$AAPT2" dump badging "$HERE/SamsungCamera-signed.apk" 2>/dev/null | head -1
