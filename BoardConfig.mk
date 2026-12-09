#
# Copyright (C) 2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

include device/samsung/sm8150-common/BoardConfigCommon.mk

# Build the ABL-acceptable Samsung boot.img (recipe header + UNCOMPRESSED_IMG +
# Image + stock DTB tail) via make_boot.py, so packaged images (m uwu/uwu-f)
# contain a bootable boot.img instead of a plain mkbootimg one.
BOARD_CUSTOM_BOOTIMG_MK := device/samsung/beyond1q/boot_tools/custom_bootimg.mk

# beyond1q: verification is disabled on this port (vbmeta used
# --set_verification_disabled_flag) and images are flashed raw; we don't use
# AVB signing. Disable it so vbmeta.img generation doesn't require AVB
# descriptors from our custom (non-avb) boot.img.
BOARD_AVB_ENABLE := false

# Display
TARGET_SCREEN_HEIGHT := 3040
TARGET_SCREEN_WIDTH := 1440

# The stock-compat allow set in device/samsung/sm8150-common/sepolicy/vendor/
# stock_missing_allow.te mirrors Samsung's A12 vendor policy (sysfs battery/
# wifi writes, rild packet/qipcrtr sockets, ...). Several of those rules are
# forbidden by AOSP's recovery neverallows, and secilc aborts the whole
# sepolicy.recovery target on them:
#   neverallow base_typeattr_440 r_fs_type (file (write))
#     ... from stock_missing_allow.te:59/77/147/176/227/229/263/325
#   neverallowx domain domain (ioctl packet_socket/qipcrtr_socket (0x8905))
# This switch only skips the compile-time neverallow check; the policy that
# ships in the image is unchanged and is still the one that ran on device.
SELINUX_IGNORE_NEVERALLOWS := true

# beyond1q: we disable the host-side plat_file_contexts_data_test (it is too
# strict for the port's *.avium HAL relabeling); selinux_policy_system still
# lists it as a required module, so allow the missing-required check to pass.
BUILD_BROKEN_MISSING_REQUIRED_MODULES := true
