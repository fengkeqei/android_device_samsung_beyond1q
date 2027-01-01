#
# Copyright (C) 2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

## uwuAOSP 16.2 base: product name custom_beyond1q; AVIUM_* variables from
## the uwuAOSP tree are dropped here (vendor/uwu does not exist on uwu).

## Inherit from generic products, most specific first
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

## Product API level
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_p.mk)

## Disable UFFD GC: kernel 4.14 has no CONFIG_USERFAULTFD, and building the
## platform boot image with --runtime-arg -Xgc:CMC records concurrent-copying
## =false while the (apex) runtime defaults to CC -> zygote aborts on
## "read barrier state mismatch". Let dex2oat use the runtime default (CC).
PRODUCT_ENABLE_UFFD_GC := false

## Inherit from beyond1q device
$(call inherit-product, device/samsung/beyond1q/device.mk)

## Inherit from sm8150-common
$(call inherit-product, device/samsung/sm8150-common/common.mk)

## AOSP base instead of vendor/lineage.
##
## vendor/lineage/config/common_full_phone.mk pulls the whole LineageOS product
## stack: backuptool, LineageSettingsProvider, lineage-sdk, Aperture, Etar,
## Twelve, AudioFX, Profiles, Camelot, Backgrounds, Glimpse, and the Lineage
## audio/font sets -- plus it sets PRODUCT_BRAND=LineageOS and enables
## LINEAGE_BUILD-gated packages. None of that is wanted on a plain-AOSP port,
## and several of those modules are either absent from this uwuAOSP tree or
## would re-introduce the lineageos.permission.* privapp allowlist problem.
##
## What a phone product actually needs from that chain, kept explicitly:
##   - telephony stack          -> aosp_base_telephony.mk
##   - AOSP launcher/fonts/IME  -> aosp_base.mk + AOSP defaults (see below)
##   - ro.config.* sound props  -> set below (framework defaults otherwise)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

## Lineage's common chain set these; keep the behaviour without the vendor tree.
## NOTE: ro.config.notification_sound / ro.config.alarm_alert are deliberately
## NOT set here. vendor/pixel/sounds/products/sounds.mk (pulled in through
## vendor/custom/config/common.mk -> config/pixel.mk) already assigns them
## (Eureka.ogg / Fresh_start.ogg) together with the matching sound files, and
## soong's product-build.prop rejects a second assignment with
##   error: found duplicate sysprop assignments
PRODUCT_PRODUCT_PROPERTIES += \
    ro.support_one_handed_mode?=true \
    persist.sys.strictmode.disable=true

## ADB auth: Lineage's common.mk set ro.adb.secure=1 + non-debuggable userdebug.
## Keep HARDENED_DEBUGGABLE=0 default (i.e. debuggable userdebug) so `adb root`
## still works for bring-up; this is the behaviour we were getting anyway.
##
## Launcher3QuickStep is deliberately NOT installed (v7). Pixel Launcher
## (NexusLauncherRelease, from vendor/custom's config/pixel.mk) is the only HOME
## activity. Having both was the actual cause of the launcher crash loop: the
## build that booted fine shipped NexusLauncherRelease alone, and the build that
## produced 709 NexusLauncher crashes had both, with Launcher3QuickStep's
## quickstep process competing for the recents/taskbar surface. One launcher,
## one quickstep, no fight.

## Release signing: private keys under vendor/lineage-priv/keys/. This makes
## DEFAULT_SYSTEM_DEV_CERTIFICATE start with vendor/lineage-priv/ => BUILD_KEYS
## becomes release-keys, and soong's DefaultAppCertificateDir becomes that dir,
## so platform/shared/media/networkstack/... resolve to our generated keys.
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/lineage-priv/keys/releasekey

## Build fingerprint: mimic the official SM-G9730 build format (official
## brand/product/device = samsung/beyond1qltezc/beyond1q) but with OUR real
## version/build id and a clean date incremental (not the stock G9730ZCU8HZE1
## string, and no stale eng.dev). Drives ro.build.fingerprint and every
## ro.<partition>.build.fingerprint via BUILD_FINGERPRINT.
BUILD_FINGERPRINT := samsung/beyond1qltezc/beyond1q:16/BP4A.251205.006/20261207:user/release-keys

## Keep the vendor partition fingerprint identical to the system one. The
## vendor build.prop otherwise keeps a stale custom_beyond1q/eng.dev value
## (its soong build_prop rule does not always re-run on a fingerprint change).
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.build.fingerprint=samsung/beyond1qltezc/beyond1q:16/BP4A.251205.006/20261207:user/release-keys

## Device identifier, this must come after all inclusions
PRODUCT_NAME := custom_beyond1q
PRODUCT_DEVICE := beyond1q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G9730
PRODUCT_MANUFACTURER := samsung

## Present the device to Play as the real Samsung SM-G9730 product
## (beyond1qltezc) instead of the custom product name. Play keys app
## availability on Build.PRODUCT (ro.product.name); a non-catalogue name like
## custom_beyond1q yields "UNAVAILABLE_DEVICE_HARDWARE" for a whole batch of
## Google apps (Chrome, Photos, Maps, Dialer, ...). TARGET_PRODUCT / build paths
## stay custom_beyond1q; only the reported identity changes.
PRODUCT_SYSTEM_NAME := beyond1qltezc

## Make the generic ro.product.* aliases (Build.PRODUCT / Build.DEVICE /
## Build.MODEL / Build.BRAND, which Play keys on) resolve from the system
## partition, where the identity above is the real SM-G9730 one. Without this
## init derives them from the product/vendor partitions (= TARGET_PRODUCT
## custom_beyond1q), leaving Build.PRODUCT a name Play's catalogue doesn't know.
PRODUCT_SYSTEM_PROPERTIES += ro.product.property_source_order=system

## ro.opengles.version is normally propagated vendor.opengles.version ->
## ro.opengles.version by init.qcom.early_boot.sh, but that vendor chain does
## not run in this port, leaving it empty and vendor.opengles.version empty.
## Play derives the glEsVersion device feature from ro.opengles.version; an
## empty value makes every GPU app (Chrome/Photos/Maps/...) report
## UNAVAILABLE_DEVICE_HARDWARE -> "incompatible". Adreno 640 = GLES 3.2 =
## 0x00030002 = 196610 (matches stock SM-G9730).
PRODUCT_SYSTEM_PROPERTIES += ro.opengles.version=196610

## beyond1q: advertise SurfaceFlinger background-blur support. SF reads
## ro.surface_flinger.supports_background_blur (default 0) at startup; without
## it CrossWindowBlurListeners.CROSS_WINDOW_BLUR_SUPPORTED is false and all
## cross-window blurs (Launcher app-launch/all-apps/overview, shade) are off.
## Adreno 640 + AOSP RenderEngine (Kawase) can render these fine.
PRODUCT_SYSTEM_PROPERTIES += ro.surface_flinger.supports_background_blur=1

## beyond1q: allow the WM Shell "hide display cutout" feature to shrink the app
## DisplayArea around the punch-hole (config_hideDisplayCutoutWithDisplayArea).
PRODUCT_SYSTEM_PROPERTIES += ro.support_hide_display_cutout=true

## SoC identification. ro.board.platform is set by BoardConfig (msmnile);
## ro.soc.* is what Settings > About phone reads (Build.SOC_MODEL /
## Build.SOC_MANUFACTURER). SM8150 = Snapdragon 855 (Exynos-less SM-G9730).
##
## Do NOT add ro.soc.model.name here: PRODUCT_PRODUCT_PROPERTIES is word-split
## by Kati, so a value with a space ("Snapdragon 855") lands as
##   ro.soc.model.name=Snapdragon
##   855
## i.e. a truncated prop plus a bogus key-less line. The marketing name goes
## through ro.uwu.soc.model instead (see UWU_SETTINGS_SOC_MODEL_NAME below),
## which gen_build_prop.py writes verbatim.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.soc.manufacturer=Qualcomm \
    ro.soc.model=SM8150

## Maintainer attribution kept in-tree as a comment (uwu has no ro.uwu.*
## prop pipeline): uwuAOSP 16.2 -> uwuAOSP 16.2 port by Fengkewei.

## OTA/recovery assert list. Stock firmware (and OrangeFox, which reads the
## device tree) identifies this model as beyond1qlte / beyond1qltezc, while the
## Lineage-style tree uses beyond1q; accept all so recovery-side flashes pass.
TARGET_OTA_ASSERT_DEVICE := beyond1q,beyond1qlte,beyond1qltezc,beyond1qltechn

## Boot animation
TARGET_BOOTANIMATION_HALF_RES := true
TARGET_SCREEN_HEIGHT := 3040
TARGET_SCREEN_WIDTH := 1440

## uwuAOSP customisation layer.
##
## vendor/custom/config/common.mk carries everything that makes this uwuaosp
## rather than plain AOSP: the PixelOS boot animation (bootanimation_pixelos,
## picked by resolution via soong_config_set vendor_custom,bootanimation_res),
## the charger animation, the Settings extension that the top-level Settings
## tile links to (org.uwuaosp.settingsext.SettingsExtActivity -- the "uwuAOSP
## plus" entry), uwuClock / uwuAICore / uwuPrism / CatShare / LyricFetchExt /
## MomentArc / uwuSense (ex ParanoidSense) / TouchGestures, the Framework/Settings/NTP/captive
## RRO overlays, and -- through config/pixel.mk -- WITH_GMS plus the Pixel
## clocks/GSans/sounds/themepicker prebuilts.
##
## It also pulls config/ota.mk (Updater + privapp-permissions-custom.xml) and
## config/version.mk (CUSTOM_VERSION -> ro.custom.version=uwuAOSP_..., which
## Settings > About phone shows and which AboutPhoneHeaderController reads back
## from org.uwuaosp.version).
##
## Nothing in this tree ever inherited it: the previous revision of this file
## dropped the whole vendor/lineage chain and only re-added the AOSP telephony
## base, so all of the above was silently absent from the build. Symptoms were
## no boot animation, no "uwuAOSP plus" entry in Settings (the preference jumps
## to a package that was never installed), zero RRO packages on the device, and
## a plain-AOSP look. Inherited here, after TARGET_SCREEN_WIDTH / _HEIGHT are
## set, because the boot animation resolution is baked at soong-config time.
##
## TARGET_DISABLE_EPPE must be set first: common.mk otherwise runs
## enforce-product-packages-exist-internal over `product_manifest.xml rild
## Calendar android.hidl.memory@1.0-impl.vendor vndk_apex_snapshot_package`,
## and this port deliberately filters `rild` out of PRODUCT_PACKAGES below (the
## Samsung blob is used instead), so the check would abort the build. EPPE only
## validates package names in a whitelist; nothing here needs it.
TARGET_DISABLE_EPPE := true
$(call inherit-product, vendor/custom/config/common.mk)

## ThemePicker (the "Wallpaper & style" editor).
##
## AOSP ships this from build/make/target/product/aosp_product.mk, which this
## port does not inherit -- it uses aosp_base_telephony.mk (full_base_telephony
## + `messaging`) instead, so the ThemePicker package was never in the image.
## packages/apps/ThemePicker installs as com.android.wallpaper and provides
## com.android.customization.picker.CustomizationPickerActivity, the activity
## Settings launches for Wallpaper & style.
##
## Why the first attempt (v5/v6) hung on the boot animation with no adb:
## packages/apps/ThemePicker/Android.bp sets `optimize: { enabled: false }` on
## ThemePicker_defaults, so no R8 runs and the APK keeps five raw dex files
## (classes.dex .. classes5.dex, ~44 MB of dex inside a 49 MB APK). Because the
## package was only listed in PRODUCT_PACKAGES it got no usable prebuilt odex
## either -- the shipped ThemePicker.odex is 295 KB. On first boot the device
## then has to dex2oat all five dex files, which takes minutes with the screen
## stuck on the boot animation and adbd not yet up, so the device looks dead.
## The build right before it (v3) had no ThemePicker and booted normally, which
## is what made this look like a broken APK rather than a missing AOT compile.
## The minSdk=36 / targetSdk=30 pair is normal for an AOSP app built against a
## newer platform with a legacy target.
##
## Adding it to PRODUCT_DEXPREOPT_SPEED_APPS compiles it with `speed` at build
## time, the same treatment Launcher3QuickStep already gets (its odex is 33 MB).
##
## v10: R8 is now enabled for this module in packages/apps/ThemePicker/Android.bp
## (upstream ships `optimize: { enabled: false }`), which is the real fix -- the
## 49 MB five-dex APK was the problem, not ThemePicker itself. Re-enabled
## together with PRODUCT_DEXPREOPT_SPEED_APPS so a prebuilt odex exists and the
## device never has to dex2oat it on first boot.
PRODUCT_PACKAGES += \
    ThemePicker

PRODUCT_DEXPREOPT_SPEED_APPS += \
    ThemePicker

## Stock SamsungCamera (the original camera app from the Android 12 firmware).
##
## It is a prebuilt: the stock APK carries one extra dex (classes4.dex) with the
## com.samsung.android.* framework shims it needs, and is re-signed with the
## platform key. See stock_camera/stock_camera.mk for what is copied and why.
$(call inherit-product, device/samsung/beyond1q/stock_camera/stock_camera.mk)

## Prefer Samsung vendor binaries over AOSP sources for these
PRODUCT_PACKAGES := $(filter-out rild,$(PRODUCT_PACKAGES))

## beyond1q port (Round 50): Broadcom BCM4375 (not BOARD_HAVE_BLUETOOTH_QCOM), so the
## qcom bt-system-opensource-product.mk profile property block does not apply. Without
## these, BluetoothProperties.isProfile*Enabled().orElse(false) disables every classic
## profile (A2DP/AVRCP/HFP/...) -> paired headsets unusable.
PRODUCT_PRODUCT_PROPERTIES += \
    bluetooth.profile.a2dp.source.enabled=true \
    bluetooth.profile.avrcp.target.enabled=true \
    bluetooth.profile.avrcp.controller.enabled=true \
    bluetooth.profile.hfp.ag.enabled=true \
    bluetooth.profile.hfp.client.enabled=true \
    bluetooth.profile.gatt.enabled=true \
    bluetooth.profile.hid.host.enabled=true \
    bluetooth.profile.hid.device.enabled=false \
    bluetooth.profile.map.server.enabled=true \
    bluetooth.profile.opp.enabled=true \
    bluetooth.profile.pan.nap.enabled=true \
    bluetooth.profile.pan.panu.enabled=true \
    bluetooth.profile.pbap.server.enabled=true \
    bluetooth.profile.bas.client.enabled=true \
    bluetooth.device_id.vendor_id=0x001D

## The allow-list is set (read-only) by vendor/lineage/config/common.mk via
## enforce-product-packages-exist-internal, so extend it there instead.
