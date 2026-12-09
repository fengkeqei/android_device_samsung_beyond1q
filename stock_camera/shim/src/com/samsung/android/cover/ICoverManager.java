package com.samsung.android.cover;

public interface ICoverManager {
    void addLedNotification(android.os.Bundle a0);
    boolean disableLcdOffByCover(android.os.IBinder a0, android.content.ComponentName a1);
    boolean enableLcdOffByCover(android.os.IBinder a0, android.content.ComponentName a1);
    com.samsung.android.cover.CoverState getCoverState();
    void registerCallback(android.os.IBinder a0, android.content.ComponentName a1);
    void registerListenerCallback(android.os.IBinder a0, android.content.ComponentName a1, int a2);
    void registerNfcTouchListenerCallback(int a0, android.os.IBinder a1, android.content.ComponentName a2);
    void removeLedNotification(android.os.Bundle a0);
    void sendDataToCover(int a0, byte[] a1);
    void sendDataToNfcLedCover(int a0, byte[] a1);
    void sendSystemEvent(android.os.Bundle a0);
    boolean unregisterCallback(android.os.IBinder a0);
    boolean unregisterNfcTouchListenerCallback(android.os.IBinder a0);

    public static class Stub {
        public static com.samsung.android.cover.ICoverManager asInterface(android.os.IBinder a0) { return null; }
    }
}
