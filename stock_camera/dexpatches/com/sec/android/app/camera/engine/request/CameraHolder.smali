.class public Lcom/sec/android/app/camera/engine/request/CameraHolder;
.super Ljava/lang/Object;
.source "CameraHolder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/engine/request/CameraHolder$CameraDeviceStateListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CameraHolder"


# instance fields
.field private final mCamDeviceList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/samsung/android/camera/core2/CamDevice;",
            ">;"
        }
    .end annotation
.end field

.field private final mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

.field private final mCameraDeviceStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

.field private final mCameraDeviceStateListener:Lcom/sec/android/app/camera/engine/request/CameraHolder$CameraDeviceStateListener;

.field private final mCapabilityList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/engine/request/CapabilityImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mNumberOfOpenRequest:I

.field private mPreviousCameraId:I

.field private mSeamlessZoomValueArray:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sec/android/app/camera/engine/request/CameraHolder$CameraDeviceStateListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "stateListener"
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceList:Landroid/util/SparseArray;

    .line 54
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCapabilityList:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mNumberOfOpenRequest:I

    const/4 v0, -0x1

    .line 57
    iput v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mPreviousCameraId:I

    .line 60
    new-instance v0, Lcom/sec/android/app/camera/engine/request/CameraHolder$1;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/engine/request/CameraHolder$1;-><init>(Lcom/sec/android/app/camera/engine/request/CameraHolder;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCameraDeviceStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    .line 104
    invoke-static {p1}, Lcom/samsung/android/camera/core2/device/CamDeviceManager;->getManager(Landroid/content/Context;)Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    .line 105
    iput-object p2, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCameraDeviceStateListener:Lcom/sec/android/app/camera/engine/request/CameraHolder$CameraDeviceStateListener;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/android/app/camera/engine/request/CameraHolder;)Landroid/util/SparseArray;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceList:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$100(Lcom/sec/android/app/camera/engine/request/CameraHolder;)Lcom/sec/android/app/camera/engine/request/CameraHolder$CameraDeviceStateListener;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCameraDeviceStateListener:Lcom/sec/android/app/camera/engine/request/CameraHolder$CameraDeviceStateListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/sec/android/app/camera/engine/request/CameraHolder;)I
    .registers 1

    .line 48
    iget p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mNumberOfOpenRequest:I

    return p0
.end method

.method static synthetic access$202(Lcom/sec/android/app/camera/engine/request/CameraHolder;I)I
    .registers 2

    .line 48
    iput p1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mNumberOfOpenRequest:I

    return p1
.end method

.method private calculateSeamlessZoomFactor(Landroid/util/SizeF;D)D
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sensorSize",
            "focalLength"
        }
    .end annotation

    .line 263
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceManager;->getCamCapability(Ljava/lang/String;)Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object p0

    .line 264
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamCapability;->getSensorInfoPhysicalSize()Landroid/util/SizeF;

    move-result-object v1

    .line 265
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamCapability;->getLensInfoAvailableFocalLengths()[F

    move-result-object p0

    aget p0, p0, v0

    float-to-double v2, p0

    .line 266
    invoke-virtual {v1}, Landroid/util/SizeF;->getWidth()F

    move-result p0

    float-to-double v0, p0

    div-double/2addr v0, v2

    invoke-virtual {p1}, Landroid/util/SizeF;->getWidth()F

    move-result p0

    float-to-double p0, p0

    div-double/2addr p0, p2

    div-double/2addr v0, p0

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    cmpg-double p0, v0, p0

    if-gez p0, :cond_33

    const-wide/high16 p0, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, p0

    .line 268
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    long-to-double p2, p2

    div-double/2addr p2, p0

    goto :goto_38

    .line 270
    :cond_33
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-double p2, p0

    :goto_38
    return-wide p2
.end method

.method private createSeamlessZoomValueArray()V
    .registers 10

    const-string v0, "CameraHolder"

    const-string v1, "createSeamlessZoomValueArray"

    .line 279
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceManager;->getCamCapability(Ljava/lang/String;)Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    .line 282
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getPhysicalCameraIds()Ljava/util/Set;

    move-result-object v1

    .line 284
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    if-nez v2, :cond_2b

    const-string v1, "createSeamlessZoomValueArray : Physical camera id set for seamless zoom is empty"

    .line 286
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 287
    fill-array-data v0, :array_6c

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mSeamlessZoomValueArray:[I

    goto :goto_6a

    .line 290
    :cond_2b
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mSeamlessZoomValueArray:[I

    .line 291
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 292
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    invoke-virtual {v4, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceManager;->getCamCapability(Ljava/lang/String;)Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v3

    .line 293
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/CamCapability;->getSensorInfoPhysicalSize()Landroid/util/SizeF;

    move-result-object v4

    .line 294
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/CamCapability;->getLensInfoAvailableFocalLengths()[F

    move-result-object v3

    aget v3, v3, v1

    float-to-double v5, v3

    .line 295
    invoke-direct {p0, v4, v5, v6}, Lcom/sec/android/app/camera/engine/request/CameraHolder;->calculateSeamlessZoomFactor(Landroid/util/SizeF;D)D

    move-result-wide v3

    .line 296
    iget-object v5, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mSeamlessZoomValueArray:[I

    add-int/lit8 v6, v2, 0x1

    const-wide v7, 0x408f400000000000L    # 1000.0

    mul-double/2addr v3, v7

    double-to-int v3, v3

    aput v3, v5, v2

    move v2, v6

    goto :goto_35

    .line 298
    :cond_65
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mSeamlessZoomValueArray:[I

    invoke-static {p0}, Ljava/util/Arrays;->sort([I)V

    :goto_6a
    return-void

    nop

    :array_6c
    .array-data 4
        0x3e8
        0x7d0
    .end array-data
.end method


# virtual methods
.method closeCamera(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "cameraId"
        }
    .end annotation

    const-string v0, "CameraHolder"

    const-string v1, "closeCamera"

    .line 196
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/request/CameraId;->getIdList(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->parallelStream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/sec/android/app/camera/engine/request/-$$Lambda$CameraHolder$KhDAPLu9qDQtybfVexPI_qAObd0;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/engine/request/-$$Lambda$CameraHolder$KhDAPLu9qDQtybfVexPI_qAObd0;-><init>(Lcom/sec/android/app/camera/engine/request/CameraHolder;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method getCameraDevice(I)Lcom/samsung/android/camera/core2/CamDevice;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraId"
        }
    .end annotation

    .line 215
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/request/CameraId;->getDeviceId(I)I

    move-result p1

    .line 216
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceList:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/camera/core2/CamDevice;

    if-nez p0, :cond_27

    .line 218
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Don\'t have prepared device, id = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CameraHolder"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :cond_27
    return-object p0
.end method

.method public declared-synchronized getCapability(I)Lcom/sec/android/app/camera/interfaces/Capability;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraId"
        }
    .end annotation

    monitor-enter p0

    .line 117
    :try_start_1
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/request/CameraId;->getDeviceId(I)I

    move-result p1

    # aosp-port: unknown Samsung virtual ids fall back to the main camera.
    const/16 v0, 0x3

    if-le p1, v0, :aosp_cap_ok

    const/4 p1, 0x0

    :aosp_cap_ok
    .line 118
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCapabilityList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8a

    const-string v0, "CameraHolder"

    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapability : add capability("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") - Start"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_94

    .line 122
    :try_start_2f
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceManager;->getCamCapability(Ljava/lang/String;)Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v2

    .line 123
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCapabilityList:Landroid/util/SparseArray;

    new-instance v4, Lcom/sec/android/app/camera/engine/request/CapabilityImpl;

    invoke-direct {v4, v2}, Lcom/sec/android/app/camera/engine/request/CapabilityImpl;-><init>(Lcom/samsung/android/camera/core2/CamCapability;)V

    invoke-virtual {v3, p1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const-string v2, "CameraHolder"

    .line 124
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCapability : add capability("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") - End ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_70
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_70} :catch_71
    .catch Lcom/samsung/android/camera/core2/exception/InvalidOperationException; {:try_start_2f .. :try_end_70} :catch_71
    .catchall {:try_start_2f .. :try_end_70} :catchall_94

    goto :goto_8a

    .line 126
    :catch_71
    :try_start_71
    # aosp-port: unknown camera id (Samsung virtual camera) -> fall back to the
    # main camera capability instead of crashing the whole app.
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCapabilityList:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/android/app/camera/interfaces/Capability;

    monitor-exit p0

    return-object v0

    .line 129
    :cond_8a
    :goto_8a
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCapabilityList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sec/android/app/camera/interfaces/Capability;
    :try_end_92
    .catchall {:try_start_71 .. :try_end_92} :catchall_94

    monitor-exit p0

    return-object p1

    :catchall_94
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getSeamlessZoomValueArray()[I
    .registers 3

    monitor-enter p0

    .line 140
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_SEAMLESS_ZOOM:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "CameraHolder"

    const-string v1, "getSeamlessZoomValueArray : Returned because seamless zoom is not supprted"

    .line 141
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_1e

    const/4 v0, 0x0

    .line 142
    monitor-exit p0

    return-object v0

    .line 144
    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mSeamlessZoomValueArray:[I

    if-nez v0, :cond_1a

    .line 145
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/request/CameraHolder;->createSeamlessZoomValueArray()V

    .line 147
    :cond_1a
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mSeamlessZoomValueArray:[I
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_1e

    monitor-exit p0

    return-object v0

    :catchall_1e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public synthetic lambda$closeCamera$0$CameraHolder(Ljava/lang/Integer;)V
    .registers 5

    .line 198
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/engine/request/CameraId;->getDeviceId(I)I

    move-result v0

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "closeCamera : cameraId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", deviceId = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CameraHolder"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceList:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/camera/core2/CamDevice;

    if-eqz p0, :cond_37

    .line 202
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamDevice;->close()V

    :cond_37
    return-void
.end method

.method openCamera(ILandroid/os/Handler;)V
    .registers 12

    # aosp-port: camera 21 is a Samsung virtual (dual) camera that the AOSP
    # provider does not expose; open the main camera instead.
    const/16 v0, 0x15

    if-ne p1, v0, :aosp_open_ok

    const/4 p1, 0x0

    :aosp_open_ok
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "cameraId",
            "handler"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    const-string v0, "CameraHolder"

    const-string v1, "openCamera"

    .line 234
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/request/CameraId;->getIdList(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mNumberOfOpenRequest:I

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-ne v1, v2, :cond_18

    .line 236
    iget v1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mPreviousCameraId:I

    goto :goto_19

    :cond_18
    move v1, v3

    :goto_19
    iput v1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mPreviousCameraId:I

    .line 238
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/request/CameraId;->getIdList(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_93

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 239
    invoke-static {v4}, Lcom/sec/android/app/camera/engine/request/CameraId;->getDeviceId(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 240
    iget v6, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mPreviousCameraId:I

    if-eq v6, v3, :cond_48

    invoke-static {v6}, Lcom/sec/android/app/camera/engine/request/CameraId;->getDeviceId(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_49

    :cond_48
    const/4 v6, 0x0

    .line 241
    :goto_49
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "openCamera : cameraId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ", deviceId = "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    :try_start_69
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCamDeviceManager:Lcom/samsung/android/camera/core2/device/CamDeviceManager;

    iget-object v7, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mCameraDeviceStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    invoke-virtual {v4, v5, v6, v7, p2}, Lcom/samsung/android/camera/core2/device/CamDeviceManager;->openCamDevice(Ljava/lang/String;Ljava/lang/String;Lcom/samsung/android/camera/core2/CamDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_70
    .catch Lcom/samsung/android/camera/core2/exception/InvalidOperationException; {:try_start_69 .. :try_end_70} :catch_71

    goto :goto_23

    :catch_71
    move-exception p0

    .line 246
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "openCamera failed : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    const/4 p2, 0x3

    invoke-direct {p1, p2, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(ILjava/lang/Throwable;)V

    throw p1

    .line 250
    :cond_93
    iget p2, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mNumberOfOpenRequest:I

    if-ne p2, v2, :cond_98

    goto :goto_99

    :cond_98
    move p1, v3

    :goto_99
    iput p1, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mPreviousCameraId:I

    return-void
.end method

.method public setCameraAudioRestriction(II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "cameraId",
            "mode"
        }
    .end annotation

    .line 159
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/request/CameraId;->getMainCameraId(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/request/CameraHolder;->getCameraDevice(I)Lcom/samsung/android/camera/core2/CamDevice;

    move-result-object p0

    const-string p1, "CameraHolder"

    if-nez p0, :cond_13

    const-string/jumbo p0, "setCameraAudioRestriction return : CamDevice is null"

    .line 161
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 165
    :cond_13
    :try_start_13
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/CamDevice;->setCameraAudioRestriction(I)V
    :try_end_16
    .catch Lcom/samsung/android/camera/core2/exception/CamAccessException; {:try_start_13 .. :try_end_16} :catch_17
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_13 .. :try_end_16} :catch_17

    goto :goto_33

    :catch_17
    move-exception p0

    .line 167
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v0, "setCameraAudioRestriction failed : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Landroid/util/AndroidException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_33
    return-void
.end method

.method public start()V
    .registers 1

    return-void
.end method

.method public stop()V
    .registers 2

    const/4 v0, -0x1

    .line 185
    iput v0, p0, Lcom/sec/android/app/camera/engine/request/CameraHolder;->mPreviousCameraId:I

    return-void
.end method
