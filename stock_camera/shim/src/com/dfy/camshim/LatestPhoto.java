package com.dfy.camshim;

import android.app.Application;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.database.Cursor;
import android.net.Uri;
import android.provider.MediaStore;

/**
 * Resolves the newest image in MediaStore.
 *
 * The stock camera asks Samsung's SecMediaProvider (content://secmedia/raw_sql)
 * for the latest media item; that provider does not exist on AOSP, so
 * GalleryIntentHelper falls back to the MediaStore *collection* URI and Photos
 * opens its home screen instead of the photo just taken. Returning a concrete
 * item URI keeps the "open the last shot" behaviour.
 */
public final class LatestPhoto {
    private LatestPhoto() { }

    public static Uri getLatestImageUri() {
        try {
            Class<?> globals = Class.forName("android.app.AppGlobals");
            Application app = (Application) globals.getMethod("getInitialApplication")
                    .invoke(null);
            android.util.Log.e("LatestPhoto", "app=" + app);
            if (app == null) {
                return null;
            }
            ContentResolver cr = app.getContentResolver();
            Cursor cur = cr.query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                    new String[] { MediaStore.Images.Media._ID },
                    null, null, "date_added DESC");
            android.util.Log.e("LatestPhoto", "cursor=" + cur);
            if (cur == null) {
                return null;
            }
            try {
                if (cur.moveToFirst()) {
                    return ContentUris.withAppendedId(
                            MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cur.getLong(0));
                }
            } finally {
                cur.close();
            }
        } catch (Throwable t) {
            android.util.Log.e("LatestPhoto", "failed: " + t);
        }
        return null;
    }
}
