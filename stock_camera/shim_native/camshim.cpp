// Surface-size compatibility shim for the stock Samsung camera.
//
// libcore2nativeutil.camera.samsung.so was built against Samsung's Android 13
// libgui and calls android::Surface's query() through a hard-coded vtable slot
// (offset 0x90 = vtable entry 18). On AOSP 16 that slot is Surface::now(), so
// the "width/height query" returns a nanosecond timestamp truncated to 32 bit
// (observed as -2147483648) and the app dies in
// NativeUtils.getSurfaceSize -> PhotoMakerBase.checkAvailableDeviceConfiguration.
//
// The NDK ANativeWindow_* entry points go through ANativeWindow's embedded
// function table (stable public ABI) instead of the C++ vtable, so querying the
// size there works on any platform version.

#include <android/log.h>
#include <android/native_window_jni.h>
#include <jni.h>

extern "C" JNIEXPORT jintArray JNICALL
Java_com_dfy_camshim_SurfaceSize_nativeGet(JNIEnv* env, jclass, jobject surface) {
    if (surface == nullptr) {
        return nullptr;
    }

    ANativeWindow* window = ANativeWindow_fromSurface(env, surface);
    if (window == nullptr) {
        __android_log_print(ANDROID_LOG_WARN, "camshim", "no ANativeWindow for surface");
        return nullptr;
    }

    const int width = ANativeWindow_getWidth(window);
    const int height = ANativeWindow_getHeight(window);
    ANativeWindow_release(window);

    __android_log_print(ANDROID_LOG_INFO, "camshim", "surface size %dx%d", width, height);
    if (width <= 0 || height <= 0) {
        return nullptr;
    }

    jintArray result = env->NewIntArray(2);
    if (result == nullptr) {
        return nullptr;
    }
    const jint values[2] = {width, height};
    env->SetIntArrayRegion(result, 0, 2, values);
    return result;
}
