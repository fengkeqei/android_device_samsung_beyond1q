package com.samsung.android.camera.mic;

/** beyond1q camera-port shim: no Samsung multi-mic audio path on this port. */
public class SemMultiMicManager {
    private static final SemMultiMicManager sInstance = new SemMultiMicManager();

    public static SemMultiMicManager getInstance() { return sInstance; }
    public static boolean isSupported() { return false; }

    public void initialize(int a0, int a1, float a2, float a3) { }
    public void release() { }
    public void setEnabled(boolean a0) { }
    public void setAudioZoomLevel(float a0) { }
    public boolean setMicSensitivity(int a0, int a1) { return false; }
    public boolean setMode(int a0) { return false; }
    public boolean setSoundLocation(int a0) { return false; }
}
