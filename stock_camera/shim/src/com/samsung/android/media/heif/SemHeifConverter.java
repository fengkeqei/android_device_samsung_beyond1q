package com.samsung.android.media.heif;

public interface SemHeifConverter {
    int convert(com.samsung.android.media.heif.SemHeifConfig a0, java.nio.ByteBuffer a1);
    void deinitialize();
    void initialize();

    public static class Factory {
        public static com.samsung.android.media.heif.SemHeifConverter create(int a0, int a1) { return null; }
    }
}
