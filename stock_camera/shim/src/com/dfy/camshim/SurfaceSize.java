package com.dfy.camshim;

import android.util.Size;
import android.view.Surface;

/**
 * Queries an {@link Surface}'s size through the NDK ANativeWindow API.
 *
 * <p>The stock Samsung camera's libcore2nativeutil.camera.samsung.so calls
 * android::Surface::query() via a hard-coded C++ vtable slot that belongs to
 * Surface::now() on AOSP 16, so its own native size query fails. This helper
 * is invoked from the patched NativeUtils.getSurfaceSize().
 */
public final class SurfaceSize {
    static {
        System.load("/system/lib64/libcamshim.so");
    }

    private SurfaceSize() {
    }

    private static native int[] nativeGet(Surface surface);

    public static Size get(Surface surface) {
        if (surface == null) {
            return null;
        }
        final int[] wh = nativeGet(surface);
        android.util.Log.d("CAMSHIMPATCH",
                "get wh=" + (wh == null ? "null" : wh.length + ":" + wh[0] + "x" + wh[1]));
        if (wh == null || wh.length < 2 || wh[0] <= 0 || wh[1] <= 0) {
            return null;
        }
        return new Size(wh[0], wh[1]);
    }
}
