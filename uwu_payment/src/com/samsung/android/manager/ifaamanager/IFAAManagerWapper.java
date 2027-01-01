package com.samsung.android.manager.ifaamanager;

import android.app.KeyguardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.hardware.fingerprint.FingerprintManager;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Build;
import android.os.IBinder;
import android.os.Parcel;
import android.provider.Settings;
import android.util.Base64;
import android.util.Log;

import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * Uwu beyond1q: replacement IFAAManagerWapper for the stock Samsung
 * IfaaManagerServiceImpl.apk. It forwards IFAA commands to the running
 * vendor.samsung.hardware.ifaa@1.0 HIDL service and gets the enrolled
 * fingerprint template IDs through the FIDO bridge in our fingerprint HAL.
 */
public class IFAAManagerWapper {
    private static final String TAG = "UwuIfaa";

    private static final int FIDO_CMD_IFAA_GET_ID_LIST = 0x0a;
    private static final int FIDO_STATUS_SUCCESS = 0;
    private static final int FP_ITEM_LEN = 40;
    private static final int MAX_ID_LIST_LEN = 400;
    private static final int MAX_ID_COUNT = 100;

    private static final int IFAA_TA_CMD_REGISTER = 2;
    private static final int IFAA_TA_CMD_AUTHENTICATE = 4;
    private static final int IFAA_TA_CMD_GET_ID_LIST = 522;
    private static final int IFAA_TA_CMD_SET_ID_LIST = 523;

    private static final int BIO_TYPE_FINGERPRINT = 1;
    private static final int ENABLED_OK = 1000;
    private static final int ENABLED_BIO_TYPE = 1001;
    private static final int ENABLED_FP_UNAVAILABLE = 1002;
    private static final int ENABLED_KEYGUARD = 1003;

    private final Context mContext;
    private final int mAuthType;

    private Object mHidlUtil;
    private Method mCallHidlCmd;
    private Method mCallOpenTA;
    private Method mCallCloseTA;
    private Method mCallSkpmProvision;
    private final Object mTaLock = new Object();
    private boolean mTaOpen;
    private boolean mSkpmProvisioned;
    private volatile boolean mSkpmMissing;
    private volatile boolean mSkpmAsyncStarted;

    public IFAAManagerWapper(Context context, int authType) {
        mContext = context != null && context.getApplicationContext() != null
                ? context.getApplicationContext() : context;
        mAuthType = authType;
        Log.i(TAG, "Wapper created authType=" + authType);
    }

    private synchronized boolean ensureHidl() {
        if (mCallHidlCmd != null && mHidlUtil != null) {
            return true;
        }
        try {
            Class<?> clazz = Class.forName("com.samsung.android.service.ifaaservice.IfaaHIDLUtil");
            Object util = clazz.getDeclaredConstructor().newInstance();
            Method open = clazz.getMethod("callHIDLOpenTA");
            Method close = clazz.getMethod("callHIDLCloseTA");
            Method cmd = clazz.getMethod("callHIDLCmd", byte[].class);
            Method skpm = clazz.getMethod("callHIDLSkpmProvision", byte[].class);
            mHidlUtil = util;
            mCallOpenTA = open;
            mCallCloseTA = close;
            mCallHidlCmd = cmd;
            mCallSkpmProvision = skpm;
            Log.i(TAG, "IfaaHIDLUtil initialized");
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "IfaaHIDLUtil init failed", t);
            mHidlUtil = null;
            mCallHidlCmd = null;
            mCallOpenTA = null;
            mCallCloseTA = null;
            mCallSkpmProvision = null;
            return false;
        }
    }

    // The ifbio TA leaks a 0x1000-byte tzwMalloc request buffer on every
    // command and never frees it. Its heap is 0xe000, so after ~11-12
    // commands any further command returns 0x24 ("tzwMalloc failed").
    // Closing the TA releases its heap; re-opening it resets the heap.
    // open_ifaa_ta()/close_ifaa_ta() are a balanced pair on libIfaaCa's
    // global mutex, so open-command-close per request is safe.
    private boolean openTaLocked() {
        if (mTaOpen) {
            return true;
        }
        try {
            Object r = mCallOpenTA.invoke(mHidlUtil);
            Log.i(TAG, "open_ifaa_ta -> " + r);
            if (r instanceof Integer && ((Integer) r) != 0) {
                return false;
            }
            mTaOpen = true;
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "open_ifaa_ta failed", unwrap(t));
            return false;
        }
    }

    private void closeTaLocked() {
        if (!mTaOpen) {
            return;
        }
        mTaOpen = false;
        try {
            Object r = mCallCloseTA.invoke(mHidlUtil);
            Log.i(TAG, "close_ifaa_ta -> " + r);
        } catch (Throwable t) {
            Log.w(TAG, "close_ifaa_ta failed", unwrap(t));
        }
    }

    private byte[] hidlCmd(byte[] data) {
        if (data == null) {
            return null;
        }
        if (!ensureHidl()) {
            return null;
        }
        synchronized (mTaLock) {
            if (!openTaLocked()) {
                return null;
            }
            try {
                Object out = mCallHidlCmd.invoke(mHidlUtil, (Object) data);
                return (byte[]) out;
            } catch (Throwable t) {
                Log.e(TAG, "callHIDLCmd failed", unwrap(t));
                return null;
            } finally {
                closeTaLocked();
            }
        }
    }

    private File taMarkerFile() {
        return bootMarkerFile("ifaa_ta_boot");
    }

    private File bootMarkerFile(String name) {
        try {
            Context ctx = null;
            try {
                Method m = Context.class.getMethod("getDeviceProtectedStorageContext");
                ctx = (Context) m.invoke(mContext);
            } catch (Throwable ignored) {
            }
            if (ctx == null) {
                ctx = mContext;
            }
            return new File(ctx.getFilesDir(), name);
        } catch (Throwable t) {
            return null;
        }
    }

    private static String currentBootId() {
        return readText(new File("/proc/sys/kernel/random/boot_id"));
    }

    private boolean taOpenedThisBoot() {
        String cur = currentBootId();
        if (cur == null || cur.isEmpty()) {
            Log.w(TAG, "boot_id unavailable, assume TA not opened this boot");
            return false;
        }
        String prev = readText(taMarkerFile());
        return cur.equals(prev);
    }

    private void markTaOpened() {
        String cur = currentBootId();
        if (cur != null && !cur.isEmpty()) {
            writeText(taMarkerFile(), cur);
        }
    }

    // ---------------------------------------------------------------------
    // SKPM provisioning (SKMSAgent SkpmService -> keyBlob -> TA cmd 513)
    // ---------------------------------------------------------------------

    private static final String SKPM_DESC = "com.skms.android.agent.ISkpmService";
    private static final String SKPM_PKG = "com.skms.android.agent";
    private static final String SKPM_SVC = "com.skms.android.agent.SkpmService";
    private static final String SKPM_KEY_NAME = "IFAA_FP";

    private File skpmMarkerFile() {
        return bootMarkerFile("skpm_boot");
    }

    private boolean skpmProvisionedThisBoot() {
        String cur = currentBootId();
        if (cur == null || cur.isEmpty()) {
            return false;
        }
        return cur.equals(readText(skpmMarkerFile()));
    }

    private void markSkpmProvisioned() {
        String cur = currentBootId();
        if (cur != null && !cur.isEmpty()) {
            writeText(skpmMarkerFile(), cur);
        }
    }

    private static int skpmVerifyKey(IBinder svc) throws Exception {
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(SKPM_DESC);
            data.writeByte((byte) 4);
            data.writeByte((byte) 2);
            data.writeString(SKPM_KEY_NAME);
            if (!svc.transact(2, data, reply, 0)) {
                return -1;
            }
            reply.readException();
            return reply.readInt();
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    private static int skpmInjectKey(IBinder svc) throws Exception {
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(SKPM_DESC);
            data.writeByte((byte) 4);
            data.writeByte((byte) 2);
            data.writeString(SKPM_KEY_NAME);
            data.writeByteArray(null);
            data.writeByte((byte) 2);
            if (!svc.transact(1, data, reply, 0)) {
                return -1;
            }
            reply.readException();
            return reply.readInt();
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    private static byte[] skpmCreateGetKeySession(IBinder svc, byte[] buf, int[] retOut) throws Exception {
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(SKPM_DESC);
            data.writeByte((byte) 2);
            data.writeString(SKPM_KEY_NAME);
            data.writeByteArray(buf);
            data.writeByte((byte) 2);
            if (!svc.transact(4, data, reply, 0)) {
                return null;
            }
            reply.readException();
            int ret = reply.readInt();
            byte[] out = reply.createByteArray();
            if (retOut != null) {
                retOut[0] = ret;
            }
            return out;
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    private static int skpmRelease(IBinder svc) {
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(SKPM_DESC);
            if (!svc.transact(5, data, reply, 0)) {
                return -1;
            }
            reply.readException();
            return reply.readInt();
        } catch (Throwable t) {
            return -1;
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    private void startSkpmProvisionAsync() {
        if (mSkpmProvisioned || mSkpmAsyncStarted) {
            return;
        }
        mSkpmAsyncStarted = true;
        try {
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    try {
                        ensureSkpmProvisioned();
                    } catch (Throwable ignored) {
                    }
                }
            }, "uwu-skpm");
            t.setDaemon(true);
            t.start();
        } catch (Throwable t) {
            mSkpmAsyncStarted = false;
        }
    }

    private synchronized void ensureSkpmProvisioned() {
        if (mSkpmProvisioned || mSkpmMissing) {
            return;
        }
        if (!ensureHidl()) {
            return;
        }
        if (skpmProvisionedThisBoot()) {
            mSkpmProvisioned = true;
            Log.i(TAG, "skpm already provisioned this boot, skip");
            return;
        }
        IBinder svc = null;
        ServiceConnection conn = null;
        try {
            final CountDownLatch latch = new CountDownLatch(1);
            final IBinder[] holder = new IBinder[1];
            conn = new ServiceConnection() {
                @Override
                public void onServiceConnected(ComponentName name, IBinder binder) {
                    holder[0] = binder;
                    latch.countDown();
                }

                @Override
                public void onServiceDisconnected(ComponentName name) {
                }
            };
            Intent it = new Intent(SKPM_SVC);
            it.setPackage(SKPM_PKG);
            boolean bound = false;
            try {
                bound = mContext.bindService(it, conn, Context.BIND_AUTO_CREATE);
            } catch (Throwable t) {
                Log.e(TAG, "skpm bindService ex", t);
            }
            Log.i(TAG, "skpm bindService=" + bound);
            if (!bound || !latch.await(5000, TimeUnit.MILLISECONDS)) {
                // Do not leave mSkpmMissing false: processCmd() must never block
                // on SKPM again (the TA fingerprint result window is only 2s).
                mSkpmMissing = true;
                Log.w(TAG, "skpm bind failed/timeout -> treat as missing");
                return;
            }
            svc = holder[0];
            if (svc == null) {
                mSkpmMissing = true;
                Log.w(TAG, "skpm binder is null -> treat as missing");
                return;
            }
            int vrc = -999;
            try {
                vrc = skpmVerifyKey(svc);
                Log.i(TAG, "skpm verify -> " + vrc);
            } catch (Throwable t) {
                Log.w(TAG, "skpm verify failed", t);
            }
            if (vrc != 0) {
                // No valid SKPM key on efs. Retrying injection takes ~20s and
                // misses the TA's 2s fingerprint-result window for register.
                // Mark missing and let register proceed immediately.
                mSkpmMissing = true;
                Log.w(TAG, "skpm verify failed -> treat as missing, skip provisioning");
                return;
            }
            int irc = -999;
            for (int attempt = 0; attempt < 8; attempt++) {
                try {
                    irc = skpmInjectKey(svc);
                } catch (Throwable t) {
                    Log.w(TAG, "skpm inject failed", t);
                    irc = -999;
                }
                Log.i(TAG, "skpm inject attempt=" + attempt + " -> " + irc);
                if (irc >= 0) {
                    break;
                }
                try {
                    Thread.sleep(300);
                } catch (Throwable ignored) {
                }
            }
            int[] retOut = new int[1];
            byte[] keyData = null;
            for (int attempt = 0; attempt < 8; attempt++) {
                retOut[0] = 0;
                try {
                    keyData = skpmCreateGetKeySession(svc, new byte[5120], retOut);
                } catch (Throwable t) {
                    Log.w(TAG, "skpm createGetKeySession failed", t);
                    keyData = null;
                }
                Log.i(TAG, "skpm createGetKeySession attempt=" + attempt
                        + " ret=" + retOut[0]
                        + " dataLen=" + (keyData == null ? -1 : keyData.length));
                if (retOut[0] > 0 && keyData != null && keyData.length > 0) {
                    break;
                }
                try {
                    Thread.sleep(300);
                } catch (Throwable ignored) {
                }
            }
            byte[] blob = null;
            if (keyData != null && keyData.length > 0 && retOut[0] > 0) {
                try {
                    byte[] src = keyData;
                    if (retOut[0] < src.length) {
                        src = Arrays.copyOfRange(src, 0, retOut[0]);
                    }
                    String s = new String(src, StandardCharsets.UTF_8).trim();
                    blob = Base64.decode(s, Base64.DEFAULT);
                } catch (Throwable t) {
                    Log.w(TAG, "skpm base64 decode failed", t);
                }
            }
            if (blob == null || blob.length == 0) {
                Log.w(TAG, "skpm keyBlob empty");
                return;
            }
            Log.i(TAG, "skpm keyBlob len=" + blob.length);
            byte[] cmd = buildTaCommand(513, blob);
            byte[] res = null;
            synchronized (mTaLock) {
                if (openTaLocked()) {
                    try {
                        Object resObj = mCallSkpmProvision.invoke(mHidlUtil, (Object) cmd);
                        res = (byte[]) resObj;
                    } catch (Throwable t) {
                        Log.e(TAG, "skpm provision invoke failed", unwrap(t));
                    } finally {
                        closeTaLocked();
                    }
                }
            }
            int rv = 0;
            if (res != null && res.length >= 4) {
                rv = (res[0] & 0xff) | ((res[1] & 0xff) << 8)
                        | ((res[2] & 0xff) << 16) | ((res[3] & 0xff) << 24);
            }
            Log.i(TAG, "skpm provision resLen=" + (res == null ? -1 : res.length) + " rv=" + rv);
            // TA returns 0 on success; a non-zero value is an error code.
            if (rv == 0) {
                mSkpmProvisioned = true;
                markSkpmProvisioned();
                Log.i(TAG, "skpm provision success");
            } else {
                Log.w(TAG, "skpm provision failed rv=" + rv);
            }
        } catch (Throwable t) {
            Log.e(TAG, "skpm provisioning ex", unwrap(t));
        } finally {
            if (svc != null) {
                try {
                    skpmRelease(svc);
                } catch (Throwable ignored) {
                }
            }
            if (conn != null) {
                try {
                    mContext.unbindService(conn);
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static String readText(File f) {
        if (f == null || !f.exists() || !f.canRead()) {
            return null;
        }
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            byte[] buf = new byte[4096];
            int off = 0;
            int n;
            while (off < buf.length && (n = in.read(buf, off, buf.length - off)) > 0) {
                off += n;
            }
            return new String(buf, 0, off, StandardCharsets.UTF_8).trim();
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static void writeText(File f, String s) {
        if (f == null || s == null) {
            return;
        }
        FileOutputStream out = null;
        try {
            out = new FileOutputStream(f);
            out.write(s.getBytes(StandardCharsets.UTF_8));
            out.flush();
        } catch (Throwable t) {
        } finally {
            if (out != null) {
                try {
                    out.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static Throwable unwrap(Throwable t) {
        if (t instanceof InvocationTargetException && t.getCause() != null) {
            return t.getCause();
        }
        return t;
    }

    private static String propGet(String key, String def) {
        try {
            Class<?> sp = Class.forName("android.os.SystemProperties");
            Object v = sp.getMethod("get", String.class, String.class).invoke(null, key, def);
            return v == null ? def : (String) v;
        } catch (Throwable t) {
            return def;
        }
    }

    // ---------------------------------------------------------------------
    // FIDO bridge (fingerprint HAL abstract socket @uwu_fp_fido)
    // ---------------------------------------------------------------------

    private static byte[] readFully(InputStream in, int len) throws Exception {
        byte[] out = new byte[len];
        int off = 0;
        while (off < len) {
            int n = in.read(out, off, len - off);
            if (n < 0) {
                throw new java.io.EOFException("short read");
            }
            off += n;
        }
        return out;
    }

    private byte[] sendFidoRequest(byte[] commandTlv) {
        if (commandTlv == null || commandTlv.length == 0) {
            return null;
        }
        LocalSocket sock = null;
        try {
            // Framing from Samsung IfaaFingerprintUtil.sendRequest().
            int totalLen = 8 + "ifaa".length() + commandTlv.length;
            ByteBuffer request = ByteBuffer.allocate(totalLen).order(ByteOrder.LITTLE_ENDIAN);
            request.putShort((short) 21249); // 0x5301
            request.putShort((short) ("ifaa".length() + 4 + commandTlv.length));
            request.putShort((short) 21250); // 0x5302
            request.putShort((short) "ifaa".length());
            request.put("ifaa".getBytes(StandardCharsets.UTF_8));
            request.put(commandTlv);

            sock = new LocalSocket();
            sock.connect(new LocalSocketAddress("uwu_fp_fido", LocalSocketAddress.Namespace.ABSTRACT));
            sock.setSoTimeout(8000);

            OutputStream os = sock.getOutputStream();
            ByteBuffer lenBuf = ByteBuffer.allocate(4).order(ByteOrder.BIG_ENDIAN);
            lenBuf.putInt(request.array().length);
            os.write(lenBuf.array());
            os.write(request.array());
            os.flush();

            InputStream is = sock.getInputStream();
            int outLen = ByteBuffer.wrap(readFully(is, 4)).order(ByteOrder.BIG_ENDIAN).getInt();
            if (outLen <= 0 || outLen > 10240) {
                Log.e(TAG, "FIDO bridge returned invalid length " + outLen);
                return null;
            }
            return readFully(is, outLen);
        } catch (Throwable t) {
            Log.e(TAG, "FIDO bridge request failed", t);
            return null;
        } finally {
            if (sock != null) {
                try {
                    sock.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private byte[] getFpIdListRaw() {
        try {
            ByteBuffer commandTlv = ByteBuffer.allocate(4).order(ByteOrder.LITTLE_ENDIAN);
            commandTlv.putShort((short) FIDO_CMD_IFAA_GET_ID_LIST);
            commandTlv.putShort((short) 0);

            byte[] response = sendFidoRequest(commandTlv.array());
            if (response == null || response.length < 8) {
                Log.e(TAG, "getIDlist: empty FIDO response");
                return null;
            }
            ByteBuffer bb = ByteBuffer.wrap(response).order(ByteOrder.LITTLE_ENDIAN);
            short statusCode = bb.getShort();
            if (statusCode != FIDO_STATUS_SUCCESS) {
                Log.e(TAG, "getIDlist failed: status=" + statusCode);
                return null;
            }
            short tlvLen = bb.getShort();
            if (tlvLen != bb.remaining()) {
                Log.e(TAG, "getIDlist invalid tlv length: " + tlvLen + ", remaining=" + bb.remaining());
                return null;
            }
            int version = bb.getInt();
            if (version != 1) {
                Log.e(TAG, "getIDlist invalid version: " + version);
                return null;
            }
            int idListLen = bb.remaining();
            if (idListLen < 0 || idListLen % FP_ITEM_LEN != 0 || idListLen > MAX_ID_LIST_LEN) {
                Log.e(TAG, "getIDlist invalid idListLen: " + idListLen);
                return null;
            }
            if (idListLen == 0) {
                Log.i(TAG, "getIDlist: all slots are empty");
                return new byte[0];
            }
            byte[] raw = new byte[idListLen];
            bb.get(raw);
            Log.i(TAG, "getIDlist: " + (idListLen / FP_ITEM_LEN) + " enrolled slot(s)");
            return raw;
        } catch (Throwable t) {
            Log.e(TAG, "getIDlist failed", t);
            return null;
        }
    }

    private static byte[] buildIdListParam(byte[] raw) {
        int rawLen = raw == null ? 0 : raw.length;
        int listCnt = rawLen / FP_ITEM_LEN;
        ByteBuffer fill = ByteBuffer.allocate(16 + listCnt * FP_ITEM_LEN)
                .order(ByteOrder.LITTLE_ENDIAN);
        fill.putInt(0x41464649); // same magic as Samsung IfaaService.fillIdListParam()
        fill.putInt(listCnt);
        fill.putInt(FP_ITEM_LEN);
        fill.putInt(16);
        if (raw != null && rawLen > 0) {
            fill.put(raw);
        }
        return fill.array();
    }

    private static byte[] buildTaCommand(int cmd, byte[] fill) {
        ByteBuffer command = ByteBuffer.allocate(20 + fill.length).order(ByteOrder.LITTLE_ENDIAN);
        command.putInt(0);
        command.putInt(0);
        command.putInt(0);
        command.putInt(cmd);
        command.putInt(fill.length);
        command.put(fill);
        return command.array();
    }

    private void updateFpIdList(byte[] raw) {
        // The ifbio TA in this firmware only implements the 9 standard IFAA
        // commands; Samsung's private SET_ID_LIST (523) is rejected with
        // "Invalid command ID" and leaves the TA in a broken state (every later
        // command returns 0x7a.../36 until reboot). So never send it.
        Log.i(TAG, "updateFpIdList: skipped (TA has no SET_ID_LIST), slots="
                + (raw == null ? -1 : raw.length / FP_ITEM_LEN));
    }

    // ---------------------------------------------------------------------
    // IFAA command helpers
    // ---------------------------------------------------------------------

    private static int readU32(byte[] b, int off) {
        return (b[off] & 0xff)
                | ((b[off + 1] & 0xff) << 8)
                | ((b[off + 2] & 0xff) << 16)
                | ((b[off + 3] & 0xff) << 24);
    }

    private static int getIfaaCmd(byte[] param) {
        if (param == null) {
            return -1;
        }
        int len = param.length;
        long offset = 4;
        if (len - offset < 4) {
            return -1;
        }
        long l = readU32(param, (int) offset) & 0xffffffffL;
        offset += 4 + l;
        if (offset < 0 || len - offset < 4) {
            return -1;
        }
        l = readU32(param, (int) offset) & 0xffffffffL;
        offset += 4 + l;
        if (offset < 0 || len - offset < 4) {
            return -1;
        }
        return readU32(param, (int) offset);
    }

    private static void logFull(String label, byte[] data) {
        if (data == null || data.length == 0) {
            Log.i(TAG, label + " (empty)");
            return;
        }
        final int step = 256;
        for (int off = 0; off < data.length; off += step) {
            int end = Math.min(off + step, data.length);
            Log.i(TAG, label + "[" + off + "/" + data.length + "]="
                    + hex(Arrays.copyOfRange(data, off, end), step));
        }
    }

    private static String hex(byte[] data, int max) {
        if (data == null) {
            return "null";
        }
        int n = Math.min(data.length, max);
        StringBuilder sb = new StringBuilder(n * 2);
        for (int i = 0; i < n; i++) {
            sb.append(String.format("%02x", data[i] & 0xff));
        }
        if (data.length > max) {
            sb.append("...");
        }
        return sb.toString();
    }

    // ---------------------------------------------------------------------
    // IFAAManagerWapper API used by stock IfaaManagerServiceImpl
    // ---------------------------------------------------------------------

    public String getDeviceModel() {
        String model = Build.MODEL == null ? "SM-G9730" : Build.MODEL.replace('-', '_');
        String manufacturer = Build.MANUFACTURER == null ? "samsung" : Build.MANUFACTURER;
        String value = manufacturer + "-" + model + "_191024";
        Log.i(TAG, "getDeviceModel -> " + value);
        return value;
    }

    public int getSupportBIOTypes() {
        try {
            if (mContext == null) {
                return 0;
            }
            PackageManager pm = mContext.getPackageManager();
            if (pm == null || !pm.hasSystemFeature(PackageManager.FEATURE_FINGERPRINT)) {
                Log.w(TAG, "getSupportBIOTypes: no fingerprint feature");
                return 0;
            }
            if (mContext.checkSelfPermission("android.permission.USE_FINGERPRINT")
                    != PackageManager.PERMISSION_GRANTED) {
                Log.w(TAG, "getSupportBIOTypes: USE_FINGERPRINT not granted");
                return 0;
            }
            FingerprintManager fm = (FingerprintManager)
                    mContext.getSystemService(Context.FINGERPRINT_SERVICE);
            if (fm == null || !fm.isHardwareDetected()) {
                Log.w(TAG, "getSupportBIOTypes: fingerprint hardware unavailable");
                return 0;
            }
            Log.i(TAG, "getSupportBIOTypes -> 1");
            return 1;
        } catch (Throwable t) {
            Log.e(TAG, "getSupportBIOTypes failed", t);
            return 0;
        }
    }

    public int getVersion() {
        // The Alipay SDK branches on this value:
        //   0        -> treated as "IFAA off", returns an empty buffer
        //   1        -> calls IFAAManager.processCmd(), which is a native method
        //               with no JNI implementation in the APK: the SDK logs
        //               "No implementation found" and the flow hangs
        //   >= 2     -> calls processCmdV2(), a Java method that reaches
        //               ServiceAidlImpl -> our binder service (works)
        //   >= 4     -> additionally calls getIDList() (we return null)
        // Default 4 keeps the known-good path that reaches the TA. The value
        // can be changed on device without a rebuild with:
        //   adb shell settings put global uwu_ifaa_version 2
        int version = 4;
        try {
            if (mContext != null) {
                version = Settings.Global.getInt(mContext.getContentResolver(),
                        "uwu_ifaa_version", 4);
            }
        } catch (Throwable t) {
            Log.w(TAG, "getVersion: cannot read override, using 4", t);
            version = 4;
        }
        Log.i(TAG, "getVersion -> " + version);
        return version;
    }

    public int getEnabled(int bioType) {
        try {
            if (bioType != BIO_TYPE_FINGERPRINT) {
                Log.w(TAG, "getEnabled: unsupported bioType " + bioType);
                return ENABLED_BIO_TYPE;
            }
            startSkpmProvisionAsync();
            if (mContext == null) {
                return ENABLED_KEYGUARD;
            }
            KeyguardManager km = (KeyguardManager)
                    mContext.getSystemService(Context.KEYGUARD_SERVICE);
            if (km == null || !km.isKeyguardSecure()) {
                Log.i(TAG, "getEnabled: keyguard not secure");
                return ENABLED_KEYGUARD;
            }
            PackageManager pm = mContext.getPackageManager();
            if (pm == null || !pm.hasSystemFeature(PackageManager.FEATURE_FINGERPRINT)) {
                return ENABLED_FP_UNAVAILABLE;
            }
            FingerprintManager fm = (FingerprintManager)
                    mContext.getSystemService(Context.FINGERPRINT_SERVICE);
            if (fm == null || !fm.isHardwareDetected() || !fm.hasEnrolledFingerprints()) {
                Log.i(TAG, "getEnabled: fingerprint not enrolled or hardware unavailable");
                return ENABLED_FP_UNAVAILABLE;
            }
            Log.i(TAG, "getEnabled -> 1000");
            return ENABLED_OK;
        } catch (Throwable t) {
            Log.e(TAG, "getEnabled failed", t);
            return ENABLED_FP_UNAVAILABLE;
        }
    }

    public int startBIOManager(int authType) {
        Log.i(TAG, "startBIOManager type=" + authType);
        if (authType != BIO_TYPE_FINGERPRINT) {
            return -1;
        }
        try {
            Intent intent = new Intent("android.settings.FINGERPRINT_ENROLL");
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            mContext.startActivity(intent);
            return 0;
        } catch (Throwable t) {
            Log.e(TAG, "startBIOManager failed", t);
            return -1;
        }
    }

    public String getExtInfo(int authType, String keyExtInfo) {
        Log.i(TAG, "getExtInfo type=" + authType + " key=" + keyExtInfo);
        if (!"org.ifaa.ext.key.GET_SENSOR_LOCATION".equals(keyExtInfo)) {
            return null;
        }
        try {
            String loc = propGet("ro.vendor.fingerprint.sensor_location", "720|2650|150");
            String[] parts = loc.split("\\|");
            int x = 720;
            int y = 2650;
            int radius = 150;
            if (parts.length >= 3) {
                try {
                    x = Integer.parseInt(parts[0]);
                    y = Integer.parseInt(parts[1]);
                    radius = Integer.parseInt(parts[2]);
                } catch (NumberFormatException ignored) {
                }
            }
            JSONObject fullView = new JSONObject();
            fullView.put("startX", x - radius);
            fullView.put("startY", y - radius);
            fullView.put("width", radius * 2);
            fullView.put("height", radius * 2);
            fullView.put("navConflict", false);
            JSONObject root = new JSONObject();
            root.put("type", 0);
            root.put("fullView", fullView);
            return root.toString();
        } catch (Throwable t) {
            Log.e(TAG, "getExtInfo failed", t);
            return null;
        }
    }

    public void setExtInfo(int authType, String keyExtInfo, String valExtInfo) {
        Log.i(TAG, "setExtInfo type=" + authType + " key=" + keyExtInfo
                + " val=" + valExtInfo);
        // Only CUSTOM_VIEW is sent by Alipay; AOSP already renders the
        // fingerprint UI itself, so there is nothing to switch.
    }

    public int[] getIDList(int bioType) {
        Log.i(TAG, "getIDList bioType=" + bioType);
        if (bioType != BIO_TYPE_FINGERPRINT) {
            return null;
        }
        startSkpmProvisionAsync();
        // Do not send Samsung's private GET_ID_LIST (522) to the TA: this ifbio
        // TA only implements commands 1/2/4/8/16/64/512/513 and rejects 522.
        Log.i(TAG, "getIDList: skipped (TA has no GET_ID_LIST) -> null");
        return null;
    }

    public byte[] processCmd(byte[] param) {
        if (param == null) {
            return null;
        }
        int cmd = getIfaaCmd(param);
        Log.i(TAG, "processCmd cmd=" + cmd + " len=" + param.length
                + " head=" + hex(param, 24));
        try {
            if (cmd == IFAA_TA_CMD_REGISTER || cmd == IFAA_TA_CMD_AUTHENTICATE) {
                // Never run SKPM provisioning synchronously on the command path:
                // bindService/verify can take seconds and the TA only accepts a
                // fingerprint result for 2s. The async probe started by
                // getEnabled()/getIDList() handles provisioning in the background.
                startSkpmProvisionAsync();
            }
            byte[] res = hidlCmd(param);
            if (res == null) {
                Log.w(TAG, "processCmd: no TA response");
                return null;
            }
            if (res.length >= 4) {
                int retflag = ByteBuffer.wrap(res).order(ByteOrder.LITTLE_ENDIAN).getInt();
                Log.i(TAG, "processCmd res len=" + res.length + " retflag=" + retflag
                        + " body=" + hex(res, 96));
                if (retflag != 0) {
                    return res.length >= 8 ? Arrays.copyOf(res, 8) : res;
                }
            }
            return res;
        } catch (Throwable t) {
            Log.e(TAG, "processCmd failed", t);
            return null;
        }
    }
}
