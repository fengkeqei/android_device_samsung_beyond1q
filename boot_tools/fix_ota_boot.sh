#!/bin/bash
# beyond1q: take the OTA zip produced by ota_from_target_files and make it
# bootable for Samsung ABL:
#   - replace boot.img with the Samsung-recipe boot built by make_boot.py
#     ($INSTALLED_BOOTIMAGE_TARGET), because target_files regenerates a plain
#     mkbootimg boot that ABL rejects;
#   - drop recovery.img from the package (updater-script never writes it; the
#     device keeps its Fox recovery);
#   - re-zip with -0 (the .dat.br payloads are already compressed) and re-sign
#     the whole file with the product's releasekey (matches otacert).
#
# Usage:
#   fix_ota_boot.sh <in_ota.zip> <boot.img> <out.zip> <signapk.jar> <key_prefix>
# key_prefix is a path without extension, e.g. vendor/lineage-priv/keys/releasekey
set -euo pipefail

IN="$1"; BOOT="$2"; OUT="$3"; SIGNAPK="$4"; KEYPFX="$5"

[ -f "$IN" ]   || { echo "!! missing input zip: $IN" >&2; exit 1; }
[ -f "$BOOT" ] || { echo "!! missing boot image: $BOOT" >&2; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/z"

echo "beyond1q: extracting $IN"
unzip -q "$IN" -d "$work/z"
cp -f "$BOOT" "$work/z/boot.img"
rm -f "$work/z/recovery.img"

# The generated updater-script calls package_extract_dir("install", "/tmp/install")
# and runs install/bin/backuptool.sh, but the OTA does not actually carry an
# install/ dir. Provide a no-op backuptool so package_extract_dir / metadata /
# run_program steps don't abort the install.
mkdir -p "$work/z/install/bin"
cat > "$work/z/install/bin/backuptool.sh" <<'EOS'
#!/sbin/sh
# beyond1q: no-op backuptool (Lineage backuptool not used on this port)
exit 0
EOS
chmod 0755 "$work/z/install/bin/backuptool.sh"

echo "beyond1q: repacking (store)"
( cd "$work/z" && zip -0 -r -q "$work/raw.zip" * )

echo "beyond1q: signing with $KEYPFX"
JAVA_BIN="${JAVA_BIN:-java}"
JAVA_ARGS=()
[ -n "${JAVA_LIB:-}" ] && JAVA_ARGS+=("-Djava.library.path=${JAVA_LIB}")
"$JAVA_BIN" "${JAVA_ARGS[@]}" -jar "$SIGNAPK" -w "$KEYPFX.x509.pem" "$KEYPFX.pk8" "$work/raw.zip" "$OUT"

echo "beyond1q: boot.img in package:"
unzip -p "$OUT" boot.img | md5sum
ls -l "$OUT"
