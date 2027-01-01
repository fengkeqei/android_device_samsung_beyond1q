AQUX 32-bit apexserver bundle extracted from SM-G9730 Android 12 stock system image
and repacked for local motion-photo experiments (2026-12-30).

Files:
- apexserver, apexserver.qcom.rc: from /system/bin and /system/etc/init
- lib*.so: from /system/lib (32-bit ARM)
- libamex.so is patched with `patchelf --add-needed libapex_audio_compat.so`
- libapex_audio_compat.so is built from shim_native/apex_compat.cpp
  (stubs old AudioRecord ctor and bridges old MediaCodecSource ABI)

NOT included in stock_camera.mk yet. Do not enable until:
1. apexserver init service + SELinux policy for platform_app find/call ApexService is added.
2. Preview-proxy queue blocking / BufferForwarder OOM is resolved.
