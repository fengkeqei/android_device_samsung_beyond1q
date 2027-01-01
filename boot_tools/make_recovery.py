#!/usr/bin/env python3
"""Build a Samsung ABL-acceptable recovery.img using a standard Android v1 header.

The recipe-format header used for boot.img is rejected by ABL when used as a
recovery image.  Instead we take the standard v1 header + recovery_dtbo region
from a working donor (OrangeFox/TWRP Samsung recovery), and swap in our kernel
(UNCOMPRESSED_IMG recipe field + stock 3-segment DTB tail) and our recovery
ramdisk (gzip/lzma cpio).  ramdisk_addr stays 0 and the trailing
SEANDROIDENFORCE marker is preserved.

Usage:
    python3 make_recovery.py \
        --template  orangeFoxrecovery.img \
        --kernel    out/.../obj/KERNEL_OBJ/arch/arm64/boot/Image \
        --dtb-tail  artifacts/stock_dtb_tail_997113.bin \
        --ramdisk   out/.../ramdisk-recovery.img \
        --out       recovery.img
"""
import argparse
import hashlib
import struct

PAGE = 4096
MAGIC = b'UNCOMPRESSED_IMG'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--template', required=True, help='working v1 recovery image as header/dtbo donor')
    ap.add_argument('--kernel', required=True, help='arm64 Image')
    ap.add_argument('--dtb-tail', required=True, help='stock DTB tail (997113 B for beyond1q)')
    ap.add_argument('--ramdisk', required=True, help='recovery ramdisk (cpio, gzip/lzma)')
    ap.add_argument('--out', required=True)
    ap.add_argument('--os-version', type=lambda x: int(x, 0), default=0x18000173)
    a = ap.parse_args()

    tpl = open(a.template, 'rb').read()
    if tpl[:8] != b'ANDROID!' or tpl[40:44] != struct.pack('<I', 1):
        raise SystemExit('[!] template is not an Android v1 boot header')
    hdr = bytearray(tpl[:PAGE])
    image = open(a.kernel, 'rb').read()
    tail = open(a.dtb_tail, 'rb').read()
    ram = open(a.ramdisk, 'rb').read()

    field = MAGIC + struct.pack('<I', len(image)) + image + tail
    struct.pack_into('<I', hdr, 8, len(field))   # kernel_size
    struct.pack_into('<I', hdr, 12, 0x8000)      # kernel_addr
    struct.pack_into('<I', hdr, 16, len(ram))    # ramdisk_size
    struct.pack_into('<I', hdr, 20, 0)           # ramdisk_addr = 0 (ABL requirement for recovery)
    struct.pack_into('<I', hdr, 0x2c, a.os_version)

    out = bytearray(hdr) + field
    out += b'\0' * ((PAGE - len(out) % PAGE) % PAGE)
    out += ram
    out += b'\0' * ((PAGE - len(out) % PAGE) % PAGE)

    rd_size, rd_off = struct.unpack_from('<IQ', tpl[:PAGE], 1632)
    if rd_off < len(out):
        raise SystemExit(f'[!] recovery_dtbo overlaps payload ({len(out)} > {rd_off:#x})')
    out += b'\0' * (rd_off - len(out))
    out += tpl[rd_off:rd_off + rd_size]
    out += b'SEANDROIDENFORCE'

    open(a.out, 'wb').write(out)
    print(f'[OK] {a.out}  size={len(out)}  pr=0x{hashlib.md5(out).hexdigest()}')
    print(f'     kernel_field={len(field)}  ramdisk={len(ram)}  dtbo={rd_size}@{rd_off:#x}')


if __name__ == '__main__':
    main()
