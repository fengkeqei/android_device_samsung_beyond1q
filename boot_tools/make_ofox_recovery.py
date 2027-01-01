#!/usr/bin/env python3
"""Rebuild the OrangeFox (fox_12.1) recovery image for retrofit dynamic partitions.

The old fox_12.1 recovery binary already carries liblp/fs_mgr support
(`logical` fstab flag -> Is_Super -> fs_mgr_update_logical_partition,
CreateLogicalPartitions, erofs in TWPartition::Is_File_System), so the whole
image can be converted without rebuilding OrangeFox from source:

  1. unpack the donor OrangeFox image's LZMA ramdisk (newc cpio),
  2. byte-level replace system/etc/recovery.fstab, system/etc/twrp.flags and
     refresh their hashes in ramdisk-files.sha256sum (keeping every other
     entry's ino/uid/gid/mode untouched),
  3. recompress with LZMA (alone) and pack via make_recovery.py (standard
     Android v1 header + donor recovery_dtbo + SEANDROIDENFORCE).

Usage:
    python3 make_ofox_recovery.py \
        --template orangeFoxrecovery.img \
        --kernel   out/.../arch/arm64/boot/Image \
        --dtb-tail boot_tools/artifacts/stock_dtb_tail_997113.bin \
        --out      recovery_ofox_dynpart.img
"""
import argparse
import hashlib
import lzma
import os
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
PAGE = 4096


def parse_cpio(data):
    entries = []
    off = 0
    while True:
        hdr = data[off:off + 110]
        if hdr[:6] not in (b'070701', b'070702'):
            raise SystemExit('not a newc cpio at %#x' % off)
        fields = [int(hdr[6 + i * 8:14 + i * 8], 16) for i in range(13)]
        namesize = fields[11]
        filesize = fields[6]
        name = data[off + 110:off + 110 + namesize - 1].decode('utf-8', 'surrogateescape')
        dataoff = (off + 110 + namesize + 3) & ~3
        body = data[dataoff:dataoff + filesize]
        entries.append((fields, name, body))
        off = (dataoff + filesize + 3) & ~3
        if name == 'TRAILER!!!':
            break
    return entries


def build_cpio(entries, replacements):
    out = bytearray()
    for fields, name, body in entries:
        if name in replacements:
            body = replacements[name]
            fields = list(fields)
            fields[6] = len(body)
        hdr = b'070701' + b''.join(b'%08x' % f for f in fields)
        out += hdr + name.encode('utf-8', 'surrogateescape') + b'\0'
        out += b'\0' * ((4 - len(out) % 4) % 4)
        out += body
        out += b'\0' * ((4 - len(out) % 4) % 4)
    return bytes(out)


def refresh_sha(sha_text, name, content):
    digest = hashlib.sha256(content).hexdigest()
    lines = []
    for line in sha_text.splitlines():
        if line.endswith('  ./' + name):
            lines.append(digest + '  ./' + name)
        else:
            lines.append(line)
    return '\n'.join(lines) + '\n'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--template', required=True, help='existing OrangeFox recovery.img (donor)')
    ap.add_argument('--kernel', required=True)
    ap.add_argument('--dtb-tail', required=True)
    ap.add_argument('--fstab', default=os.path.join(HERE, 'ofox_recovery.fstab'))
    ap.add_argument('--flags', default=os.path.join(HERE, 'ofox_twrp.flags'))
    ap.add_argument('--out', required=True)
    a = ap.parse_args()

    img = open(a.template, 'rb').read()
    if img[:8] != b'ANDROID!':
        raise SystemExit('template is not an Android boot image')
    ks = struct.unpack_from('<I', img, 8)[0]
    rs = struct.unpack_from('<I', img, 16)[0]
    rstart = (PAGE + ks + PAGE - 1) // PAGE * PAGE
    ram = img[rstart:rstart + rs]
    if ram[:3] != b'\x5d\x00\x00':
        raise SystemExit('template ramdisk is not LZMA (alone)')

    cpio = lzma.decompress(ram, format=lzma.FORMAT_ALONE)
    entries = parse_cpio(cpio)
    fstab = open(a.fstab, 'rb').read()
    flags = open(a.flags, 'rb').read()
    sha_text = None
    for _, name, body in entries:
        if name == 'ramdisk-files.sha256sum':
            sha_text = body.decode()
            break
    if sha_text is None:
        raise SystemExit('ramdisk-files.sha256sum not found in ramdisk')
    sha_text = refresh_sha(sha_text, 'system/etc/recovery.fstab', fstab)
    sha_text = refresh_sha(sha_text, 'system/etc/twrp.flags', flags)
    new_cpio = build_cpio(entries, {
        'system/etc/recovery.fstab': fstab,
        'system/etc/twrp.flags': flags,
        'ramdisk-files.sha256sum': sha_text.encode(),
    })
    new_ram = lzma.compress(new_cpio, format=lzma.FORMAT_ALONE, preset=9)

    with tempfile.NamedTemporaryFile(suffix='.lzma', delete=False) as tf:
        tf.write(new_ram)
        ram_path = tf.name
    try:
        subprocess.check_call([
            sys.executable, os.path.join(HERE, 'make_recovery.py'),
            '--template', a.template,
            '--kernel', a.kernel,
            '--dtb-tail', a.dtb_tail,
            '--ramdisk', ram_path,
            '--out', a.out,
        ])
    finally:
        os.unlink(ram_path)


if __name__ == '__main__':
    main()
