package com.samsung.android.feature;

import android.util.Xml;

import org.xmlpull.v1.XmlPullParser;

import java.io.File;
import java.io.FileInputStream;
import java.util.HashMap;

/**
 * beyond1q camera-port shim for Samsung's SemFloatingFeature.
 *
 * Samsung's real class reads the feature table that the stock firmware ships at
 * /system/etc/floating_feature.xml. Returning hard-coded defaults is not good
 * enough for SamsungCamera: it derives every camera id and capability from
 * entries such as
 *   SEC_FLOATING_FEATURE_CAMERA_CONFIG_CAMID_WIDE   = 0
 *   SEC_FLOATING_FEATURE_CAMERA_CONFIG_CAMID_UW     = 2
 * and an empty value makes Integer.parseInt throw or leaves the camera id
 * unresolved. This implementation parses the same XML (flat
 * <SecFloatingFeatureSet><TAG>value</TAG>...</SecFloatingFeatureSet>) once and
 * answers from it, falling back to the caller's default for absent tags.
 */
public class SemFloatingFeature {
    private static final String FEATURE_XML = "/system/etc/floating_feature.xml";
    private static final SemFloatingFeature sInstance = new SemFloatingFeature();

    private final HashMap<String, String> mValues = new HashMap<>();
    private boolean mLoaded;

    private SemFloatingFeature() {
    }

    public static SemFloatingFeature getInstance() {
        return sInstance;
    }

    private synchronized void ensureLoaded() {
        if (mLoaded) {
            return;
        }
        mLoaded = true;
        File file = new File(FEATURE_XML);
        if (!file.exists() || file.length() == 0) {
            return;
        }
        try (FileInputStream in = new FileInputStream(file)) {
            XmlPullParser parser = Xml.newPullParser();
            parser.setInput(in, null);
            int event = parser.getEventType();
            while (event != XmlPullParser.END_DOCUMENT) {
                if (event == XmlPullParser.START_TAG && !"SecFloatingFeatureSet".equals(parser.getName())) {
                    String tag = parser.getName();
                    String text = parser.nextText();
                    if (tag != null) {
                        mValues.put(tag, text == null ? "" : text);
                    }
                }
                event = parser.next();
            }
        } catch (Exception ignored) {
            // keep whatever was parsed so far
        }
    }

    public String getString(String tag) {
        ensureLoaded();
        return mValues.get(tag);
    }

    public String getString(String tag, String def) {
        ensureLoaded();
        String value = mValues.get(tag);
        return value != null ? value : def;
    }

    public boolean getBoolean(String tag) {
        return getBoolean(tag, false);
    }

    public boolean getBoolean(String tag, boolean def) {
        String value = getString(tag);
        if (value == null) {
            return def;
        }
        return "TRUE".equalsIgnoreCase(value.trim());
    }

    public int getInt(String tag) {
        return getInt(tag, 0);
    }

    public int getInt(String tag, int def) {
        String value = getString(tag);
        if (value == null) {
            return def;
        }
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            return def;
        }
    }

    public long getLong(String tag, long def) {
        String value = getString(tag);
        if (value == null) {
            return def;
        }
        try {
            return Long.parseLong(value.trim());
        } catch (NumberFormatException e) {
            return def;
        }
    }

    public double getDouble(String tag, double def) {
        String value = getString(tag);
        if (value == null) {
            return def;
        }
        try {
            return Double.parseDouble(value.trim());
        } catch (NumberFormatException e) {
            return def;
        }
    }
}
