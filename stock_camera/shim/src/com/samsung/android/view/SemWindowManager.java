package com.samsung.android.view;

import android.content.ComponentName;

/** beyond1q camera-port shim: no Samsung WindowManager service. */
public class SemWindowManager {
    private static final SemWindowManager sInstance = new SemWindowManager();

    public static SemWindowManager getInstance() { return sInstance; }

    public boolean requestSystemKeyEvent(int a0, ComponentName a1, boolean a2) { return false; }
}
