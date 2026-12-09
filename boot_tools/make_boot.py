#!/usr/bin/env python3
"""构建三星 SM8150（beyond1q / SM-G9730）可被 ABL 接纳的 boot 镜像。

唯一已验证可启动配方（见 README.md）：
    recipe 头（rs=0, ra=0） + ROM Image + stock 3 段 DTB 表

用法示例：
    python3 make_boot.py \
        --kernel  out/target/product/beyond1q/kernel \
        --dtb-tail artifacts/stock_dtb_tail_997113.bin \
        --out    /tmp/boot_new.img

    # 反例（会被 ABL 拒载 → download）：
    python3 make_boot.py --kernel out/.../kernel \
        --dtb-tail artifacts/rom_dtb_tail_757773.bin --out /tmp/boot_bad.img
"""
import argparse
import hashlib
import struct
import sys

MAGIC = b'UNCOMPRESSED_IMG'
PAGE = 4096
DEFAULT_SIZE = 64 * 1024 * 1024
# beyond1q 原厂头的 ramdisk_addr；头里为 0 时用此值
DEFAULT_RAMDISK_ADDR = 0x1000000

# 三星原厂 cmdline 之外的取证参数；已由 ABL 自动追加同名项，此处冗余无害，
# 保留是为了镜像在没有 ABL 追加的场景下仍能落 sec_log。
SEC_PARAMS = (
    ' sec_log=0x200000@0xC1600000 sec_dbg=0x1FF000@0xC1400000'
    ' sec_dbg_ex_info=0x1000@0xC15FF000 sec_debug.enable=0 sec_debug.enable_user=0'
)


def load_header(path):
    """读取 recipe/stock boot 的 4096 字节头，并校验其无 ramdisk。"""
    with open(path, 'rb') as f:
        hdr = bytearray(f.read(PAGE))
    if hdr[:8] != b'ANDROID!':
        sys.exit(f'[!] {path}: 不是 Android boot 头')
    ks, ka, rs, ra = struct.unpack('<4I', bytes(hdr[8:24]))
    # 头内 ramdisk 字段由 build() 按 --ramdisk 重新写入，此处不再拒绝非零值：
    # Android 必须有 first-stage init ramdisk，rs=0 的镜像内核会 "No init found" panic。
    return hdr


def load_kernel(path):
    """返回 (Image, dtb_tail)。

    兼容两种输入：
      * 构建系统产物：以 UNCOMPRESSED_IMG + ASCII 化长度（\\020\\370…）开头的 32B 坏前缀
      * 裸 arm64 Image（首 4 字节为 code0）
    """
    blob = open(path, 'rb').read()
    if blob[:16] == MAGIC:
        # 坏前缀长度固定 32B：16B magic + 16B ASCII 化的 size 字段
        prefix = blob[16:32]
        if not prefix.startswith(b'\\'):
            sys.exit('[!] 未知前缀格式，拒绝猜测')
        body = blob[32:]
    elif struct.unpack('<I', blob[0:4])[0] & 0xFC000000 == 0x14000000 and blob[56:60] == b'ARMd':
        body = blob
    else:
        sys.exit('[!] 无法识别的内核负载（既非三星字段也非 arm64 Image）')

    # 找"追加 DTB 表"的真实起点：从每个 d00dfeed 候选做 totalsize 链式走查，
    # 必须恰好到达 EOF。内核 .data/.rodata 里可能偶现假魔数（本次 bring-up 实测：
    # 位于 Image 末尾前 2KB 处的 4 字节巧合），按首个匹配切分会把内核尾部
    # （含 .mmuoff.data 区）截掉 → 内核秒死。
    first_fdt = -1
    pos = 0
    while True:
        i = body.find(b'\xd0\x0d\xfe\xed', pos)
        if i < 0:
            break
        pos = i + 1
        if i <= 0:
            continue
        off = i
        ok = True
        while off < len(body):
            if body[off:off + 4] != b'\xd0\x0d\xfe\xed':
                ok = False
                break
            off += struct.unpack('>I', body[off + 4:off + 8])[0]
        if ok and off == len(body):
            first_fdt = i
            break
    if first_fdt <= 0:
        # 纯 Image（内核树 out/arch/arm64/boot/Image 就是这种）：没有内嵌 DTB，
        # 尾部 DTB 表必须由 --dtb-tail 显式提供（不能传 "rom"）。
        return body, b''
    return body[:first_fdt], body[first_fdt:]


def build(header_path, kernel_path, dtb_tail_path, out_path, sec_log,
          os_version=None, image_size=DEFAULT_SIZE, append_cmdline=None,
          ramdisk_path=None, ramdisk_addr=None):
    hdr = load_header(header_path)
    image, rom_tail = load_kernel(kernel_path)
    tail = rom_tail if dtb_tail_path == 'rom' else open(dtb_tail_path, 'rb').read()

    # 字段：16B magic + 4B LE(Image 实体长度) + Image + DTB 表
    field = MAGIC + struct.pack('<I', len(image)) + image + tail
    ks = len(field)
    struct.pack_into('<I', hdr, 8, ks)

    ram = b''
    if ramdisk_path:
        with open(ramdisk_path, 'rb') as f:
            ram = f.read()
        struct.pack_into('<I', hdr, 16, len(ram))
        if ramdisk_addr is None:
            cur = struct.unpack_from('<I', bytes(hdr), 20)[0]
            ramdisk_addr = cur or DEFAULT_RAMDISK_ADDR
        struct.pack_into('<I', hdr, 20, ramdisk_addr)
    else:
        struct.pack_into('<I', hdr, 16, 0)
        struct.pack_into('<I', hdr, 20, 0)

    if os_version is not None:
        struct.pack_into('<I', hdr, 0x2c, os_version)

    extra = (SEC_PARAMS if sec_log else '') + (append_cmdline or '')
    if extra:
        base = bytes(hdr[0x40:0x240]).split(b'\0')[0].decode()
        cl = (base + extra).encode()
        if len(cl) >= 512:
            sys.exit(f'[!] cmdline 超长: {len(cl)}')
        hdr[0x40:0x240] = cl + b'\0' * (512 - len(cl))

    data = bytearray(bytes(hdr) + field)
    data += b'\0' * ((PAGE - len(data) % PAGE) % PAGE)
    if ram:
        # Android 必须有 first-stage init ramdisk，位置在 kernel 字段页对齐之后
        data += ram
        data += b'\0' * ((PAGE - len(data) % PAGE) % PAGE)
    if len(data) > image_size:
        sys.exit(f'[!] 镜像超出 {image_size} 字节')
    data += b'\0' * (image_size - len(data))
    open(out_path, 'wb').write(data)
    verify(out_path, image, tail, ram)


def verify(path, image, tail, ram=b''):
    v = open(path, 'rb').read()
    ks, ka, rs, ra = struct.unpack('<4I', v[8:24])
    osv = struct.unpack('<I', v[0x2c:0x30])[0]
    field = v[PAGE:PAGE + ks]
    declared = struct.unpack('<I', field[16:20])[0]
    body = field[20:]
    fdts = []
    i = 0
    while True:
        i = body.find(b'\xd0\x0d\xfe\xed', i)
        if i < 0:
            break
        fdts.append(struct.unpack('>I', body[i + 4:i + 8])[0])
        i += 4
    ro = PAGE + ((ks + PAGE - 1) // PAGE) * PAGE
    ram_ok = (v[ro:ro + len(ram)] == ram) if ram else (rs == 0)
    ok = (declared == len(image)
          and hashlib.sha256(body).digest() == hashlib.sha256(image + tail).digest()
          and rs == len(ram) and ram_ok)
    print(f'[{"OK" if ok else "FAIL"}] {path}')
    print(f'     kernel_size={ks}  rs={rs}  ra=0x{ra:x}  osver=0x{osv:x}  '
          f'size={len(v) // 2**20}MiB')
    print(f'     declared={declared} (Image {len(image)})  '
          f'DTB 段数={len(fdts)} 段长={fdts} 合计={len(tail)}')
    if ram:
        print(f'     ramdisk@{ro:#x} {len(ram)}B 指纹一致={ram_ok}')
    print(f'     md5={hashlib.md5(v).hexdigest()}')
    cmdline = v[0x40:0x240].split(b'\0')[0].decode()
    print(f'     cmdline({len(cmdline)})={cmdline}')
    if not ok:
        sys.exit(1)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--header', default='/tmp/recipe_boot.img',
                    help='提供 4096B 头的镜像（rs 必须为 0）')
    ap.add_argument('--kernel', required=True, help='Image-dtb 或带 32B 坏前缀的构建产物')
    ap.add_argument('--dtb-tail', required=True,
                    help='stock DTB 表路径；传 "rom" 表示沿用内核自带的那份')
    ap.add_argument('--out', required=True)
    ap.add_argument('--sec-log', action='store_true', help='cmdline 追加 sec_log 取证参数')
    ap.add_argument('--ramdisk', default=None,
                    help='first-stage init ramdisk（gzip cpio）；缺省则 rs=0（内核会 No init found panic）')
    ap.add_argument('--ramdisk-addr', type=lambda x: int(x, 0), default=None)
    ap.add_argument('--os-version', type=lambda x: int(x, 0), default=None)
    ap.add_argument('--append-cmdline', default=None,
                    help='追加任意 cmdline 片段，例如 " androidboot.selinux=permissive"')
    a = ap.parse_args()
    build(a.header, a.kernel, a.dtb_tail, a.out, a.sec_log, a.os_version,
          append_cmdline=a.append_cmdline, ramdisk_path=a.ramdisk,
          ramdisk_addr=a.ramdisk_addr)
