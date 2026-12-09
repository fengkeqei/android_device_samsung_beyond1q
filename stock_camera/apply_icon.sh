#!/bin/bash
# Replace the stock SamsungCamera launcher icons (Material You style: Google
# blue rounded square + white camera glyph) and re-sign the APK.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TREE="$(cd "$HERE/../../../.." && pwd)"
APK="${1:-$HERE/SamsungCamera-signed.apk}"
JDK="$TREE/prebuilts/jdk/jdk21/linux-x86/bin"
ZIPALIGN="$TREE/out/host/linux-x86/bin/zipalign"
APKSIGNER="$TREE/prebuilts/sdk/tools/linux/lib/apksigner.jar"
KEY="$TREE/build/make/target/product/security/platform.pk8"
CERT="$TREE/build/make/target/product/security/platform.x509.pem"

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

python3 - "$APK" "$HERE/icons" "$WORK/out.apk" <<'PY'
import sys, zipfile
src, icons, out = sys.argv[1], sys.argv[2], sys.argv[3]
repl = {
    "res/1b.webp": icons + "/1b.webp",
    "res/f6.webp": icons + "/f6.webp",
    "res/kw.webp": icons + "/kw.webp",
}
zin = zipfile.ZipFile(src, "r")
zout = zipfile.ZipFile(out, "w")
for item in zin.infolist():
    data = zin.read(item.filename)
    if item.filename in repl:
        data = open(repl[item.filename], "rb").read()
    zout.writestr(item, data)
zout.close(); zin.close()
PY

"$ZIPALIGN" -f -p 4 "$WORK/out.apk" "$WORK/aligned.apk"
"$JDK/java" -jar "$APKSIGNER" sign --key "$KEY" --cert "$CERT" \
    --out "$WORK/signed.apk" "$WORK/aligned.apk" >/dev/null
mv "$WORK/signed.apk" "$APK"
echo "== icons applied: $APK"
