.class Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;
.super Ljava/lang/Object;
.source "CamDeviceRepeatingStatePreview.java"

# interfaces
.implements Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;


# static fields
.field private static final WAITING_ON_READY_TIMEOUT:I = 0x64


# instance fields
.field private final TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

.field private final mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;


# direct methods
.method constructor <init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "RepeatingPreview"

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    .line 69
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    return-void
.end method

.method public static synthetic lambda$J2uISxxDLf4mjIJ423WGFLJpzrA(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    return-void
.end method

.method public static synthetic lambda$MRM4Te3UmsjwZqZZxLCiDtnFKDE(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V

    return-void
.end method

.method static synthetic lambda$setTrigger$0(Ljava/util/Map;Ljava/lang/Object;Landroid/hardware/camera2/CaptureRequest$Key;)V
    .registers 3

    .line 558
    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setTriggerInternal(Ljava/util/Map;Z)I
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "metaMap",
            "isHighSpeedRequests"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;Z)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 580
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    .line 581
    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 582
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getLatestPreviewStateCallback()Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    move-result-object v1

    .line 583
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v3, "can\'t find previewStateCallback on current session"

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 586
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2, p1, p2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createPreviewCaptureRequestList(Ljava/util/Map;Z)Ljava/util/List;

    move-result-object p1

    .line 592
    new-instance p2, Lcom/samsung/android/camera/core2/device/CamDevicePrevSingleCaptureCallback;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-direct {p2, v2, v1}, Lcom/samsung/android/camera/core2/device/CamDevicePrevSingleCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)V

    .line 597
    :try_start_25
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p1
    :try_end_2f
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_25 .. :try_end_2f} :catch_45
    .catch Ljava/lang/SecurityException; {:try_start_25 .. :try_end_2f} :catch_3e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_2f} :catch_35
    .catch Ljava/lang/IllegalStateException; {:try_start_25 .. :try_end_2f} :catch_35

    .line 606
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerCamDeviceCaptureCallback(Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback;)V

    return p1

    :catch_35
    move-exception p0

    .line 603
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, p2, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catch_3e
    move-exception p0

    .line 601
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw p1

    :catch_45
    move-exception p0

    .line 599
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1
.end method


# virtual methods
.method public applySettings()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "applySettings"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 89
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->restartPreviewRepeatingInternal()I

    move-result p0

    return p0
.end method

.method public final getId()I
    .registers 1

    const/4 p0, 0x1

    return p0
.end method

.method public restartPreviewRepeating()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "restartPreviewRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    .line 109
    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    :try_start_12
    const-string v1, "AbortCapture"

    .line 112
    invoke-static {v1}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V

    .line 114
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->IDLE:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V
    :try_end_21
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_12 .. :try_end_21} :catch_50
    .catch Ljava/lang/SecurityException; {:try_start_12 .. :try_end_21} :catch_49
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_21} :catch_40

    .line 116
    :try_start_21
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCamDeviceReadyLatchEnable()Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    const-wide/16 v1, 0x64

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_2e
    .catch Ljava/lang/InterruptedException; {:try_start_21 .. :try_end_2e} :catch_2f
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_21 .. :try_end_2e} :catch_50
    .catch Ljava/lang/SecurityException; {:try_start_21 .. :try_end_2e} :catch_49
    .catch Ljava/lang/IllegalStateException; {:try_start_21 .. :try_end_2e} :catch_40

    goto :goto_36

    .line 118
    :catch_2f
    :try_start_2f
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "restartPreviewRepeating - Interrupted while waiting latch."

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 120
    :goto_36
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V
    :try_end_39
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2f .. :try_end_39} :catch_50
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_39} :catch_49
    .catch Ljava/lang/IllegalStateException; {:try_start_2f .. :try_end_39} :catch_40

    .line 129
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->restartPreviewRepeatingInternal()I

    move-result p0

    return p0

    :catch_40
    move-exception p0

    .line 126
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v0, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v0

    :catch_49
    move-exception p0

    .line 124
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v0

    :catch_50
    move-exception p0

    .line 122
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v0
.end method

.method public setAePreCaptureTrigger(I)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "trigger"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 479
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "setAePreCaptureTrigger(%d)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 480
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v1

    if-eq v0, v1, :cond_2f

    .line 484
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 485
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_PRECAPTURE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    invoke-direct {p0, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->setTriggerInternal(Ljava/util/Map;Z)I

    move-result p0

    return p0

    .line 481
    :cond_2f
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v0, "sessionMode is highSpeed"

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public setAfAndAePreCaptureTrigger(II)I
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "afTrigger",
            "aePreCaptureTrigger"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 515
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string/jumbo v2, "setAfAndAePreCaptureTrigger(%d)(%d)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 516
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v1

    if-eq v0, v1, :cond_3f

    .line 520
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 521
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_PRECAPTURE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 524
    invoke-direct {p0, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->setTriggerInternal(Ljava/util/Map;Z)I

    move-result p0

    return p0

    .line 517
    :cond_3f
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "sessionMode is highSpeed"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public setAfTrigger(I)I
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "trigger"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string/jumbo v3, "setAfTrigger(%d)"

    invoke-static {v0, v3, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 456
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 457
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    sget-object p1, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v2

    if-ne p1, v2, :cond_2b

    goto :goto_2c

    :cond_2b
    move v1, v4

    :goto_2c
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->setTriggerInternal(Ljava/util/Map;Z)I

    move-result p0

    return p0
.end method

.method public setParameters(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "cameraDevice",
            "parameters"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 423
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string/jumbo v1, "setParameters(%s)"

    invoke-static {p0, v1, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 425
    :try_start_e
    invoke-static {p1, p2}, Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;->applyToCameraDevice(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V
    :try_end_11
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_e .. :try_end_11} :catch_22
    .catch Ljava/lang/SecurityException; {:try_start_e .. :try_end_11} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 431
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, p2, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catch_1b
    move-exception p0

    .line 429
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw p1

    :catch_22
    move-exception p0

    .line 427
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1
.end method

.method public setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)I
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "key",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_18

    .line 552
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v1

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/StringUtils;->deepToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const-string/jumbo v4, "setTrigger - %s : %s"

    invoke-static {v2, v4, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_20

    .line 554
    :cond_18
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v3, "setTrigger - empty"

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 557
    :goto_20
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 558
    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v3, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$ptobfCj7ZMwNVLx3t6egmKPY-mM;

    invoke-direct {v3, v2, p2}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$ptobfCj7ZMwNVLx3t6egmKPY-mM;-><init>(Ljava/util/Map;Ljava/lang/Object;)V

    invoke-virtual {p1, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 560
    sget-object p1, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object p2

    if-ne p1, p2, :cond_3c

    goto :goto_3d

    :cond_3c
    move v0, v1

    :goto_3d
    invoke-direct {p0, v2, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->setTriggerInternal(Ljava/util/Map;Z)I

    move-result p0

    return p0
.end method

.method public startBurstPicRecordRepeating(Ljava/util/List;)I
    .registers 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptionsList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 732
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v2

    .line 733
    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 735
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v3

    .line 736
    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 738
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getRecordRequestBuilderMap()Ljava/util/Map;

    move-result-object v12

    .line 739
    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v12, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 741
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getFirstRecordSurface()Landroid/view/Surface;

    move-result-object v4

    if-nez v4, :cond_3e

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSecondRecordSurface()Landroid/view/Surface;

    move-result-object v4

    if-eqz v4, :cond_34

    goto :goto_3e

    .line 742
    :cond_34
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v3, "recordSurface doesn\'t exist"

    invoke-direct {v1, v2, v3}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v1

    .line 745
    :cond_3e
    :goto_3e
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getBurstPictureCbMappingTable()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v13, v4

    check-cast v13, Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;

    .line 746
    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v5, "can\'t find burst picture callback on current session"

    invoke-static {v13, v4, v5}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 749
    sget-object v4, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureState()Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    move-result-object v5

    if-eq v4, v5, :cond_397

    .line 752
    sget-object v4, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v5

    if-ne v4, v5, :cond_38c

    .line 756
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-static/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPictureRequestTypeSetFrom(Ljava/util/List;)Ljava/util/EnumSet;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerPicImageReaderCallback(Ljava/util/EnumSet;)V

    .line 762
    :try_start_6f
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_REQUEST_BUILD_NUMBER:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 763
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 762
    invoke-static {v12, v4, v5, v6}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 764
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 765
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestInfoMappingTable()Ljava/util/Map;

    move-result-object v11

    .line 767
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10
    :try_end_93
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_6f .. :try_end_93} :catch_32c
    .catch Ljava/lang/SecurityException; {:try_start_6f .. :try_end_93} :catch_321
    .catch Ljava/lang/IllegalStateException; {:try_start_6f .. :try_end_93} :catch_314
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6f .. :try_end_93} :catch_314
    .catchall {:try_start_6f .. :try_end_93} :catchall_30f

    const/4 v4, 0x1

    move v9, v4

    const/4 v4, 0x0

    const/4 v8, 0x0

    :goto_97
    if-gt v9, v10, :cond_27b

    add-int/lit8 v5, v9, -0x1

    move-object/from16 v7, p1

    .line 769
    :try_start_9d
    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;
    :try_end_a4
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9d .. :try_end_a4} :catch_271
    .catch Ljava/lang/SecurityException; {:try_start_9d .. :try_end_a4} :catch_267
    .catch Ljava/lang/IllegalStateException; {:try_start_9d .. :try_end_a4} :catch_25d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9d .. :try_end_a4} :catch_25d
    .catchall {:try_start_9d .. :try_end_a4} :catchall_255

    .line 771
    :try_start_a4
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 772
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v16

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 773
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getOutputConfigurationList()Ljava/util/List;

    move-result-object v17

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 775
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v18

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 776
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v19

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 777
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v20
    :try_end_c2
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_a4 .. :try_end_c2} :catch_24d
    .catch Ljava/lang/SecurityException; {:try_start_a4 .. :try_end_c2} :catch_245
    .catch Ljava/lang/IllegalStateException; {:try_start_a4 .. :try_end_c2} :catch_23d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a4 .. :try_end_c2} :catch_23d
    .catchall {:try_start_a4 .. :try_end_c2} :catchall_236

    move-object v4, v6

    move-object v5, v12

    move-object v14, v6

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    move-object/from16 v16, v12

    move-object v12, v8

    move-object v8, v3

    move/from16 v17, v9

    move-object/from16 v9, v18

    move/from16 v18, v10

    move-object/from16 v10, v19

    move-object/from16 v19, v12

    move-object v12, v11

    move-object/from16 v11, v20

    .line 771
    :try_start_da
    invoke-virtual/range {v4 .. v11}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->addTarget(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)Landroid/util/Pair;

    move-result-object v10
    :try_end_de
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_da .. :try_end_de} :catch_234
    .catch Ljava/lang/SecurityException; {:try_start_da .. :try_end_de} :catch_232
    .catch Ljava/lang/IllegalStateException; {:try_start_da .. :try_end_de} :catch_230
    .catch Ljava/lang/IllegalArgumentException; {:try_start_da .. :try_end_de} :catch_230
    .catchall {:try_start_da .. :try_end_de} :catchall_22e

    .line 778
    :try_start_de
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getFirstRecordSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    iget-object v5, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$J2uISxxDLf4mjIJ423WGFLJpzrA;

    invoke-direct {v6, v5}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$J2uISxxDLf4mjIJ423WGFLJpzrA;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v4, v6}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 779
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSecondRecordSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    iget-object v5, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$J2uISxxDLf4mjIJ423WGFLJpzrA;

    invoke-direct {v6, v5}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$J2uISxxDLf4mjIJ423WGFLJpzrA;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v4, v6}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 781
    invoke-virtual {v14, v10}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->submitOptions(Landroid/util/Pair;)Ljava/util/Map;

    move-result-object v4

    .line 782
    iget-object v5, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v11

    .line 783
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_124
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_170

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 784
    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "restore oldOption key : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " value : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 785
    iget-object v6, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v7, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v7, v8, v5}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_124

    .line 788
    :cond_170
    new-instance v9, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;

    .line 790
    invoke-virtual {v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getRequestedPicSeriesTargetCnt()I

    move-result v5

    invoke-virtual {v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v6

    new-instance v7, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;

    .line 792
    invoke-virtual {v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v4

    if-eqz v4, :cond_18f

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailCbMappingTable()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    goto :goto_190

    :cond_18f
    const/4 v4, 0x0

    .line 793
    :goto_190
    invoke-virtual {v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicDepthRequested()Z

    move-result v8

    if-eqz v8, :cond_1a3

    iget-object v8, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v8}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthCbMappingTable()Ljava/util/Map;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;

    goto :goto_1a4

    :cond_1a3
    const/4 v8, 0x0

    :goto_1a4
    invoke-direct {v7, v13, v4, v8}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;-><init>(Ljava/lang/Object;Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;)V

    move-object v4, v9

    move/from16 v8, v17

    move-object/from16 v20, v2

    move-object v2, v9

    move/from16 v9, v18

    invoke-direct/range {v4 .. v9}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;-><init>(IZLcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;II)V

    .line 788
    invoke-interface {v12, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 801
    invoke-interface {v15, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 802
    iget-object v2, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 804
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 805
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 806
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object v4, v14

    move-object v6, v3

    .line 802
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 807
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getFirstRecordSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    iget-object v4, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;

    invoke-direct {v5, v4}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v2, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 808
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSecondRecordSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    iget-object v4, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;

    invoke-direct {v5, v4}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v2, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_206
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_de .. :try_end_206} :catch_227
    .catch Ljava/lang/SecurityException; {:try_start_de .. :try_end_206} :catch_220
    .catch Ljava/lang/IllegalStateException; {:try_start_de .. :try_end_206} :catch_219
    .catch Ljava/lang/IllegalArgumentException; {:try_start_de .. :try_end_206} :catch_219
    .catchall {:try_start_de .. :try_end_206} :catchall_213

    add-int/lit8 v9, v17, 0x1

    move-object v8, v10

    move-object v11, v12

    move-object v4, v14

    move-object/from16 v12, v16

    move/from16 v10, v18

    move-object/from16 v2, v20

    goto/16 :goto_97

    :catchall_213
    move-exception v0

    move-object v2, v0

    move-object v4, v14

    move-object v14, v10

    goto/16 :goto_33b

    :catch_219
    move-exception v0

    move-object v2, v0

    move-object/from16 v21, v14

    move-object v14, v10

    goto/16 :goto_319

    :catch_220
    move-exception v0

    move-object v2, v0

    move-object/from16 v21, v14

    move-object v14, v10

    goto/16 :goto_326

    :catch_227
    move-exception v0

    move-object v2, v0

    move-object/from16 v21, v14

    move-object v14, v10

    goto/16 :goto_331

    :catchall_22e
    move-exception v0

    goto :goto_23a

    :catch_230
    move-exception v0

    goto :goto_241

    :catch_232
    move-exception v0

    goto :goto_249

    :catch_234
    move-exception v0

    goto :goto_251

    :catchall_236
    move-exception v0

    move-object v14, v6

    move-object/from16 v19, v8

    :goto_23a
    move-object v2, v0

    move-object v4, v14

    goto :goto_259

    :catch_23d
    move-exception v0

    move-object v14, v6

    move-object/from16 v19, v8

    :goto_241
    move-object v2, v0

    move-object/from16 v21, v14

    goto :goto_263

    :catch_245
    move-exception v0

    move-object v14, v6

    move-object/from16 v19, v8

    :goto_249
    move-object v2, v0

    move-object/from16 v21, v14

    goto :goto_26d

    :catch_24d
    move-exception v0

    move-object v14, v6

    move-object/from16 v19, v8

    :goto_251
    move-object v2, v0

    move-object/from16 v21, v14

    goto :goto_277

    :catchall_255
    move-exception v0

    move-object/from16 v19, v8

    move-object v2, v0

    :goto_259
    move-object/from16 v14, v19

    goto/16 :goto_33b

    :catch_25d
    move-exception v0

    move-object/from16 v19, v8

    move-object v2, v0

    move-object/from16 v21, v4

    :goto_263
    move-object/from16 v14, v19

    goto/16 :goto_319

    :catch_267
    move-exception v0

    move-object/from16 v19, v8

    move-object v2, v0

    move-object/from16 v21, v4

    :goto_26d
    move-object/from16 v14, v19

    goto/16 :goto_326

    :catch_271
    move-exception v0

    move-object/from16 v19, v8

    move-object v2, v0

    move-object/from16 v21, v4

    :goto_277
    move-object/from16 v14, v19

    goto/16 :goto_331

    :cond_27b
    move-object/from16 v20, v2

    move-object/from16 v19, v8

    .line 810
    :try_start_27f
    new-instance v2, Lcom/samsung/android/camera/core2/device/CamDeviceBurstPicRecordCaptureCallback;

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-direct {v2, v5, v13, v15}, Lcom/samsung/android/camera/core2/device/CamDeviceBurstPicRecordCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;Ljava/util/List;)V

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 812
    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v5

    move-object/from16 v6, v20

    .line 810
    invoke-virtual {v6, v15, v2, v5}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v2
    :try_end_292
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_27f .. :try_end_292} :catch_308
    .catch Ljava/lang/SecurityException; {:try_start_27f .. :try_end_292} :catch_301
    .catch Ljava/lang/IllegalStateException; {:try_start_27f .. :try_end_292} :catch_2fa
    .catch Ljava/lang/IllegalArgumentException; {:try_start_27f .. :try_end_292} :catch_2fa
    .catchall {:try_start_27f .. :try_end_292} :catchall_2f5

    if-eqz v19, :cond_2e4

    if-eqz v4, :cond_2e4

    move-object/from16 v14, v19

    .line 821
    iget-object v5, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 823
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 824
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 825
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object v6, v3

    .line 821
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 826
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getFirstRecordSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    iget-object v4, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;

    invoke-direct {v5, v4}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v3, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 827
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSecondRecordSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    iget-object v4, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;

    invoke-direct {v5, v4}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v3, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 831
    :cond_2e4
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    sget-object v4, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    invoke-virtual {v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V

    .line 832
    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getRepeatingBurstPicRecord()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    return v2

    :catchall_2f5
    move-exception v0

    move-object/from16 v14, v19

    move-object v2, v0

    goto :goto_33b

    :catch_2fa
    move-exception v0

    move-object/from16 v14, v19

    move-object v2, v0

    move-object/from16 v21, v4

    goto :goto_319

    :catch_301
    move-exception v0

    move-object/from16 v14, v19

    move-object v2, v0

    move-object/from16 v21, v4

    goto :goto_326

    :catch_308
    move-exception v0

    move-object/from16 v14, v19

    move-object v2, v0

    move-object/from16 v21, v4

    goto :goto_331

    :catchall_30f
    move-exception v0

    move-object v2, v0

    const/4 v4, 0x0

    const/4 v14, 0x0

    goto :goto_33b

    :catch_314
    move-exception v0

    move-object v2, v0

    const/4 v14, 0x0

    const/16 v21, 0x0

    .line 818
    :goto_319
    :try_start_319
    new-instance v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v5, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v4, v5, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v4

    :catch_321
    move-exception v0

    move-object v2, v0

    const/4 v14, 0x0

    const/16 v21, 0x0

    .line 816
    :goto_326
    new-instance v4, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v4, v2}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v4

    :catch_32c
    move-exception v0

    move-object v2, v0

    const/4 v14, 0x0

    const/16 v21, 0x0

    .line 814
    :goto_331
    new-instance v4, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v4, v2}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v4
    :try_end_337
    .catchall {:try_start_319 .. :try_end_337} :catchall_337

    :catchall_337
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v21

    :goto_33b
    if-eqz v14, :cond_38b

    if-eqz v4, :cond_38b

    .line 821
    iget-object v5, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 823
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 824
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 825
    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object v6, v3

    .line 821
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 826
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getFirstRecordSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    iget-object v4, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;

    invoke-direct {v5, v4}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v3, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 827
    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSecondRecordSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    iget-object v3, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;

    invoke-direct {v4, v3}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceRepeatingStatePreview$MRM4Te3UmsjwZqZZxLCiDtnFKDE;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {v1, v4}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 829
    :cond_38b
    throw v2

    .line 753
    :cond_38c
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v3, "sessionMode is not default"

    invoke-direct {v1, v2, v3}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v1

    .line 750
    :cond_397
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v3, "pending capture request exist"

    invoke-direct {v1, v2, v3}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v1
.end method

.method public startBurstPictureRepeating(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I
    .registers 23
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptions"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v10, p1

    .line 633
    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v10, v2, v3

    const-string/jumbo v3, "startBurstPictureRepeating requestOptions : %s"

    invoke-static {v0, v3, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 635
    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    .line 636
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 638
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v11

    .line 639
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v11, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 641
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestBuilderMap()Ljava/util/Map;

    move-result-object v3

    .line 642
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v3, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 644
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getBurstPictureCbMappingTable()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;

    .line 645
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v4, "can\'t find burst picture callback on current session"

    invoke-static {v12, v2, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 648
    sget-object v2, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureState()Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    move-result-object v4

    if-eq v2, v4, :cond_1cd

    .line 651
    sget-object v2, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v4

    if-ne v2, v4, :cond_1c2

    .line 656
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v2

    const/4 v13, 0x0

    if-eqz v2, :cond_77

    .line 657
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailCbMappingTable()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    .line 658
    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v5, "can\'t find thumbnail callback on current session"

    invoke-static {v2, v4, v5}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    move-object v14, v2

    goto :goto_78

    :cond_77
    move-object v14, v13

    .line 662
    :goto_78
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPictureRequestTypeSet()Ljava/util/EnumSet;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerPicImageReaderCallback(Ljava/util/EnumSet;)V

    .line 667
    :try_start_81
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_REQUEST_BUILD_NUMBER:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 668
    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 667
    invoke-static {v3, v2, v4, v5}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 669
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 670
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v4

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 671
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getOutputConfigurationList()Ljava/util/List;

    move-result-object v5

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 673
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 674
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 675
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object/from16 v2, p1

    move-object v6, v11

    .line 669
    invoke-virtual/range {v2 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->addTarget(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)Landroid/util/Pair;

    move-result-object v2
    :try_end_bb
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_81 .. :try_end_bb} :catch_19c
    .catch Ljava/lang/SecurityException; {:try_start_81 .. :try_end_bb} :catch_195
    .catch Ljava/lang/IllegalStateException; {:try_start_81 .. :try_end_bb} :catch_18c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_81 .. :try_end_bb} :catch_18c
    .catchall {:try_start_81 .. :try_end_bb} :catchall_18a

    .line 677
    :try_start_bb
    invoke-virtual {v10, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->submitOptions(Landroid/util/Pair;)Ljava/util/Map;

    move-result-object v3

    .line 679
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v4

    .line 680
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_cf
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 681
    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "restore oldOption key : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " value : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 682
    iget-object v6, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v7, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v7, v8, v5}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_cf

    .line 684
    :cond_11b
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestInfoMappingTable()Ljava/util/Map;

    move-result-object v3

    new-instance v5, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;

    .line 685
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getRequestedPicSeriesTargetCnt()I

    move-result v16

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v17

    new-instance v6, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;

    invoke-direct {v6, v12, v14, v13}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;-><init>(Ljava/lang/Object;Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;)V

    const/16 v19, 0x1

    const/16 v20, 0x1

    move-object v15, v5

    move-object/from16 v18, v6

    invoke-direct/range {v15 .. v20}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;-><init>(IZLcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;II)V

    .line 684
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    new-instance v3, Lcom/samsung/android/camera/core2/device/CamDeviceBurstPicCaptureCallback;

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-direct {v3, v5, v12, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceBurstPicCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;Landroid/hardware/camera2/CaptureRequest;)V

    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 694
    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v5

    .line 693
    invoke-virtual {v0, v4, v3, v5}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v0
    :try_end_14e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_bb .. :try_end_14e} :catch_187
    .catch Ljava/lang/SecurityException; {:try_start_bb .. :try_end_14e} :catch_184
    .catch Ljava/lang/IllegalStateException; {:try_start_bb .. :try_end_14e} :catch_181
    .catch Ljava/lang/IllegalArgumentException; {:try_start_bb .. :try_end_14e} :catch_181
    .catchall {:try_start_bb .. :try_end_14e} :catchall_17e

    if-eqz v2, :cond_16d

    .line 703
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v3, v2

    check-cast v3, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 705
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v5

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 706
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v6

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 707
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v7

    move-object/from16 v2, p1

    move-object v4, v11

    .line 703
    invoke-virtual/range {v2 .. v7}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 711
    :cond_16d
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    sget-object v3, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V

    .line 712
    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getRepeatingStatePicture()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    return v0

    :catchall_17e
    move-exception v0

    move-object v13, v2

    goto :goto_1a3

    :catch_181
    move-exception v0

    move-object v13, v2

    goto :goto_18d

    :catch_184
    move-exception v0

    move-object v13, v2

    goto :goto_196

    :catch_187
    move-exception v0

    move-object v13, v2

    goto :goto_19d

    :catchall_18a
    move-exception v0

    goto :goto_1a3

    :catch_18c
    move-exception v0

    .line 700
    :goto_18d
    :try_start_18d
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v2, v3, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v2

    :catch_195
    move-exception v0

    .line 698
    :goto_196
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v2

    :catch_19c
    move-exception v0

    .line 696
    :goto_19d
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v2
    :try_end_1a3
    .catchall {:try_start_18d .. :try_end_1a3} :catchall_18a

    :goto_1a3
    if-eqz v13, :cond_1c1

    .line 703
    iget-object v2, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 705
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v4

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 706
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v5

    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 707
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v6

    move-object/from16 v1, p1

    move-object v3, v11

    .line 703
    invoke-virtual/range {v1 .. v6}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 709
    :cond_1c1
    throw v0

    .line 652
    :cond_1c2
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v2, "sessionMode is not default"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0

    .line 649
    :cond_1cd
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v2, "pending capture request exist"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0
.end method

.method public stopRepeating()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    .line 149
    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 151
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getRepeatingStateStopped()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    :try_start_1c
    const-string v1, "AbortCapture"

    .line 153
    invoke-static {v1}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->IDLE:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V

    .line 156
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V
    :try_end_2e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1c .. :try_end_2e} :catch_3f
    .catch Ljava/lang/SecurityException; {:try_start_1c .. :try_end_2e} :catch_38
    .catch Ljava/lang/IllegalStateException; {:try_start_1c .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 162
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v0, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v0

    :catch_38
    move-exception p0

    .line 160
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v0

    :catch_3f
    move-exception p0

    .line 158
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v0
.end method

.method public takeMultiPicture(Ljava/util/List;)I
    .registers 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptionsList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 189
    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    .line 190
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 192
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestBuilderMap()Ljava/util/Map;

    move-result-object v2

    .line 193
    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 195
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMultiPictureCbMappingTable()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;

    .line 196
    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v4, "can\'t find multi picture callback on current session"

    invoke-static {v11, v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 199
    sget-object v3, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v4

    if-ne v3, v4, :cond_2fc

    .line 202
    sget-object v3, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureState()Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    move-result-object v4

    if-eq v3, v4, :cond_2f2

    .line 207
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewRequestCnt()I

    move-result v3

    if-lez v3, :cond_50

    .line 208
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v3

    :goto_4e
    move-object v13, v3

    goto :goto_6c

    .line 209
    :cond_50
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewCbRequestCnt()I

    move-result v3

    if-lez v3, :cond_6b

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewImageReader()Landroid/media/ImageReader;

    move-result-object v3

    if-eqz v3, :cond_6b

    .line 210
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewImageReader()Landroid/media/ImageReader;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    goto :goto_4e

    :cond_6b
    const/4 v13, 0x0

    .line 213
    :goto_6c
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-static/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPictureRequestTypeSetFrom(Ljava/util/List;)Ljava/util/EnumSet;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerPicImageReaderCallback(Ljava/util/EnumSet;)V

    .line 216
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getLatestPreviewTimestamp()J

    move-result-wide v3

    .line 217
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "takeMultiPicture - latestPreviewTimestamp : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 221
    :try_start_94
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_REQUEST_BUILD_NUMBER:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v7, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 222
    invoke-virtual {v7}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 221
    invoke-static {v2, v5, v6, v7}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 223
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_LATEST_PREVIEW_TIMESTAMP:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 224
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 223
    invoke-static {v2, v5, v6, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 225
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 226
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestInfoMappingTable()Ljava/util/Map;

    move-result-object v15
    :try_end_c3
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_94 .. :try_end_c3} :catch_2c5
    .catch Ljava/lang/SecurityException; {:try_start_94 .. :try_end_c3} :catch_2bb
    .catch Ljava/lang/IllegalStateException; {:try_start_94 .. :try_end_c3} :catch_2af
    .catch Ljava/lang/IllegalArgumentException; {:try_start_94 .. :try_end_c3} :catch_2af
    .catchall {:try_start_94 .. :try_end_c3} :catchall_2ab

    const/4 v3, 0x1

    move v10, v3

    const/4 v4, 0x0

    const/4 v9, 0x0

    .line 228
    :goto_c7
    :try_start_c7
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3
    :try_end_cb
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_c7 .. :try_end_cb} :catch_2a5
    .catch Ljava/lang/SecurityException; {:try_start_c7 .. :try_end_cb} :catch_29f
    .catch Ljava/lang/IllegalStateException; {:try_start_c7 .. :try_end_cb} :catch_299
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c7 .. :try_end_cb} :catch_299
    .catchall {:try_start_c7 .. :try_end_cb} :catchall_295

    if-gt v10, v3, :cond_234

    add-int/lit8 v3, v10, -0x1

    move-object/from16 v8, p1

    .line 229
    :try_start_d1
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    # aosp-port: dynamic-shot builds five options and only the first one asks
    # for FIRST_COMP (the trimmed maker config leaves the rest without any
    # picture type).  Submitting those empty options fails with "Each request
    # must have at least one Surface target", so skip them.
    invoke-virtual {v7}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPictureRequestTypeSet()Ljava/util/EnumSet;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/EnumSet;->isEmpty()Z

    move-result v3

    # isEmpty()==false (v3==0) -> keep going; isEmpty()==true -> skip
    if-eqz v3, :aosp_opt_has_targets

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_c7

    :aosp_opt_has_targets
    :try_end_d8
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_d1 .. :try_end_d8} :catch_22b
    .catch Ljava/lang/SecurityException; {:try_start_d1 .. :try_end_d8} :catch_222
    .catch Ljava/lang/IllegalStateException; {:try_start_d1 .. :try_end_d8} :catch_219
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d1 .. :try_end_d8} :catch_219
    .catchall {:try_start_d1 .. :try_end_d8} :catchall_212

    .line 231
    :try_start_d8
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 232
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 233
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getOutputConfigurationList()Ljava/util/List;

    move-result-object v6

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 235
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v16

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 236
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v17

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 237
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v18
    :try_end_f6
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_d8 .. :try_end_f6} :catch_20b
    .catch Ljava/lang/SecurityException; {:try_start_d8 .. :try_end_f6} :catch_204
    .catch Ljava/lang/IllegalStateException; {:try_start_d8 .. :try_end_f6} :catch_1fd
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d8 .. :try_end_f6} :catch_1fd
    .catchall {:try_start_d8 .. :try_end_f6} :catchall_1f7

    move-object v3, v7

    move-object v4, v2

    move-object v12, v7

    move-object v7, v13

    move-object/from16 v8, v16

    move-object/from16 v20, v9

    move-object/from16 v9, v17

    move/from16 v16, v10

    move-object/from16 v10, v18

    .line 231
    :try_start_104
    invoke-virtual/range {v3 .. v10}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->addTarget(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)Landroid/util/Pair;

    move-result-object v3
    :try_end_108
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_104 .. :try_end_108} :catch_1f5
    .catch Ljava/lang/SecurityException; {:try_start_104 .. :try_end_108} :catch_1f3
    .catch Ljava/lang/IllegalStateException; {:try_start_104 .. :try_end_108} :catch_1f1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_104 .. :try_end_108} :catch_1f1
    .catchall {:try_start_104 .. :try_end_108} :catchall_1ef

    .line 239
    :try_start_108
    invoke-virtual {v12, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->submitOptions(Landroid/util/Pair;)Ljava/util/Map;

    move-result-object v10

    .line 240
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v9

    .line 246
    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    new-instance v8, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;

    .line 249
    invoke-virtual {v12}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getRequestedPicSeriesTargetCnt()I

    move-result v5

    new-instance v7, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;

    .line 251
    invoke-virtual {v12}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v4

    if-eqz v4, :cond_132

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailCbMappingTable()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    goto :goto_133

    :cond_132
    const/4 v4, 0x0

    .line 252
    :goto_133
    invoke-virtual {v12}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicDepthRequested()Z

    move-result v17

    if-eqz v17, :cond_146

    iget-object v6, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthCbMappingTable()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;

    goto :goto_147

    :cond_146
    const/4 v6, 0x0

    :goto_147
    invoke-direct {v7, v11, v4, v6}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;-><init>(Ljava/lang/Object;Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;)V

    .line 254
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v18

    move-object v4, v8

    const/4 v6, 0x0

    move-object/from16 v21, v8

    move/from16 v8, v16

    move-object/from16 v17, v0

    move-object v0, v9

    move/from16 v9, v18

    invoke-direct/range {v4 .. v9}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;-><init>(IZLcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;II)V

    move-object/from16 v4, v21

    .line 247
    invoke-interface {v15, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_169
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 257
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "restore oldOption key : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " value : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 258
    iget-object v5, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v6, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v6, v7, v4}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_169

    .line 261
    :cond_1b5
    iget-object v0, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 263
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 264
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 265
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object v4, v12

    move-object v6, v13

    .line 261
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V
    :try_end_1d1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_108 .. :try_end_1d1} :catch_1e9
    .catch Ljava/lang/SecurityException; {:try_start_108 .. :try_end_1d1} :catch_1e3
    .catch Ljava/lang/IllegalStateException; {:try_start_108 .. :try_end_1d1} :catch_1dd
    .catch Ljava/lang/IllegalArgumentException; {:try_start_108 .. :try_end_1d1} :catch_1dd
    .catchall {:try_start_108 .. :try_end_1d1} :catchall_1d9

    add-int/lit8 v10, v16, 0x1

    move-object v9, v3

    move-object v4, v12

    move-object/from16 v0, v17

    goto/16 :goto_c7

    :catchall_1d9
    move-exception v0

    move-object v4, v12

    goto/16 :goto_297

    :catch_1dd
    move-exception v0

    move-object/from16 v19, v12

    move-object v12, v3

    goto/16 :goto_2b3

    :catch_1e3
    move-exception v0

    move-object/from16 v19, v12

    move-object v12, v3

    goto/16 :goto_2bf

    :catch_1e9
    move-exception v0

    move-object/from16 v19, v12

    move-object v12, v3

    goto/16 :goto_2c9

    :catchall_1ef
    move-exception v0

    goto :goto_1fb

    :catch_1f1
    move-exception v0

    goto :goto_201

    :catch_1f3
    move-exception v0

    goto :goto_208

    :catch_1f5
    move-exception v0

    goto :goto_20f

    :catchall_1f7
    move-exception v0

    move-object v12, v7

    move-object/from16 v20, v9

    :goto_1fb
    move-object v4, v12

    goto :goto_215

    :catch_1fd
    move-exception v0

    move-object v12, v7

    move-object/from16 v20, v9

    :goto_201
    move-object/from16 v19, v12

    goto :goto_21e

    :catch_204
    move-exception v0

    move-object v12, v7

    move-object/from16 v20, v9

    :goto_208
    move-object/from16 v19, v12

    goto :goto_227

    :catch_20b
    move-exception v0

    move-object v12, v7

    move-object/from16 v20, v9

    :goto_20f
    move-object/from16 v19, v12

    goto :goto_230

    :catchall_212
    move-exception v0

    move-object/from16 v20, v9

    :goto_215
    move-object/from16 v12, v20

    goto/16 :goto_2d2

    :catch_219
    move-exception v0

    move-object/from16 v20, v9

    move-object/from16 v19, v4

    :goto_21e
    move-object/from16 v12, v20

    goto/16 :goto_2b3

    :catch_222
    move-exception v0

    move-object/from16 v20, v9

    move-object/from16 v19, v4

    :goto_227
    move-object/from16 v12, v20

    goto/16 :goto_2bf

    :catch_22b
    move-exception v0

    move-object/from16 v20, v9

    move-object/from16 v19, v4

    :goto_230
    move-object/from16 v12, v20

    goto/16 :goto_2c9

    :cond_234
    move-object/from16 v17, v0

    move-object/from16 v20, v9

    .line 267
    :try_start_238
    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_LATEST_PREVIEW_TIMESTAMP:Landroid/hardware/camera2/CaptureRequest$Key;

    const-wide/16 v5, 0x0

    .line 268
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 267
    invoke-static {v2, v0, v3, v5}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 269
    new-instance v0, Lcom/samsung/android/camera/core2/device/CamDeviceMultiPicCaptureCallback;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-direct {v0, v2, v11}, Lcom/samsung/android/camera/core2/device/CamDeviceMultiPicCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;)V

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 270
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureCallbackHandler()Landroid/os/Handler;

    move-result-object v2

    move-object/from16 v3, v17

    .line 269
    invoke-virtual {v3, v14, v0, v2}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v0
    :try_end_25c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_238 .. :try_end_25c} :catch_291
    .catch Ljava/lang/SecurityException; {:try_start_238 .. :try_end_25c} :catch_28d
    .catch Ljava/lang/IllegalStateException; {:try_start_238 .. :try_end_25c} :catch_289
    .catch Ljava/lang/IllegalArgumentException; {:try_start_238 .. :try_end_25c} :catch_289
    .catchall {:try_start_238 .. :try_end_25c} :catchall_285

    move-object/from16 v3, v20

    if-eqz v3, :cond_27d

    if-eqz v4, :cond_27d

    .line 279
    iget-object v2, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 281
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 282
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 283
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object v6, v13

    .line 279
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 287
    :cond_27d
    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    sget-object v2, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V

    return v0

    :catchall_285
    move-exception v0

    move-object/from16 v3, v20

    goto :goto_297

    :catch_289
    move-exception v0

    move-object/from16 v3, v20

    goto :goto_29b

    :catch_28d
    move-exception v0

    move-object/from16 v3, v20

    goto :goto_2a1

    :catch_291
    move-exception v0

    move-object/from16 v3, v20

    goto :goto_2a7

    :catchall_295
    move-exception v0

    move-object v3, v9

    :goto_297
    move-object v12, v3

    goto :goto_2d2

    :catch_299
    move-exception v0

    move-object v3, v9

    :goto_29b
    move-object v12, v3

    move-object/from16 v19, v4

    goto :goto_2b3

    :catch_29f
    move-exception v0

    move-object v3, v9

    :goto_2a1
    move-object v12, v3

    move-object/from16 v19, v4

    goto :goto_2bf

    :catch_2a5
    move-exception v0

    move-object v3, v9

    :goto_2a7
    move-object v12, v3

    move-object/from16 v19, v4

    goto :goto_2c9

    :catchall_2ab
    move-exception v0

    const/4 v4, 0x0

    const/4 v12, 0x0

    goto :goto_2d2

    :catch_2af
    move-exception v0

    const/4 v12, 0x0

    const/16 v19, 0x0

    .line 276
    :goto_2b3
    :try_start_2b3
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v2, v3, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v2

    :catch_2bb
    move-exception v0

    const/4 v12, 0x0

    const/16 v19, 0x0

    .line 274
    :goto_2bf
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v2

    :catch_2c5
    move-exception v0

    const/4 v12, 0x0

    const/16 v19, 0x0

    .line 272
    :goto_2c9
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v2
    :try_end_2cf
    .catchall {:try_start_2b3 .. :try_end_2cf} :catchall_2cf

    :catchall_2cf
    move-exception v0

    move-object/from16 v4, v19

    :goto_2d2
    if-eqz v12, :cond_2f1

    if-eqz v4, :cond_2f1

    .line 279
    iget-object v2, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 281
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 282
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 283
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object v6, v13

    .line 279
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 285
    :cond_2f1
    throw v0

    .line 203
    :cond_2f2
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v2, "pending capture request exist"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0

    .line 200
    :cond_2fc
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v2, "sessionMode is not default"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0
.end method

.method public takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I
    .registers 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptions"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 314
    iget-object v0, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    .line 315
    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 317
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestBuilderMap()Ljava/util/Map;

    move-result-object v2

    .line 318
    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 320
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureCbMappingTable()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

    .line 321
    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v4, "can\'t find picture callback on current session"

    invoke-static {v11, v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 324
    sget-object v3, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v4

    if-ne v3, v4, :cond_221

    .line 329
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v3

    const/4 v12, 0x0

    if-eqz v3, :cond_52

    .line 330
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailCbMappingTable()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    .line 331
    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v5, "can\'t find thumbnail callback on current session"

    invoke-static {v3, v4, v5}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    move-object v13, v3

    goto :goto_53

    :cond_52
    move-object v13, v12

    .line 335
    :goto_53
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicDepthRequested()Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 336
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthCbMappingTable()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;

    .line 337
    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v5, "can\'t find pictureDepth callback on current session"

    invoke-static {v3, v4, v5}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    move-object v14, v3

    goto :goto_6f

    :cond_6e
    move-object v14, v12

    .line 342
    :goto_6f
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewRequestCnt()I

    move-result v3

    if-lez v3, :cond_7f

    .line 343
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v3

    :goto_7d
    move-object v15, v3

    goto :goto_9b

    .line 344
    :cond_7f
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewCbRequestCnt()I

    move-result v3

    if-lez v3, :cond_9a

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewImageReader()Landroid/media/ImageReader;

    move-result-object v3

    if-eqz v3, :cond_9a

    .line 345
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getMainPreviewImageReader()Landroid/media/ImageReader;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    goto :goto_7d

    :cond_9a
    move-object v15, v12

    .line 348
    :goto_9b
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPictureRequestTypeSet()Ljava/util/EnumSet;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerPicImageReaderCallback(Ljava/util/EnumSet;)V

    .line 351
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getLatestPreviewTimestamp()J

    move-result-wide v3

    .line 352
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "takePicture - latestPreviewTimestamp : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 355
    :try_start_c3
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_REQUEST_BUILD_NUMBER:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v7, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 356
    invoke-virtual {v7}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 355
    invoke-static {v2, v5, v6, v7}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 357
    iget-object v5, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_LATEST_PREVIEW_TIMESTAMP:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 358
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 357
    invoke-static {v2, v5, v6, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 359
    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 360
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 361
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getOutputConfigurationList()Ljava/util/List;

    move-result-object v6

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 363
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v8

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 364
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    iget-object v3, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 365
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v10

    move-object/from16 v3, p1

    move-object v4, v2

    move-object v7, v15

    .line 359
    invoke-virtual/range {v3 .. v10}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->addTarget(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)Landroid/util/Pair;

    move-result-object v12
    :try_end_10d
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_c3 .. :try_end_10d} :catch_1f7
    .catch Ljava/lang/SecurityException; {:try_start_c3 .. :try_end_10d} :catch_1ee
    .catch Ljava/lang/IllegalStateException; {:try_start_c3 .. :try_end_10d} :catch_1e3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c3 .. :try_end_10d} :catch_1e3
    .catchall {:try_start_c3 .. :try_end_10d} :catchall_1df

    .line 367
    :try_start_10d
    invoke-virtual {v3, v12}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->submitOptions(Landroid/util/Pair;)Ljava/util/Map;

    move-result-object v4

    .line 369
    iget-object v5, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v5

    .line 370
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_121
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_16d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 371
    iget-object v7, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "restore oldOption key : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " value : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 372
    iget-object v7, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v8, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v7, v8, v9, v6}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_121

    .line 374
    :cond_16d
    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_LATEST_PREVIEW_TIMESTAMP:Landroid/hardware/camera2/CaptureRequest$Key;

    const-wide/16 v7, 0x0

    .line 375
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 374
    invoke-static {v2, v4, v6, v7}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 376
    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureRequestInfoMappingTable()Ljava/util/Map;

    move-result-object v2

    new-instance v4, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;

    .line 377
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getRequestedPicSeriesTargetCnt()I

    move-result v17

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isThumbnailRequested()Z

    move-result v18

    new-instance v6, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;

    invoke-direct {v6, v11, v13, v14}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;-><init>(Ljava/lang/Object;Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;)V

    const/16 v20, 0x1

    const/16 v21, 0x1

    move-object/from16 v16, v4

    move-object/from16 v19, v6

    invoke-direct/range {v16 .. v21}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;-><init>(IZLcom/samsung/android/camera/core2/device/CamDeviceUtils$CallbackHolder;II)V

    .line 376
    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    new-instance v2, Lcom/samsung/android/camera/core2/device/CamDevicePicCaptureCallback;

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-direct {v2, v4, v11}, Lcom/samsung/android/camera/core2/device/CamDevicePicCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;)V

    iget-object v4, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 386
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCaptureCallbackHandler()Landroid/os/Handler;

    move-result-object v4

    .line 385
    invoke-virtual {v0, v5, v2, v4}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v0
    :try_end_1b2
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_10d .. :try_end_1b2} :catch_1dd
    .catch Ljava/lang/SecurityException; {:try_start_10d .. :try_end_1b2} :catch_1db
    .catch Ljava/lang/IllegalStateException; {:try_start_10d .. :try_end_1b2} :catch_1d9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10d .. :try_end_1b2} :catch_1d9
    .catchall {:try_start_10d .. :try_end_1b2} :catchall_200

    if-eqz v12, :cond_1d1

    .line 395
    iget-object v2, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 397
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 398
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 399
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object/from16 v4, p1

    move-object v6, v15

    .line 395
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 403
    :cond_1d1
    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    sget-object v2, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V

    return v0

    :catch_1d9
    move-exception v0

    goto :goto_1e6

    :catch_1db
    move-exception v0

    goto :goto_1f1

    :catch_1dd
    move-exception v0

    goto :goto_1fa

    :catchall_1df
    move-exception v0

    move-object/from16 v3, p1

    goto :goto_201

    :catch_1e3
    move-exception v0

    move-object/from16 v3, p1

    .line 392
    :goto_1e6
    :try_start_1e6
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v4, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v2, v4, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v2

    :catch_1ee
    move-exception v0

    move-object/from16 v3, p1

    .line 390
    :goto_1f1
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v2

    :catch_1f7
    move-exception v0

    move-object/from16 v3, p1

    .line 388
    :goto_1fa
    new-instance v2, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v2
    :try_end_200
    .catchall {:try_start_1e6 .. :try_end_200} :catchall_200

    :catchall_200
    move-exception v0

    :goto_201
    if-eqz v12, :cond_220

    .line 395
    iget-object v2, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 397
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPicImageReaderMap()Ljava/util/Map;

    move-result-object v7

    iget-object v2, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 398
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v8

    iget-object v1, v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;->mCamDeviceImpl:Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    .line 399
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    move-result-object v9

    move-object/from16 v4, p1

    move-object v6, v15

    .line 395
    invoke-virtual/range {v4 .. v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V

    .line 401
    :cond_220
    throw v0

    .line 325
    :cond_221
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v2, "sessionMode is not default"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    const-string p0, "REPEATING_PREVIEW"

    return-object p0
.end method
