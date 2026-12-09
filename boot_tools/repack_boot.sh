#!/bin/bash
# 构建后把 out/.../kernel 重打包为 ABL 可接纳的 boot.img：
#   recipe 头(rs=0) + UNCOMPRESSED_IMG + Image + stock 3 段 DTB 表
# 用法: repack_boot.sh [out_dir]   (默认 out/target/product/beyond1q)
set -euo pipefail
OUT="${1:-out/target/product/beyond1q}"
HERE="$(cd "$(dirname "$0")" && pwd)"
KERNEL="$OUT/kernel"
[ -f "$KERNEL" ] || { echo "!! 缺 $KERNEL"; exit 1; }
[ -f "$OUT/Image" ] || cp "$KERNEL" "$OUT/Image.bak_size_append" 2>/dev/null || true

python3 "$HERE/make_boot.py" \
    --header   "$HERE/artifacts/recipe_hdr_4096.bin" \
    --kernel   "$KERNEL" \
    --dtb-tail "$HERE/artifacts/stock_dtb_tail_997113.bin" \
    --out      "$OUT/boot_repacked.img" \
    --os-version 0x18000173

python3 "$HERE/inspect_boot.py" "$OUT/boot_repacked.img"
echo "== 产物: $OUT/boot_repacked.img（刷 boot 分区用这个，不要刷构建系统产出的 boot.img）"
