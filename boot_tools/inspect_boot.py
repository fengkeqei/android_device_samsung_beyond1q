#!/usr/bin/env python3
"""解析三星 SM8150 boot 镜像结构（ABL 接纳性排查用）。

    python3 inspect_boot.py /tmp/boot.img [/tmp/boot2.img ...]

输出：头字段、UNCOMPRESSED 字段声明长度与 Image 实体长度是否一致、
尾部 DTB 表段数与各段长度、AVB footer 是否存在。
"""
import os
import struct
import sys

MAGIC = b'UNCOMPRESSED_IMG'
PAGE = 4096


def fdt_segments(blob):
    segs, i = [], 0
    while True:
        i = blob.find(b'\xd0\x0d\xfe\xed', i)
        if i < 0:
            return segs
        segs.append(struct.unpack('>I', blob[i + 4:i + 8])[0])
        i += segs[-1] if segs[-1] else 4


def inspect(path):
    d = open(path, 'rb').read()
    ks, ka, rs, ra, ss, sa, ta, ps, hv, osv = struct.unpack('<10I', d[8:48])
    name = d[0x30:0x40].split(b'\0')[0]
    cmdline = d[0x40:0x240].split(b'\0')[0].decode(errors='replace')
    print(f'\n== {path}  ({os.path.getsize(path) / 2**20:.2f} MiB)')
    print(f'   hdr: magic={d[:8]} ks={ks} kernel_addr=0x{ka:x} rs={rs} '
          f'ra=0x{ra:x} page={ps} hdrver={hv} osver=0x{osv:x} name={name}')
    print(f'   cmdline({len(cmdline)}): {cmdline}')

    field = d[ps:ps + ks]
    if field[:16] != MAGIC:
        print(f'   [!] 字段头不是 UNCOMPRESSED_IMG: {field[:16]!r}')
        return
    declared = struct.unpack('<I', field[16:20])[0]
    body = field[20:]
    img = body[:declared]
    tail = body[declared:]
    mis = '一致' if declared + 20 == ks or tail else '不一致'
    print(f'   field: declared={declared}  Image={len(img)}  '
          f'DTB 表={len(tail)}  (declared+20={declared + 20} vs ks={ks} → {mis})')
    if img[:4]:
        print(f'   Image: code0=0x{struct.unpack("<I", img[0:4])[0]:x} '
              f'text_off=0x{struct.unpack("<Q", img[8:16])[0]:x} '
              f'image_size={struct.unpack("<Q", img[16:24])[0]} '
              f'flags=0x{struct.unpack("<Q", img[24:32])[0]:x} '
              f'magic={img[56:60]}')
    segs = fdt_segments(tail)
    print(f'   DTB: {len(segs)} 段  段长={segs}  合计={sum(segs)}  '
          f'rtic-id 段={"有" if b"rtic-id" in tail else "无"}')
    end = ps + ks
    print(f'   AVB footer: {"有" if b"AVBf" in d[end:] else "无"}   '
          f'字段后非零字节={sum(1 for b in d[end:] if b)}')


if __name__ == '__main__':
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    for p in sys.argv[1:]:
        inspect(p)
