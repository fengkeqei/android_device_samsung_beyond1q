#
# beyond1q: stock SamsungCamera port (the Samsung Android 12 app on AOSP 16).
#
# Extracted from the SM-G9730 CHC Android 12 firmware
# (SAMFW.COM_SM-G9730_CHC_G9730ZCU8HZE1_fac). The APK keeps the stock
# classes.dex..classes3.dex untouched, gets one appended dex (classes4.dex) with
# the com.samsung.android.* shims the app expects from Samsung's framework.jar,
# and is re-signed with the platform key. All Samsung additions to the AOSP
# framework classes (semIsProductDev, semRequestAccessibilityFocus, the nested
# VibrationEffect.SemMagnitudeType, semPriority, ...) live in frameworks/base
# instead, because those members cannot be provided from the app's own dex.
#
# semextendedformat.jar / secimaging.jar are Samsung shared-library jars; both
# are self-contained (no external com.samsung class references), so they supply
# the real SEFH metadata and secimaging APIs instead of stubs.
#
# The native libs are the app's declared uses-native-library entries that exist
# on this model's stock system partition, plus the transitive Samsung-side
# dependencies those libs carry (Beauty/FaceRestoration/Portrait/Apex chains).
#
# The APK itself is a presigned android_app_import module (see Android.bp in
# this directory); only its data files are copied here.
PRODUCT_PACKAGES += \
    SamsungCamera \
    FilterProvider \
    libcamshim \
    libexifa.camera.samsung \
    libjpega.camera.samsung

PRODUCT_COPY_FILES += \
    device/samsung/beyond1q/stock_camera/framework/semextendedformat.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/semextendedformat.jar \
    device/samsung/beyond1q/stock_camera/framework/secimaging.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/secimaging.jar \
    device/samsung/beyond1q/stock_camera/permissions/semextendedformat.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/semextendedformat.xml \
    device/samsung/beyond1q/stock_camera/permissions/secimaging.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/secimaging.xml \
    device/samsung/beyond1q/stock_camera/permissions/privapp-permissions-com.sec.android.app.camera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-com.sec.android.app.camera.xml \
    device/samsung/beyond1q/stock_camera/lib64/libAIQSolution_MPI.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libAIQSolution_MPI.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libBeauty_v4.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libBeauty_v4.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libBestComposition.polarr.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libBestComposition.polarr.so \
    device/samsung/beyond1q/stock_camera/lib64/libDocRectifyWrapper.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libDocRectifyWrapper.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libEventDetector.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libEventDetector.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libEventFinder.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libEventFinder.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libFacePreProcessing.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFacePreProcessing.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libFaceRestoration.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFaceRestoration.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libFace_Landmark_API.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFace_Landmark_API.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libFacialBasedSelfieCorrection.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFacialBasedSelfieCorrection.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libFeature.polarr.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFeature.polarr.so \
    device/samsung/beyond1q/stock_camera/lib64/libFood.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFood.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libFoodDetector.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libFoodDetector.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libHprFace_GAE_api.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libHprFace_GAE_api.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libHpr_RecGAE_cvFeature_v1.0.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libHpr_RecGAE_cvFeature_v1.0.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libMyFilter.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libMyFilter.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libMyFilterPlugin.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libMyFilterPlugin.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libOpenCv.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libOpenCv.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libPortraitDistortionCorrection.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libPortraitDistortionCorrection.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libPortraitDistortionCorrectionCali.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libPortraitDistortionCorrectionCali.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libPortraitSolution.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libPortraitSolution.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libRectify.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libRectify.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libSceneDetector_v1.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libSceneDetector_v1.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libSmartScan.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libSmartScan.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libSribStarEffect.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libSribStarEffect.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libTracking.polarr.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libTracking.polarr.so \
    device/samsung/beyond1q/stock_camera/lib64/libUltraWideDistortionCorrection.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libUltraWideDistortionCorrection.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libagifencoder.quram.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libagifencoder.quram.so \
    device/samsung/beyond1q/stock_camera/lib64/libamex.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libamex.so \
    device/samsung/beyond1q/stock_camera/lib64/libapex_client.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libapex_client.so \
    device/samsung/beyond1q/stock_camera/lib64/libapex_cmn.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libapex_cmn.so \
    device/samsung/beyond1q/stock_camera/lib64/libapex_intf.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libapex_intf.so \
    device/samsung/beyond1q/stock_camera/lib64/libapex_jni.media.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libapex_jni.media.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libapex_utils.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libapex_utils.so \
    device/samsung/beyond1q/stock_camera/lib64/libSEF.quram.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libSEF.quram.so \
    device/samsung/beyond1q/stock_camera/lib64/libapex_audio_compat.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libapex_audio_compat.so \
    device/samsung/beyond1q/stock_camera/lib64/libbeautyshot.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libbeautyshot.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libcore2nativeutil.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libcore2nativeutil.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libfacialrestoration.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libfacialrestoration.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libheifcapture.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libheifcapture.so \
    device/samsung/beyond1q/stock_camera/lib64/libhigh_dynamic_range.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libhigh_dynamic_range.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libhigh_res.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libhigh_res.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libimage_enhancement.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libimage_enhancement.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libimagecodec.quram.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libimagecodec.quram.so \
    device/samsung/beyond1q/stock_camera/lib64/libjpegsq.media.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libjpegsq.media.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/liblow_light_hdr.arcsoft.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/liblow_light_hdr.arcsoft.so \
    device/samsung/beyond1q/stock_camera/lib64/libmpbase.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libmpbase.so \
    device/samsung/beyond1q/stock_camera/lib64/libpadm.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libpadm.so \
    device/samsung/beyond1q/stock_camera/lib64/libsavscmn.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsavscmn.so \
    device/samsung/beyond1q/stock_camera/lib64/libsecimaging_pdk.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsecimaging_pdk.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libsnap_hidl.snap.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsnap_hidl.snap.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libsrib_CNNInterface.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsrib_CNNInterface.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libsrib_humanaware_engine.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsrib_humanaware_engine.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/libtflite2.myfilters.camera.samsung.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libtflite2.myfilters.camera.samsung.so \
    device/samsung/beyond1q/stock_camera/lib64/vendor.samsung.hardware.camera.device@5.0.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/vendor.samsung.hardware.camera.device@5.0.so

# The vendor camera provider implements
# vendor.samsung.hardware.camera.device@5.0::ISehCameraDeviceSession on top of
# the standard camera3 HIDL session. cameraserver injects the Samsung Unihal
# parameters through BpHwSehCameraDeviceSession::_hidl_sehSetParameters; its
# linker namespace cannot dlopen the /vendor copy, so a second copy of the
# interface stub library lives on /system (all its DT_NEEDED entries are system
# libraries already).

# SamsungCamera's feature tables are NOT inside the APK: FeatureLoader reads
# /system/cameradata/camera-feature*.xml (hardcoded FEATURE_XML_DIR) and builds
# every shooting-mode map from it. Without the directory the maps are empty, the
# PHOTO mode is considered unsupported and the app dies in
# ShootingModeProviderImpl.getInitialShootingMode ->
# CameraShootingMode.getCommandId(0) with
#   IllegalArgumentException: There is no command id corresponding to the
#   shooting mode id : 0
# Copied verbatim from the stock system image (feature XMLs, preloaded filters,
# portrait/singletake data, masking shapes).
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,device/samsung/beyond1q/stock_camera/cameradata,$(TARGET_COPY_OUT_SYSTEM)/cameradata)

# Stock floating-feature table. SemFloatingFeature (the shim in classes4.dex)
# parses this file for every Samsung capability query; SamsungCamera reads the
# physical camera ids from SEC_FLOATING_FEATURE_CAMERA_CONFIG_CAMID_* here
# (WIDE=0, UW=2, TELE=4, ...). Without the file those ids resolve to nothing and
# camera setup fails after the shooting-mode stage.
PRODUCT_COPY_FILES += \
    device/samsung/beyond1q/stock_camera/etc/floating_feature.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/floating_feature.xml

# Stock camera motion-photo (AQUX / Apex) helper. 32-bit apexserver and its
# libs come from the SM-G9730 Android 12 system image; libamex.so in apex32/
# is patched with `patchelf --add-needed libapex_audio_compat.so` (32-bit build
# of shim_native/apex_compat.cpp). apexserver lives in /vendor/bin (32-bit
# vendor binary: its 32-bit libs are under /vendor/lib, the stock rc path is
# /vendor/bin and the vendor sepolicy can label it). The init service is
# defined in init.beyond1q.rc but stays `disabled` until the BufferForwarder
# OOM is fixed (see apex32/README.txt).
#
# libapex_cmn.so, libapex_utils.so, libpadm.so and libsavscmn.so are already
# installed to vendor/lib by the proprietary-files.txt prebuilt modules
# (vendor/samsung/sm8150-common), so they are intentionally not copied here:
# a second PRODUCT_COPY_FILES rule for the same target aborts kati with
# "overriding commands for target .../vendor/lib/libapex_cmn.so".
PRODUCT_COPY_FILES += \
    device/samsung/beyond1q/stock_camera/apex32/apexserver:$(TARGET_COPY_OUT_VENDOR)/bin/apexserver \
    device/samsung/beyond1q/stock_camera/apex32/libamex.so:$(TARGET_COPY_OUT_VENDOR)/lib/libamex.so \
    device/samsung/beyond1q/stock_camera/apex32/libapex_audio_compat.so:$(TARGET_COPY_OUT_VENDOR)/lib/libapex_audio_compat.so \
    device/samsung/beyond1q/stock_camera/apex32/libapex_client.so:$(TARGET_COPY_OUT_VENDOR)/lib/libapex_client.so \
    device/samsung/beyond1q/stock_camera/apex32/libapex_intf.so:$(TARGET_COPY_OUT_VENDOR)/lib/libapex_intf.so \
    device/samsung/beyond1q/stock_camera/apex32/libSEF.quram.so:$(TARGET_COPY_OUT_VENDOR)/lib/libSEF.quram.so
