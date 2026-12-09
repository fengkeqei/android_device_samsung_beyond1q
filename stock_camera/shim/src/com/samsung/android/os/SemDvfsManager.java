package com.samsung.android.os;

import android.content.Context;

/** beyond1q camera-port shim: no Samsung DVFS service, hints are no-ops. */
public class SemDvfsManager {
    public static SemDvfsManager createInstance(Context context, String tag) {
        return new SemDvfsManager();
    }

    public boolean checkHintSupported(int hint) { return false; }
    public void acquire(int timeout) { }
    public void release() { }
    public void setHint(int hint) { }
}
