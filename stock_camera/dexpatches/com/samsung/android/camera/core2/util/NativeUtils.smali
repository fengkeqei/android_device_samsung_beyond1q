.class public Lcom/samsung/android/camera/core2/util/NativeUtils;
.super Ljava/lang/Object;
.source "NativeUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
    }
.end annotation


# static fields
.field private static final ENODEV:I = -0x13

.field public static final HAL_PIXEL_FORMAT_BGRA_8888:I = 0x5

.field public static final HAL_PIXEL_FORMAT_BLOB:I = 0x21

.field public static final HAL_PIXEL_FORMAT_IMPLEMENTATION_DEFINED:I = 0x22

.field public static final HAL_PIXEL_FORMAT_RGBA_8888:I = 0x1

.field public static final HAL_PIXEL_FORMAT_YCbCr_420_888:I = 0x23

.field public static final HAL_PIXEL_FORMAT_YCrCb_420_SP:I = 0x11

.field public static final NATIVE_WINDOW_SCALING_MODE_SCALE_TO_WINDOW:I = 0x1

.field private static final NO_ERROR:I = 0x0

.field private static final TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

.field private static final USE_BLOB_FORMAT_OVERRIDE:Z = true


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 49
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-class v1, Lcom/samsung/android/camera/core2/util/NativeUtils;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/util/NativeUtils;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "nativeutils-jni"

    .line 57
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static connectSurface(Landroid/view/Surface;)V
    .registers 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 280
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeConnectSurface(Landroid/view/Surface;)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static convertFlexibleToNV21(Landroid/media/Image;Ljava/nio/ByteBuffer;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "source",
            "target"
        }
    .end annotation

    .line 64
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    invoke-virtual {p0}, Landroid/media/Image;->getFormat()I

    move-result v0

    const/16 v1, 0x23

    if-ne v0, v1, :cond_6c

    .line 69
    invoke-virtual {p0}, Landroid/media/Image;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/media/Image;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    const/4 v1, 0x3

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    if-gt v0, v2, :cond_63

    new-array v3, v1, [Ljava/nio/ByteBuffer;

    new-array v7, v1, [I

    new-array v8, v1, [I

    const/4 v0, 0x0

    .line 76
    :goto_28
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_56

    .line 77
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    aput-object v1, v3, v0

    .line 78
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v1

    aput v1, v7, v0

    .line 79
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v1

    aput v1, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 82
    :cond_56
    invoke-virtual {p0}, Landroid/media/Image;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/media/Image;->getHeight()I

    move-result v6

    move-object v4, p1

    invoke-static/range {v3 .. v8}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeConvertFlexibleToNV21([Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;II[I[I)I

    return-void

    .line 70
    :cond_63
    new-instance p0, Ljava/lang/AssertionError;

    const-string/jumbo p1, "target buffer is too small."

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0

    .line 67
    :cond_6c
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Image format should be 420_888."

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public static createPrivateSurface(Landroid/view/Surface;)Landroid/view/Surface;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation

    .line 86
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/samsung/android/camera/core2/util/NativeUtils;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NativeUtils version is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getNativeUtilVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 90
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeCreatePrivateSurface(Landroid/view/Surface;)Landroid/view/Surface;

    move-result-object p0

    if-eqz p0, :cond_26

    return-object p0

    .line 92
    :cond_26
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Fail to create surface."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static disConnectSurface(Landroid/view/Surface;)V
    .registers 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 285
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeDisconnectSurface(Landroid/view/Surface;)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static getByteBufferfromImage(Landroid/media/Image;)Ljava/nio/ByteBuffer;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 99
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-virtual {p0}, Landroid/media/Image;->getFormat()I

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_3a

    const/16 v1, 0x23

    if-eq v0, v1, :cond_3a

    const/16 v1, 0x25

    if-eq v0, v1, :cond_3a

    const/16 v1, 0x100

    if-eq v0, v1, :cond_3a

    const v1, 0x44363159

    if-ne v0, v1, :cond_1d

    goto :goto_3a

    .line 109
    :cond_1d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getByteBufferfromImage - not support image format "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/media/Image;->getFormat()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 107
    :cond_3a
    :goto_3a
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeGetBufferfromImage(Landroid/media/Image;)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static getDirectBufferfromImage(Landroid/media/Image;)Lcom/samsung/android/camera/core2/util/DirectBuffer;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 114
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    invoke-virtual {p0}, Landroid/media/Image;->getFormat()I

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_3a

    const/16 v1, 0x23

    if-eq v0, v1, :cond_3a

    const/16 v1, 0x25

    if-eq v0, v1, :cond_3a

    const/16 v1, 0x100

    if-eq v0, v1, :cond_3a

    const v1, 0x44363159

    if-ne v0, v1, :cond_1d

    goto :goto_3a

    .line 124
    :cond_1d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDirectBufferfromImage - not support image format "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/media/Image;->getFormat()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_3a
    :goto_3a
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeGetBufferfromImage(Landroid/media/Image;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/DirectBuffer;->wrap(Ljava/nio/ByteBuffer;Z)Lcom/samsung/android/camera/core2/util/DirectBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static getJpegSizefromImage(Landroid/media/Image;)I
    .registers 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 129
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeGetJpegSize(Landroid/media/Image;)I

    move-result p0

    return p0
.end method

.method public static getNativeContext(Landroid/media/Image;)J
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 134
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeGetNativeContext(Landroid/media/Image;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getNativeUtilVersion()I
    .registers 1

    .line 139
    invoke-static {}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeGetNativeUtilVersion()I

    move-result v0

    return v0
.end method

.method public static getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    # Patched: the stock nativeDetectSurfaceDimens() calls android::Surface::query()
    # through a hard-coded C++ vtable slot that is Surface::now() on AOSP 16, so it
    # returns garbage. Query through the NDK ANativeWindow API instead.
    const-string v1, "CAMSHIMPATCH"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/dfy/camshim/SurfaceSize;->get(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object v0

    if-eqz v0, :cond_camshim_fallback

    return-object v0

    :cond_camshim_fallback
    const-string v1, "CAMSHIMPATCH-FALLBACK"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 145
    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeDetectSurfaceDimens(Landroid/view/Surface;[I)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    .line 146
    new-instance p0, Landroid/util/Size;

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-direct {p0, v1, v0}, Landroid/util/Size;-><init>(II)V

    return-object p0
.end method

.method public static loadLibrary()V
    .registers 2

    .line 159
    sget-object v0, Lcom/samsung/android/camera/core2/util/NativeUtils;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "loadLibrary E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const-string v1, "nativeutils-jni"

    .line 160
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v1, "loadLibrary X"

    .line 161
    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private static native nativeConnectSurface(Landroid/view/Surface;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation
.end method

.method private static native nativeConvertFlexibleToNV21([Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;II[I[I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1",
            "var2",
            "var3",
            "var4",
            "var5"
        }
    .end annotation
.end method

.method private static native nativeCreatePrivateSurface(Landroid/view/Surface;)Landroid/view/Surface;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation
.end method

.method private static native nativeDetectSurfaceDimens(Landroid/view/Surface;[I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1"
        }
    .end annotation
.end method

.method private static native nativeDirectBufferProduceFrame(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;III)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1",
            "var2",
            "var3",
            "var4"
        }
    .end annotation
.end method

.method private static native nativeDisconnectSurface(Landroid/view/Surface;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation
.end method

.method private static native nativeGetBufferfromImage(Landroid/media/Image;)Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation
.end method

.method private static native nativeGetJpegFooterSize()I
.end method

.method private static native nativeGetJpegSize(Landroid/media/Image;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation
.end method

.method private static native nativeGetNativeContext(Landroid/media/Image;)J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation
.end method

.method private static native nativeGetNativeUtilVersion()I
.end method

.method private static native nativeProduceFrameWithNV21(Landroid/view/Surface;JII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1",
            "var2",
            "var3"
        }
    .end annotation
.end method

.method private static native nativeProduceFrameWithNV21FromBuffer(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;IIII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "buffer",
            "width",
            "height",
            "row_stride",
            "height_slice"
        }
    .end annotation
.end method

.method private static native nativeProduceFrameWithYuv420(Landroid/view/Surface;Landroid/media/Image;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "image"
        }
    .end annotation
.end method

.method private static native nativePutByteBufferFromImage(Landroid/media/Image;Ljava/nio/ByteBuffer;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "image",
            "buffer"
        }
    .end annotation
.end method

.method private static native nativePutByteBufferFromSurface(Landroid/view/Surface;Ljava/nio/ByteBuffer;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "buffer"
        }
    .end annotation
.end method

.method private static native nativeSetDequeueTimeout(Landroid/view/Surface;J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "timeout"
        }
    .end annotation
.end method

.method private static native nativeSetNextTimestamp(Landroid/view/Surface;J)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "timestamp"
        }
    .end annotation
.end method

.method private static native nativeSetScalingMode(Landroid/view/Surface;I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "scalingMode"
        }
    .end annotation
.end method

.method private static native nativeSetSurfaceDimens(Landroid/view/Surface;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1",
            "var2"
        }
    .end annotation
.end method

.method private static native nativeSetSurfaceFormat(Landroid/view/Surface;IZ)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1",
            "var2"
        }
    .end annotation
.end method

.method private static native nativeSetSurfaceOrientation(Landroid/view/Surface;II)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "var0",
            "var1",
            "var2"
        }
    .end annotation
.end method

.method public static produceFrame(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;III)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "pixelBuffer",
            "width",
            "height",
            "pixelFormat"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 165
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "width"

    .line 167
    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v0, "height"

    .line 168
    invoke-static {p3, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    .line 170
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/DirectBuffer;->remaining()I

    move-result v0

    invoke-static {}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeGetJpegFooterSize()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, -0x4

    const/16 v1, 0x21

    if-ne p4, v1, :cond_3f

    const/4 p2, 0x1

    .line 176
    invoke-static {p0, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->setSurfaceFormat(Landroid/view/Surface;I)V

    int-to-double p2, v0

    .line 178
    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-int p2, p2

    add-int/lit8 p2, p2, 0xf

    and-int/lit8 p2, p2, -0x10

    .line 180
    invoke-static {p0, p2, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->setSurfaceDimens(Landroid/view/Surface;II)V

    .line 181
    invoke-static {p0, p1, p2, p2, v1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeDirectBufferProduceFrame(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;III)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void

    .line 190
    :cond_3f
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeDirectBufferProduceFrame(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;III)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static produceFrameWithNV21(Landroid/view/Surface;JII)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "pixel",
            "width",
            "height"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 194
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "width"

    .line 196
    invoke-static {p3, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v0, "height"

    .line 197
    invoke-static {p4, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    .line 199
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeProduceFrameWithNV21(Landroid/view/Surface;JII)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static produceFrameWithNV21(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;IIII)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "buffer",
            "width",
            "height",
            "row_stride",
            "height_slice"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 203
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "width"

    .line 205
    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v0, "height"

    .line 206
    invoke-static {p3, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v0, "row_stride"

    .line 207
    invoke-static {p4, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v0, "height_slice"

    .line 208
    invoke-static {p5, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    .line 210
    invoke-static/range {p0 .. p5}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeProduceFrameWithNV21FromBuffer(Landroid/view/Surface;Lcom/samsung/android/camera/core2/util/DirectBuffer;IIII)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static produceFrameWithYuv420(Landroid/view/Surface;Landroid/media/Image;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "image"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 290
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeProduceFrameWithYuv420(Landroid/view/Surface;Landroid/media/Image;)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static putByteBufferFromImage(Landroid/media/Image;Ljava/nio/ByteBuffer;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "image",
            "buffer"
        }
    .end annotation

    .line 214
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    invoke-virtual {p0}, Landroid/media/Image;->getFormat()I

    move-result v0

    const/16 v1, 0x100

    if-eq v0, v1, :cond_28

    const/16 v1, 0x23

    if-eq v0, v1, :cond_28

    const/16 v1, 0x20

    if-eq v0, v1, :cond_28

    const/16 v1, 0x25

    if-eq v0, v1, :cond_28

    const v1, 0x44363159

    if-ne v0, v1, :cond_20

    goto :goto_28

    .line 226
    :cond_20
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "putByteBufferFromImage - Can only support YUV_420_888 or JPEG or RAW"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 222
    :cond_28
    :goto_28
    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativePutByteBufferFromImage(Landroid/media/Image;Ljava/nio/ByteBuffer;)I

    move-result p0

    if-nez p0, :cond_2f

    return-void

    .line 223
    :cond_2f
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "putByteBufferFromImage failed. buffer size problem?"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static putByteBufferFromSurface(Landroid/view/Surface;Ljava/nio/ByteBuffer;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "dstBuffer"
        }
    .end annotation

    .line 231
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativePutByteBufferFromSurface(Landroid/view/Surface;Ljava/nio/ByteBuffer;)I

    move-result p0

    if-nez p0, :cond_d

    return-void

    .line 234
    :cond_d
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "putBufferFromSurface failed. buffer size problem?"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setDequeueTimeout(Landroid/view/Surface;J)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "timeout"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 302
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    invoke-static {p0, p1, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetDequeueTimeout(Landroid/view/Surface;J)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setNextTimestamp(Landroid/view/Surface;J)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "timestamp"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 296
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    invoke-static {p0, p1, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetNextTimestamp(Landroid/view/Surface;J)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setScalingMode(Landroid/view/Surface;I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "mode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 239
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetScalingMode(Landroid/view/Surface;I)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setSurfaceDimens(Landroid/view/Surface;II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "width",
            "height"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 244
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "width"

    .line 245
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v0, "height"

    .line 246
    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    .line 247
    invoke-static {p0, p1, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetSurfaceDimens(Landroid/view/Surface;II)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setSurfaceFormat(Landroid/view/Surface;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "pixelFormat"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 251
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 252
    invoke-static {p0, p1, v0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetSurfaceFormat(Landroid/view/Surface;IZ)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setSurfaceFormat(Landroid/view/Surface;IZ)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "pixelFormat",
            "forDisplay"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 256
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    invoke-static {p0, p1, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetSurfaceFormat(Landroid/view/Surface;IZ)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setSurfaceOrientation(Landroid/view/Surface;II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "facing",
            "sensorOrientation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 261
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    invoke-static {p0, p1, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetSurfaceOrientation(Landroid/view/Surface;II)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method public static setSurfaceOrientation(Landroid/view/Surface;III)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "surface",
            "facing",
            "sensorOrientation",
            "flipMode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    .line 266
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_b

    const/4 v0, 0x2

    if-eq p3, v0, :cond_f

    goto :goto_10

    :cond_b
    add-int/lit16 p2, p2, 0xb4

    .line 273
    rem-int/lit16 p2, p2, 0x168

    :cond_f
    move p1, v1

    .line 276
    :goto_10
    invoke-static {p0, p1, p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->nativeSetSurfaceOrientation(Landroid/view/Surface;II)I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->throwOnError(I)I

    return-void
.end method

.method private static throwOnError(I)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "errorFlag"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;
        }
    .end annotation

    const/16 v0, -0x13

    if-eq p0, v0, :cond_24

    if-eqz p0, :cond_22

    if-ltz p0, :cond_9

    return p0

    .line 365
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_22
    const/4 p0, 0x0

    return p0

    .line 360
    :cond_24
    new-instance p0, Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;

    invoke-direct {p0}, Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException;-><init>()V

    throw p0
.end method
