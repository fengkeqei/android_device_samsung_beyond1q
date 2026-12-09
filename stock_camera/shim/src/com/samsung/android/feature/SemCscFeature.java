package com.samsung.android.feature;

/**
 * beyond1q camera-port shim. Samsung's real SemCscFeature reads the (encrypted)
 * OMC cscfeature.xml through libsemnativecarrierfeature. AOSP has no such
 * plumbing, so every lookup falls back to the caller's default. Returning the
 * default (instead of throwing) is what lets SamsungCamera's feature probing
 * continue: the app treats unknown CSC features as "off".
 */
public class SemCscFeature {
    private static final SemCscFeature sInstance = new SemCscFeature();

    public static SemCscFeature getInstance() { return sInstance; }

    public boolean getBoolean(String tag) { return false; }
    public boolean getBoolean(String tag, boolean def) { return def; }
    public String getString(String tag) { return null; }
    public String getString(String tag, String def) { return def; }
    public int getInteger(String tag) { return 0; }
    public int getInteger(String tag, int def) { return def; }
    public String[] getStringArray(String tag) { return null; }
}
