# beyond1q（SM-G9730 / SM8150）可启动内核镜像配方

> 记录时间：2026-10-28 ｜ 状态：**ABL 层已打通，内核与 Android init 可运行；阻塞点已下移到用户态 TEE**
> 所有结论均有设备实测证据，证据文件见 `evidence/`。

---

## 一、结论先行

能通过三星 ABL 接纳、并让内核真正执行的**唯一已验证配方**：

```
recipe 头（header_version=1, ramdisk_size=0, ramdisk_addr=0, osver=0x18000173）
  + UNCOMPRESSED_IMG(16B) + u32LE(Image 实体长度) + arm64 Image
  + stock 的 3 段 DTB 表（997113 B，末段 173 B 含 qcom,rtic-id）
```

即：**ABL 的接纳判据是 boot 字段尾部那张 DTB 表，而不是内嵌 ramdisk 的有无。**

产物：`artifacts/boot_fixed4_working.img`（md5 `3e489601910fef9d7356bc9975d6faec`）
实测结果：ABL 放行 → 内核 `4.14.357-openela+ #27` 启动 → init 运行至 `late-fs`，日志时间轴 131.6 s。

---

## 二、A/B 矩阵（同一台设备、同一 flash 路径）

| # | 头 | 内核 Image | 尾部 DTB 表 | rs | 结果 | 判据 |
|---|---|---|---|---|---|---|
| 1 | stock | stock | stock 997113（3 段）| 0 | 原厂系统正常开机 | 历史记录 |
| 2 | recipe | 自建 | stock 997113（3 段）| 0 | `recipe_boot` 历史可用 | HANDOFF §4 |
| 3 | recipe | ROM #27 | **ROM 757773（2 段）** | 0 | **download（拒载）** | `boot_fixed3`：ABL 有 `Shutting Down UEFI Boot Services` 但**无 `Start EBS`**，无任何内核日志 |
| 4 | recipe | ROM #27 | **stock 997113（3 段）** | 0 | **ABL 放行 + 内核运行 131 s** | `boot_fixed4`：`Linux version 4.14.357-openela+ #27`，init 到 late-fs |
| 5 | recipe | ROM 内核（双包装）| — | 1489955 | download | `boot_osver_fixed`，字段被套了两层 `UNCOMPRESSED_IMG` |

第 3 与第 4 行**只差尾部 DTB 表**，Image 完全相同（47118352 B）。这是本项目最干净的一次单变量对照。

---

## 三、字段结构（逐字节）

### 3.1 头部（`ANDROID!`，page=4096）

| 偏移 | 字段 | 本机型取值 |
|---|---|---|
| 0x00 | magic | `ANDROID!` |
| 0x08 | kernel_size | 字段总长（含 16 B magic + 4 B size + Image + DTB 表）|
| 0x0c | kernel_addr | `0x8000` |
| 0x10 | ramdisk_size | **0** |
| 0x14 | ramdisk_addr | **0** |
| 0x18/0x1c | second_size/addr | 0 |
| 0x20 | tags_addr | `0x1e00000` |
| 0x24 | page_size | 4096 |
| 0x28 | header_version | 1 |
| 0x2c | os_version | `0x18000173` |
| 0x30 | name | `RILRI20B008` |
| 0x40 | cmdline[512] | 原厂串 + 可选 sec_log 取证参数（≤512 B）|

### 3.2 内核字段（Samsung `UNCOMPRESSED_IMG`）

```
[16 B]  "UNCOMPRESSED_IMG"（无 NUL 结尾）
[4  B]  u32 LE = Image 实体长度（**不含**下面的 DTB 表）
[..]    arm64 Image：code0=0x148e0000, text_offset=0x80000, image_size≈56262656, flags=0xa, magic="ARM\x64"
[..]    DTB 表：多段 FDT 顺序串联，**位于 declared 长度之外**，但计入 kernel_size
```

> 注意 `Image.image_size` ≈ 56 MB 大于磁盘上的 47 MB（差额是 BSS），属正常；ABL 用的是 declared 长度。

### 3.3 DTB 表差异（本次唯一变量）

| 来源 | 段数 | 各段长度 | 合计 | rtic-id |
|---|---|---|---|---|
| stock / recipe | 3 | 499609 / 497331 / **173** | 997113 | 有 |
| ROM 构建（`out/.../kernel`）| 2 | 377782 / 379991 | 757773 | **无** |

### 3.4 两个必须避开的构建坑

1. **`size_append` ASCII 化**：构建系统把长度写成 `\020\370\316\002` 这 16 个 ASCII 字符，导致 `out/.../kernel` 带 32 B 坏前缀（16 B magic + 16 B 文本），此文件直接当内核负载用必然失败。`make_boot.py` 会自动剥离并重写二进制长度。
2. **重复包装**：`post_boot_repack.py` 会对已带 `UNCOMPRESSED_IMG` 前缀的负载再包一层，产出双层字段（`boot_osver_fixed` 即此缺陷）。

---

## 四、判据：怎么区分三种失败

抓 `adb exec-out cat /proc/last_kmsg > x.txt`（**死亡后立刻抓**，TWRP 长会话会覆盖环形缓冲），然后：

```bash
grep -c "USRF : GetUserPartitionFlashed" x.txt   # ABL 周期数（每 BOOT 一次写一条）
grep -c "Exit EBS"                      x.txt   # ABL 完成交接的次数
grep -c "Linux version"                 x.txt   # 内核启动次数
```

| 现象 | 判定 |
|---|---|
| 出现 ABL 段但**无 `Exit EBS`** | ABL 拒绝交接 → 镜像结构问题（本次第 3 行即此）|
| `Exit EBS` 紧跟 `Linux version 4.14.357` | ABL 放行且内核运行 |
| 有内核日志但无 `init:` | 内核早停（dtb/驱动）|
| 有 `init:` 但无 `boot_completed` | 用户态阻塞（本次第 4 行）|

## 五、刷写 / 重启 / 观测流程（含 TWRP 陷阱）

```bash
adb push boot.img /tmp/boot.img && adb shell md5sum /tmp/boot.img     # 双端比对
adb shell 'dd if=/tmp/boot.img of=/dev/block/by-name/boot bs=4096; sync'
adb shell 'md5sum /dev/block/by-name/boot'                            # 整分区回读比对
adb shell 'sync; echo 1 > /proc/sys/kernel/sysrq; echo b > /proc/sysrq-trigger'
```

**陷阱（实测）**

1. TWRP 3.6.2 的 `twrp reboot` 只有 `recovery|poweroff|bootloader|download|edl`，**没有 `system`**；`adb reboot` 会回到 recovery，**根本不会测试 boot 分区**。必须用 sysrq 硬重启或 Odin 刷入后自动重启。
2. `misc` BCB 全零时 ABL 仍可能进 recovery，不要以 BCB 推断引导选择。
3. 内核崩溃后默认重启目标是 recovery，容易误判为"ABL 没测试"。
4. TWRP 的 dd 不支持 `conv=`；vbmeta 分区只读，需 Odin。

## 六、复现

```bash
cd boot-repack

# 重建已验证镜像（应与 artifacts/boot_fixed4_working.img md5 完全一致）
python3 make_boot.py \
    --header   artifacts/recipe_hdr_4096.bin \
    --kernel   ../out/target/product/beyond1q/kernel \
    --dtb-tail artifacts/stock_dtb_tail_997113.bin \
    --out      /tmp/boot_new.img --sec-log --os-version 0x18000173

# 结构自检
python3 inspect_boot.py /tmp/boot_new.img
```

`make_boot.py` 内置回读校验（declared==Image 长度、payload SHA256、rs==0、DTB 段列表），不通过即报 FAIL。

## 七、当前阻塞（已下移一层，不再是内核/ABL）

`boot_fixed4` 启动后，用户态卡在 TEE 依赖链，131 s 后被 softdog（`soft_margin=100 soft_panic=1`）复位：

```
avc: denied { set } for property=vendor.sys.qseecomd.enable
     scontext=u:r:tee:s0  tcontext=u:object_r:vendor_default_prop  permissive=0
init: Service 'qseecom-service' exited with status 1        （每 5 s 循环）
init: Service 'vaultkeeper'     exited with status 255       （每 10 s 循环）
init: Service 'vendor.keymaster-4-0' exited with status 255
init: Command 'exec_start wait_for_keymaster' action=late-fs ... failed
vold(684) → "vaultkeeper: qseecomd is not ready" ×数百次
```

结构性事实：`/vendor/bin/hw` 只有 **keymaster@4.0**，**没有 KeyMint**；而 Android 16 的 vold 走 `android.security.maintenance`（KeyMint AIDL）。待办方向：

1. 给 `u:r:tee:s0` 补 `vendor_default_prop` 的 set 权限（vendor sepolicy），先让 `qseecomd` 起来；
2. 若仍 exit 1，在 `qseecomd.rc` 外包一层 `exec` 抓 stderr，区分 TZ trustlet 不匹配与配置问题；
3. 评估 KeyMint 兼容层（vendor 侧只有 km 4.0，A16 要求 KeyMint AIDL）——这是后续最大工作量。

## 八、文件清单

| 路径 | 说明 |
|---|---|
| `make_boot.py` | 构建器（自动剥离 32 B 坏前缀、重写长度、回读校验）|
| `inspect_boot.py` | 结构解析（头字段/declared/DTB 段/rtic/AVB footer）|
| `artifacts/boot_fixed4_working.img` | **已验证可放行且内核可运行**的镜像 |
| `artifacts/recipe_hdr_4096.bin` | recipe 头（rs=0 基准）|
| `artifacts/stock_dtb_tail_997113.bin` | stock DTB 表（3 段，含 rtic-id）|
| `artifacts/rom_dtb_tail_757773.bin` | ROM 的 DTB 表（2 段，被拒载的反例）|
| `evidence/last_kmsg_f4.txt` | `boot_fixed4` 全量 last_kmsg（含内核 131 s 日志）|
| `evidence/last_kmsg_f3b.txt` | `boot_fixed3` 被拒载的 last_kmsg（ABL 无 EBS）|

## 九、OrangeFox 动态分区改造（Phase 4b，已实机验证 2027-01-02）

`make_ofox_recovery.py` 把旧 fox_12.1 OrangeFox 镜像直接改造为支持 retrofit 动态分区，无需 A15 源码重建：

```bash
python3 device/samsung/beyond1q/boot_tools/make_ofox_recovery.py \
    --template /path/to/orangeFoxrecovery.img \
    --kernel   out/target/product/beyond1q/obj/KERNEL_OBJ/arch/arm64/boot/Image \
    --dtb-tail device/samsung/beyond1q/boot_tools/artifacts/stock_dtb_tail_997113.bin \
    --out      of_recovery_dynpart.img
```

- 配置模板：`ofox_recovery.fstab`（`system /system erofs ro wait,logical`、`vendor /vendor erofs ro wait,logical`）、`ofox_twrp.flags`（`/system`、`/vendor` 用裸名 + erofs）。
- 实测（镜像 md5 `7b3f57203d6c95442a18b7989780b89d`，内核 `#19`）：OrangeFox R12 启动后 `twrp.super.symlinks_created=true`，`/dev/block/mapper/{system,vendor}` → `dm-0/dm-1`，`/system_root` 2820MB、`/vendor` 751MB 均为 erofs，`/super` 备份项 5255MB 自动出现。
- 刷写注意：fastbootd 里 `fastboot reboot recovery` 不会冷启动新 recovery，需回系统后 `adb reboot recovery`；退出用 `setprop sys.powerctl "reboot,userrequested"`。
