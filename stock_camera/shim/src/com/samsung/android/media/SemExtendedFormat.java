package com.samsung.android.media;

import java.io.File;
import java.nio.ByteBuffer;

// AOSP shim for Samsung's SEF (Samsung Extended Format) metadata library.
// SEF metadata is intentionally skipped in this port (see SefData patch), so
// every reader reports "no SEF data" and every writer is a no-op.
public class SemExtendedFormat {
    public static class DataPosition {
        public long length;
        public long offset;

        public DataPosition() {
        }
    }

    public SemExtendedFormat() {
    }

    public static boolean isValidFile(File file) {
        return false;
    }

    public static boolean isValidFile(android.os.ParcelFileDescriptor fd) {
        return false;
    }

    public static boolean hasData(File file, int dataType) {
        return false;
    }

    public static boolean hasData(File file, String keyName) {
        return false;
    }

    public static boolean hasDataType(String path, int dataType) {
        return false;
    }

    public static long getRequiredBufferSize(long size, int dataType, long oldSize, long addSize) {
        return 0L;
    }

    public static int addData(File file, String keyName, File dataFile, int dataType, int option) {
        return 0;
    }

    public static int addData(File file, String keyName, byte[] data, int dataType, int option) {
        return 0;
    }

    public static long addData(ByteBuffer buffer, String keyName, byte[] data, int dataType, int option) {
        return 0L;
    }

    public static long addData(android.os.ParcelFileDescriptor fd, String keyName, byte[] data, int dataType, int option) {
        return 0L;
    }

    public static DataPosition getDataPosition(File file, String keyName) {
        return null;
    }

    public static DataPosition getDataPosition(android.os.ParcelFileDescriptor fd, String keyName) {
        return null;
    }

    public static byte[] getData(File file, String keyName) {
        return null;
    }

    public static byte[] getData(android.os.ParcelFileDescriptor fd, String keyName) {
        return null;
    }

    public static int getDataCount(File file) {
        return 0;
    }

    public static boolean deleteData(File file, String keyName) {
        return false;
    }

    public static boolean deleteAllSEFData(File file) {
        return false;
    }
}
