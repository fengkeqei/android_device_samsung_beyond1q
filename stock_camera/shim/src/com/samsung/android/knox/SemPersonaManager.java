package com.samsung.android.knox;

/**
 * beyond1q camera-port shim: no Knox containers on this port.
 * The app calls isKnoxId/isSecureFolderId statically and
 * getCurrentContainerType() on an instance (verified against the dex
 * invoke opcodes of SamsungCamera 12.0.01.54).
 */
public class SemPersonaManager {
    public int getCurrentContainerType() { return 0; }
    public static boolean isKnoxId(int id) { return false; }
    public static boolean isSecureFolderId(int id) { return false; }
}
