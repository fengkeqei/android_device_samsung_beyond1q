#!/bin/bash
#
# Apply the Java-side patches that cannot be shipped in classes4.dex, because
# they change classes that already exist in the stock APK:
#
#   classes.dex  androidx.appcompat.app.AppCompatActivity
#                  + semSetDisablePreviewScreenshots(Z)V   (Samsung's androidx fork)
#   classes.dex  androidx.fragment.app.FragmentActivity
#                  + semIsResumed()Z                        (Samsung's androidx fork)
#   classes2.dex com.samsung.android.camera.core2.util.NativeUtils
#                  getSurfaceSize() queries the Surface through the NDK shim
#                  (com.dfy.camshim.SurfaceSize) instead of the stock native
#                  call, whose hard-coded android::Surface vtable slot is
#                  Surface::now() on AOSP 16 and returns garbage.
#   classes2.dex com.sec.android.app.camera.util.Util
#                  isWifiDisplayConnected() returns false (the framework has no
#                  SemWifiDisplayStatus producer yet).
#
# The patched smali files under dexpatches/ are the baksmali dumps of the stock
# APK's classes.dex/classes2.dex with only those edits. This script baksmalis a
# freshly built APK, drops the patched files in, reassembles both dex files,
# stores them uncompressed again (required for a privileged presigned prebuilt)
# and re-signs with the platform key.
#
# Usage: apply_dex_patches.sh [apk]        (default: SamsungCamera-signed.apk)
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TREE="$(cd "$HERE/../../../.." && pwd)"
JDK="$TREE/prebuilts/jdk/jdk21/linux-x86/bin"
ZIPALIGN="$TREE/out/host/linux-x86/bin/zipalign"
APKSIGNER="$TREE/prebuilts/sdk/tools/linux/lib/apksigner.jar"
KEY="$TREE/build/make/target/product/security/platform.pk8"
CERT="$TREE/build/make/target/product/security/platform.x509.pem"

APK="${1:-$HERE/SamsungCamera-signed.apk}"
[ -f "$APK" ] || { echo "!! 找不到 APK: $APK" >&2; exit 1; }

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

echo "== baksmali classes.dex / classes2.dex"
unzip -o -q "$APK" classes.dex classes2.dex -d "$WORK"
"$JDK/java" -Xmx4g -jar "$HERE/tools/baksmali.jar" d "$WORK/classes.dex"  -o "$WORK/d1" >/dev/null
"$JDK/java" -Xmx4g -jar "$HERE/tools/baksmali.jar" d "$WORK/classes2.dex" -o "$WORK/d2" >/dev/null

echo "== 覆盖补丁类"
cp "$HERE/dexpatches/androidx/appcompat/app/AppCompatActivity.smali" \
   "$WORK/d1/androidx/appcompat/app/AppCompatActivity.smali"
cp "$HERE/dexpatches/androidx/fragment/app/FragmentActivity.smali" \
   "$WORK/d1/androidx/fragment/app/FragmentActivity.smali"
cp "$HERE/dexpatches/com/samsung/android/camera/core2/util/NativeUtils.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/util/NativeUtils.smali"
cp "$HERE/dexpatches/com/sec/android/app/camera/util/Util.smali" \
   "$WORK/d2/com/sec/android/app/camera/util/Util.smali"
# Skip Samsung's plug-in filter loader: its ContentProvider (FilterProvider)
# requires Samsung framework classes missing from AOSP.
cp "$HERE/dexpatches/com/sec/android/app/camera/plugin/PlugInFilterManagerImpl.smali" \
   "$WORK/d2/com/sec/android/app/camera/plugin/PlugInFilterManagerImpl.smali"
# FilterProvider queries from the UI thread: getFilterNameByFilterId() is called
# by VideoPresenter when a video recording starts and blocks on the Samsung
# FilterProvider (which does not exist in AOSP). That stalls the camera main
# thread long enough for an input-dispatch ANR, the stop button stops
# responding and the recording is discarded. The name is only used for
# analytics, so return "no filter" instead.
cp "$HERE/dexpatches/com/sec/android/app/camera/plugin/PlugInFilterStorage.smali" \
   "$WORK/d2/com/sec/android/app/camera/plugin/PlugInFilterStorage.smali"
# Zoom lens list: Samsung's lens ordering data is absent, Range() would throw.
cp "$HERE/dexpatches/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter.smali" \
   "$WORK/d2/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter.smali"
# Keep JPEG but drop the uncompressed YUV picture-callback stream.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/AutoBeautyPhotoMaker.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/AutoBeautyPhotoMaker.smali"
# Night: drop the uncompressed YUV picture-callback stream (5 streams -> 4).
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/SuperNightPhotoMaker.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/SuperNightPhotoMaker.smali"
# Pro: drop the RAW stream that CHI's default usecase rejects (0x20).
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/ProPhotoMaker.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/ProPhotoMaker.smali"
# Slow motion: drop previewCb 0x23, unsupported by the high-speed usecase.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/SlowMotionVideoMaker.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/SlowMotionVideoMaker.smali"
# Pro video: skip mic level monitor so the MediaRecorder AudioRecord can start.
cp "$HERE/dexpatches/com/sec/android/app/camera/shootingmode/pro/ProVideoPresenter.smali" \
   "$WORK/d2/com/sec/android/app/camera/shootingmode/pro/ProVideoPresenter.smali"
# Preview capture: skip dynamic-shot options without any picture target.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview.smali"
# Debug: dump the requested picture types when building capture targets.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/CamDeviceRequestOptions.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/CamDeviceRequestOptions.smali"
# Debug: dump picture reader map keys after registration.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/device/CamDeviceImpl.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/device/CamDeviceImpl.smali"
# PictureCallbackManager: always dispatch the saving path.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/PictureCallbackManager.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/PictureCallbackManager.smali"
# Debug: force debug mode so INJECT_DS_CONDITION can be used.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/util/DebugUtils.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/util/DebugUtils.smali"
# PhotoMakerBase: really enable the picture processing pipeline.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/PhotoMakerBase.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/PhotoMakerBase.smali"
# MakerHolder: updateSingleMaker must use the requested camera id.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/request/MakerHolder.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/request/MakerHolder.smali"
# Capture: stop requesting the trimmed uncompressed snapshot.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase.smali"
# CameraId: map physical rear 2/3 to themselves instead of -1.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/request/CameraId.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/request/CameraId.smali"
# Lens buttons: let 0.5x taps through even without a lens command table.
cp "$HERE/dexpatches/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomView.smali" \
   "$WORK/d2/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomView.smali"
# Portrait: single-sensor bokeh with the uncompressed stream trimmed.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/SingleBokehPhotoMaker.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/SingleBokehPhotoMaker.smali"
# Video: skip Samsung's semSetAuthor/semSetRecordingMode MediaRecorder calls.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/recordingsession/RecordingSession.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/recordingsession/RecordingSession.smali"
# Recording timer: AOSP's MediaRecorder has no per-second progress info, so
# FileInfo.currentFileDuration never moves and the UI stays at 00:00:00.
# The tick runnable now measures the segment with SystemClock.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/recordingsession/RecordingSession\$1.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/recordingsession/RecordingSession\$1.smali"
# Video lens buttons: the tele / second-tele entries used
# Engine.getMinZoomLevel(100/104), which resolves through the primary camera's
# capability table on this provider and always yields 1x.  Labelling them from
# the photo-mode shortcut levels makes them 2x / 10x and actually zoom.
# Facing switch: the derived shooting mode id can have no registered builder,
# stock NPEs in requireNonNull - skip the switch instead.
cp "$HERE/dexpatches/com/sec/android/app/camera/shootingmode/ShootingModeProviderImpl.smali" \
   "$WORK/d2/com/sec/android/app/camera/shootingmode/ShootingModeProviderImpl.smali"
cp "$HERE/dexpatches/com/sec/android/app/camera/shootingmode/video/VideoPresenter.smali" \
   "$WORK/d2/com/sec/android/app/camera/shootingmode/video/VideoPresenter.smali"
# Video: drop the in-recording snapshot streams (CHI five-stream limit).
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/VideoMakerBase.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/VideoMakerBase.smali"
# Front camera uses BeautyPhotoMaker: same stream trim (drop uncompressed YUV
# and the second picture stream) or CHI rejects the session with -38.
cp "$HERE/dexpatches/com/samsung/android/camera/core2/maker/BeautyPhotoMaker.smali" \
   "$WORK/d2/com/samsung/android/camera/core2/maker/BeautyPhotoMaker.smali"
# Front still cannot run BeautyPhotoMaker (it needs the YUV source for its JPEG
# encoder, i.e. five streams).  Select AutoBeautyPhotoMaker for the front
# camera too; its four-stream config is the one that already saves pictures.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/request/MakerBuilder.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/request/MakerBuilder.smali"
# Save pictures through AOSP MediaStore (no SecMediaProvider).
cp "$HERE/dexpatches/com/sec/android/app/camera/util/DatabaseUtil.smali" \
   "$WORK/d2/com/sec/android/app/camera/util/DatabaseUtil.smali"
# Zoom lens list view: unordered lens values used to throw IllegalArgumentException.
cp "$HERE/dexpatches/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView.smali" \
   "$WORK/d2/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView.smali"
# Samsung SEF metadata insertion needs SemExtendedFormat (missing on AOSP).
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/SefData.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/SefData.smali"
# Show the rear wide lens as 0.5x (missing Samsung min-zoom vendor tag).
cp "$HERE/dexpatches/com/sec/android/app/camera/shootingmode/photo/PhotoPresenter.smali" \
   "$WORK/d2/com/sec/android/app/camera/shootingmode/photo/PhotoPresenter.smali"
# Lens level clicks switch the physical wide/normal camera.
cp "$HERE/dexpatches/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomPresenter.smali" \
   "$WORK/d2/com/sec/android/app/camera/layer/keyscreen/zoom/ZoomPresenter.smali"
# Map Samsung mode camera ids to the real provider cameras.
cp "$HERE/dexpatches/com/sec/android/app/camera/util/CameraShootingMode.smali" \
   "$WORK/d2/com/sec/android/app/camera/util/CameraShootingMode.smali"
# Clamp unknown Samsung camera ids at the settings layer.
cp "$HERE/dexpatches/com/sec/android/app/camera/setting/CameraSettingsImpl.smali" \
   "$WORK/d2/com/sec/android/app/camera/setting/CameraSettingsImpl.smali"
# Unknown virtual camera ids fall back to the main camera capability.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/request/CameraHolder.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/request/CameraHolder.smali"
# Clamp virtual camera ids at the engine switch entry.
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/CommonEngine.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/CommonEngine.smali"
# Samsung Gallery is absent: point the review intent at Google Photos.
cp "$HERE/dexpatches/com/sec/android/app/camera/util/GalleryIntentHelper.smali" \
   "$WORK/d2/com/sec/android/app/camera/util/GalleryIntentHelper.smali"
# Force the facing switch flag in the switch-camera command.
cp "$HERE/dexpatches/com/sec/android/app/camera/CommandReceiver.smali" \
   "$WORK/d2/com/sec/android/app/camera/CommandReceiver.smali"

# Motion photo: use the APK's built-in LocalComposer (no Samsung Apex service
# on AOSP) and prepare the store request for post-processing captures too.
mkdir -p "$WORK/d2/com/samsung/android/apex/motionphoto/composer"
cp "$HERE/dexpatches/com/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer\$Factory.smali" \
   "$WORK/d2/com/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer\$Factory.smali"
cp "$HERE/dexpatches/com/sec/android/app/camera/engine/MotionPhotoController.smali" \
   "$WORK/d2/com/sec/android/app/camera/engine/MotionPhotoController.smali"
echo "== smali 重新汇编"
"$JDK/java" -Xmx6g -jar "$HERE/tools/smali.jar" a "$WORK/d1" -o "$WORK/classes.dex" >/dev/null
"$JDK/java" -Xmx6g -jar "$HERE/tools/smali.jar" a "$WORK/d2" -o "$WORK/classes2.dex" >/dev/null

echo "== 替换 dex（保持 stored，不压缩）并重新签名"
rm -f "$WORK/base.apk"
cp "$APK" "$WORK/base.apk"
(cd "$WORK" && zip -q -d base.apk classes.dex classes2.dex >/dev/null)
(cd "$WORK" && zip -0 -q base.apk classes.dex classes2.dex)
"$ZIPALIGN" -f -p 4 "$WORK/base.apk" "$WORK/aligned.apk"
"$JDK/java" -jar "$APKSIGNER" sign --key "$KEY" --cert "$CERT" \
    --out "$WORK/signed.apk" "$WORK/aligned.apk" >/dev/null

mv "$WORK/signed.apk" "$APK"
echo "== done: $APK"
