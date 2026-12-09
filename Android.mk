# Depth-2 shim: AOSP only auto-includes device/*/*/Android.mk,
# so pull in the common tree's nested makefiles here.
include device/samsung/sm8150-common/rootdir/Android.mk

# v136: native Make prebuilts for the vendor blobs that used to be injected by
# fix_vendor_mountpoints.sh (stock libs, firmware, gatekeeper, rild, display
# allocator, mount-point placeholders).
include device/samsung/sm8150-common/vendor_native_prebuilts.mk

# Stock HIDL interface libraries the prebuilt vendor HALs DT_NEEDED are now
# declared as Soong prebuilts in device/samsung/sm8150-common/Android.bp
# (samsung_vblob_*). The Make prebuilts in vendor_hidl_prebuilts.mk are kept
# for reference but must not be included: Make module rules exist even when
# the module is not in PRODUCT_PACKAGES and would conflict with the Soong
# prebuilts that install the same paths (both 32- and 64-bit).
