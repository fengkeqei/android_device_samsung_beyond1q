# Beyond1q device makefile
# Face Unlock (uwuSense, rebranded from ParanoidSense/co.aospa.sense) stays
# enabled; vendor/custom/config/common.mk installs it when
# TARGET_FACE_UNLOCK_SUPPORTED is true.
$(call inherit-product, device/samsung/sm8150-common/device.mk)

# bcmdhd PCIe runtime PM fix (Round 60): BCM4375 D3 resume skips RX ring
# buffers -> RX throughput collapses (~3-5 MB/s LAN, rate stuck at low MCS).
# dhd_rpm issues the PCIE_RPM_DISABLE private ioctl; wifi_pm_fix.sh is a
# watcher service (started from beyond1q_product_bind.rc at boot_completed)
# that re-issues it every 15s since reconnects/driver reload reset idletime.
# A/B measured on same connection: RPM on 9.2 -> off 13.1 MB/s.
PRODUCT_COPY_FILES += \
    device/samsung/beyond1q/beyond1q_product_bind.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/beyond1q_product_bind.rc \
    device/samsung/beyond1q/wifi_pm_fix.sh:$(TARGET_COPY_OUT_VENDOR)/bin/wifi_pm_fix.sh

# Bixby key (gpio-keys scancode 0x2bf / 703) -> KEYCODE_ASSIST. Generic.kl has
# no mapping for 703 and AOSP has no Samsung key handler, so the key was dead.
# See device/samsung/beyond1q/gpio_keys.kl for the full explanation.
PRODUCT_COPY_FILES += \
    device/samsung/beyond1q/gpio_keys.kl:$(TARGET_COPY_OUT_SYSTEM)/usr/keylayout/gpio_keys.kl

# dhd_rpm / wl_cmd are ELF prebuilts -> declared as cc_prebuilt_binary in
# device/samsung/beyond1q/Android.bp (PRODUCT_COPY_FILES rejects ELF files).
PRODUCT_PACKAGES += \
    dhd_rpm \
    wl_cmd

# WiFi SAE disable overlay (bcmdhd FullMAC SAE broken on stock fw)
PRODUCT_PACKAGES += Beyond1qWifiOverlay

# Static framework-res overlay: punch-hole cutout declaration.
# Stock One UI leaves config_mainBuiltInDisplayCutout empty and handles the
# Infinity-O hole in its own SystemUI, so declare it ourselves. Path matches
# the LineageOS official beyond1lte tree (same panel): 203x149 px top-right.
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# lineage light HAL (AIDL v2): scales brightness dynamically against
# max_brightness read from sysfs (50000 for the S6E3FA7 panel), so the full
# range is usable (stock samsung light-service hardcoded a x100 scale, i.e.
# max 25500/50000 = 51%, and HBM via >25500 levels was unreachable).
# Panel driver auto-selects HBM command path for levels >= HBM min_lv
# (verified: level 50000 -> candela 800, hbm: 1).
# VINTF note: ONLY ONE light fragment may exist in /vendor/etc/vintf/manifest/
# - stock lights-default-sec.xml must NOT be installed alongside this (@1 vs
# @2 conflict would reject every AIDL HAL again, see Round 51). Same for init
# rc files: init parses every file in /vendor/etc/init/ regardless of
# extension (a .rc.disabled was still parsed!), so stock rc must be dropped
# from the tree entirely (done: removed from proprietary-files.txt).
PRODUCT_PACKAGES += \
    android.hardware.light-service.lineage \

# ---- SAR boot: no ramdisk in boot image (stock One UI layout) ----
# 原厂 boot 是 classic system-as-root：kernel 字段 = UNCOMPRESSED_IMG + Image + stock
# 3 段 DTB 表（997113B 含 rtic-id），ramdisk_size=0。让 AOSP 把 first-stage ramdisk
# 挪进 init_boot.img（设备无此分区，不刷），boot.img 即不含 ramdisk。
PRODUCT_BUILD_INIT_BOOT_IMAGE := true

# Retrofit dynamic partitions: system becomes a logical partition inside the
# physical system partition (super). vendor stays physical for now.
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_RETROFIT_DYNAMIC_PARTITIONS := true

# privapp allowlist for the two lineageos signature|privileged permissions that
# Settings/SystemUI request. vendor/lineage (PixelOS base) never inherits
# vendor/custom/config/common.mk, so this file -- which lives there -- was never
# installed. Without it AOSP 16's PermissionManagerService.onSystemReady() throws
# "Signature|privileged permissions not in privileged permission allowlist" and
# system_server crash-loops. Copy it in from the device tree instead.
PRODUCT_COPY_FILES += \
    vendor/custom/config/permissions/privapp-permissions-oemhw.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-oemhw.xml

# ---- OMC (Samsung operator customisation) ----
# Stock ships this tree in its own product partition (sda27), which the SAR
# layout here never mounts, so /product/omc did not exist. libsec-ril's
# Region::LoadNetworkTypeCapability() then read an empty carrier feature table
# ("len: 0/15") and collapsed every modem system-selection preference to
# UNKNOWN -- which is what masked LTE out of mode_pref and made registration
# impossible. The tree is taken verbatim from
# CSC_CHC_G9730CHC8HZE1 ... product.img (/omc).
#
# cscfeature.xml and customer_carrier_feature.json are shipped encrypted --
# libsemnativecarrierfeature.so decrypts them with CHC_keystrings.dat at runtime
# -- so they are not well-formed XML and the build system's xmllint rule rejects
# them. They are stored here with an .enc suffix; omc_bringup.rc copies them
# under their real names into /data/vendor/omc/system and points the
# persist.sys.*/mdc.vendor.* properties at that writable directory.
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,device/samsung/beyond1q/omc,$(TARGET_COPY_OUT_PRODUCT)/omc)

PRODUCT_COPY_FILES += \
    device/samsung/beyond1q/omc_bringup.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/omc_bringup.rc

# ---- OMX hardware codecs ----
# The generated vendor Android.bp (from setup-makefiles.sh) has no entries for
# libstagefrighthw / libOmxCore / libOmxVenc, so the vendor image was missing
# them. Without libstagefrighthw.so in /vendor/lib the 32-bit OMX HAL
# (android.hardware.media.omx@1.0-service) enumerates zero components and the
# hardware AVC encoder never shows up in MediaCodecList -- which is why video
# recording fell back to the software C2 encoder (2560x2560 / 12 Mbps cap).
# Copy the prebuilt blobs directly; they are not buildable from source here.
PRODUCT_COPY_FILES += \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libstagefrighthw.so:$(TARGET_COPY_OUT_VENDOR)/lib/libstagefrighthw.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libOmxCore.so:$(TARGET_COPY_OUT_VENDOR)/lib/libOmxCore.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libOmxVenc.so:$(TARGET_COPY_OUT_VENDOR)/lib/libOmxVenc.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libstagefrighthw.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libstagefrighthw.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libOmxCore.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libOmxCore.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libOmxVenc.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libOmxVenc.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libplatformconfig.so:$(TARGET_COPY_OUT_VENDOR)/lib/libplatformconfig.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libc2dcolorconvert.so:$(TARGET_COPY_OUT_VENDOR)/lib/libc2dcolorconvert.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libplatformconfig.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libplatformconfig.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libc2dcolorconvert.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libc2dcolorconvert.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libOmxVdec.so:$(TARGET_COPY_OUT_VENDOR)/lib/libOmxVdec.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libOmxVdec.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libOmxVdec.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib/libarbitrarybytes.so:$(TARGET_COPY_OUT_VENDOR)/lib/libarbitrarybytes.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libarbitrarybytes.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libarbitrarybytes.so

# WeChat Soter / Alipay IFAA fingerprint payment services.
$(call inherit-product, device/samsung/beyond1q/uwu_payment/uwu_payment.mk)
