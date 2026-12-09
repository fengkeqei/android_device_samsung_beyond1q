.class Lcom/sec/android/app/camera/engine/PictureCallbackManager;
.super Ljava/lang/Object;
.source "PictureCallbackManager.java"

# interfaces
.implements Lcom/samsung/android/camera/core2/callback/PictureCallback;
.implements Lcom/samsung/android/camera/core2/callback/PostProcessorStatusCallback;
.implements Lcom/sec/android/app/camera/interfaces/InternalEngine$EffectPictureCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/engine/PictureCallbackManager$ThumbnailCallbackManager;,
        Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;
    }
.end annotation


# static fields
.field private static final PICTURE_LATCH_WAIT_TIMEOUT:I = 0x1f4

.field private static final SHUTTER_LATCH_WAIT_TIMEOUT:I = 0x1388

.field private static final TAG:Ljava/lang/String; = "PictureCallbackManager"

.field private static final UNLIMITED_POST_PROCESSING_COUNT:I = -0x1


# instance fields
.field private mCaptureResult:Landroid/hardware/camera2/CaptureResult;

.field private mDateTaken:J

.field private final mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

.field private mInfo:Lcom/samsung/android/camera/core2/container/PictureDataInfo;

.field private mIsDraftPictureSaved:Z

.field private mIsPictureCallbackReceived:Z

.field private mIsPostProcessingMaxCountReached:Z

.field private mPictureData:Ljava/nio/ByteBuffer;

.field private mPictureLatch:Ljava/util/concurrent/CountDownLatch;

.field private mPostProcessingCount:I

.field private final mPostProcessingEventListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/interfaces/Engine$PostProcessingEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

.field private mSavingType:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

.field private mShutterLatch:Ljava/util/concurrent/CountDownLatch;

.field private mSingleCaptureResultListener:Lcom/sec/android/app/camera/interfaces/Engine$SingleCaptureResultListener;

.field private final mThumbnailCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$ThumbnailCallbackManager;


# direct methods
.method constructor <init>(Lcom/sec/android/app/camera/engine/CommonEngine;Lcom/sec/android/app/camera/engine/callback/MakerCallbackHolder;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "engine",
            "makerCallbackHolder"
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingEventListeners:Ljava/util/List;

    .line 93
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mShutterLatch:Ljava/util/concurrent/CountDownLatch;

    .line 94
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureLatch:Ljava/util/concurrent/CountDownLatch;

    .line 103
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    .line 104
    new-instance p1, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;Lcom/sec/android/app/camera/engine/PictureCallbackManager$1;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    .line 105
    new-instance v1, Lcom/sec/android/app/camera/engine/PictureCallbackManager$ThumbnailCallbackManager;

    invoke-direct {v1, p0, v0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$ThumbnailCallbackManager;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;Lcom/sec/android/app/camera/engine/PictureCallbackManager$1;)V

    iput-object v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mThumbnailCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$ThumbnailCallbackManager;

    .line 107
    invoke-virtual {p2, p0}, Lcom/sec/android/app/camera/engine/callback/MakerCallbackHolder;->setPictureCallback(Lcom/samsung/android/camera/core2/callback/PictureCallback;)V

    .line 108
    invoke-virtual {p2, p0}, Lcom/sec/android/app/camera/engine/callback/MakerCallbackHolder;->setPostProcessorStatusCallback(Lcom/samsung/android/camera/core2/callback/PostProcessorStatusCallback;)V

    .line 109
    invoke-virtual {p2, p1}, Lcom/sec/android/app/camera/engine/callback/MakerCallbackHolder;->setRawPictureCallback(Lcom/samsung/android/camera/core2/callback/RawPictureCallback;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)Lcom/sec/android/app/camera/engine/CommonEngine;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    return-object p0
.end method

.method static synthetic access$600(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)Z
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->isPictureCallbackReceived()Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)J
    .registers 3

    .line 67
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->getDateTaken()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$800(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V
    .registers 1

    .line 67
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->completeTakePicture()V

    return-void
.end method

.method static synthetic access$902(Lcom/sec/android/app/camera/engine/PictureCallbackManager;Z)Z
    .registers 2

    .line 67
    iput-boolean p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsDraftPictureSaved:Z

    return p1
.end method

.method private completeTakePicture()V
    .registers 8

    const-string v0, "PictureCallbackManager"

    const-string v1, "completeTakePicture"

    .line 391
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    sget-object v0, Lcom/sec/android/app/camera/engine/PictureCallbackManager$1;->$SwitchMap$com$sec$android$app$camera$interfaces$InternalEngine$TakePictureType:[I

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentTakePictureType()Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    # aosp-port: always take the saving path.  The ultra wide capture reports
    # SINGLE here, and the stock ordinal check (2/3 only) dropped the picture
    # before PictureProcessor.process was ever called.
    goto :cond_1c

    .line 396
    :cond_1c
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getPictureProcessor()Lcom/sec/android/app/camera/engine/PictureProcessor;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureData:Ljava/nio/ByteBuffer;

    iget-wide v3, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    iget-object v5, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mSavingType:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    iget-object v6, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mInfo:Lcom/samsung/android/camera/core2/container/PictureDataInfo;

    invoke-virtual/range {v1 .. v6}, Lcom/sec/android/app/camera/engine/PictureProcessor;->process(Ljava/nio/ByteBuffer;JLcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;Lcom/samsung/android/camera/core2/container/PictureDataInfo;)V

    .line 401
    :goto_2d
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->resetAeAfTriggerForTakingPicture()V

    .line 402
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance v1, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$BkIKuqTGaAE4xYZEB8Eu56LiQP4;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$BkIKuqTGaAE4xYZEB8Eu56LiQP4;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    .line 404
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->waitPictureLatch()V

    .line 405
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/engine/request/RequestId;->WAIT_TAKE_PICTURE_COMPLETED:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->notifyRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 406
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->startTransientCaptureStopTimer()V

    .line 407
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->notifyCurrentLightCondition()V

    .line 408
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->notifyCurrentDynamicShotCaptureDurationTime()V

    .line 410
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mSingleCaptureResultListener:Lcom/sec/android/app/camera/interfaces/Engine$SingleCaptureResultListener;

    if-eqz v0, :cond_64

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mCaptureResult:Landroid/hardware/camera2/CaptureResult;

    if-eqz v1, :cond_64

    .line 411
    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/Engine$SingleCaptureResultListener;->onSingleCaptureResult(Landroid/hardware/camera2/CaptureResult;)V

    .line 413
    :cond_64
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->reset()V

    return-void
.end method

.method private getDateTaken()J
    .registers 3

    .line 422
    iget-wide v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    return-wide v0
.end method

.method private getImageSavingType(I)Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "imageFormat"
        }
    .end annotation

    .line 432
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_SMART_SCAN_MANUAL_CROP:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentCaptureType()Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;->SMART_SCAN_CAPTURE:Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    if-ne p0, v0, :cond_15

    .line 433
    sget-object p0, Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;->SMART_SCAN:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    return-object p0

    :cond_15
    const p0, 0x48454946

    if-ne p1, p0, :cond_1d

    .line 435
    sget-object p0, Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;->HEIF:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    goto :goto_1f

    :cond_1d
    sget-object p0, Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;->JPEG:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    :goto_1f
    return-object p0
.end method

.method private handlePictureTaken(Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/container/PictureDataInfo;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pictureData",
            "info"
        }
    .end annotation

    .line 447
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentCaptureState()Lcom/sec/android/app/camera/interfaces/Engine$CaptureState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/Engine$CaptureState;->CAPTURING:Lcom/sec/android/app/camera/interfaces/Engine$CaptureState;

    const-string v2, "PictureCallbackManager"

    if-eq v0, v1, :cond_12

    const-string p0, "handlePictureTaken : Returned because current capture state is not CAPTURING."

    .line 448
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 452
    :cond_12
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->isEffectProcessorActivated()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getEffectController()Lcom/sec/android/app/camera/engine/EffectController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/EffectController;->isEffectProcessorTakePictureRequired()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 453
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getEffectController()Lcom/sec/android/app/camera/engine/EffectController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/EffectController;->takePicture(Ljava/nio/ByteBuffer;)V

    return-void

    :cond_30
    const/4 v0, 0x1

    .line 457
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPictureCallbackReceived:Z

    .line 458
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureData:Ljava/nio/ByteBuffer;

    .line 459
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PictureDataInfo;->getImageFormat()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->getImageSavingType(I)Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mSavingType:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    .line 460
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PictureDataInfo;->getCaptureResult()Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mCaptureResult:Landroid/hardware/camera2/CaptureResult;

    .line 461
    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->getCurrentTimeInMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    .line 462
    iput-object p2, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mInfo:Lcom/samsung/android/camera/core2/container/PictureDataInfo;

    .line 464
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRawCaptureEnabled()Z

    move-result p1

    if-eqz p1, :cond_70

    .line 465
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    # invokes: Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->isRawPictureCallbackReceived()Z
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->access$200(Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;)Z

    move-result p1

    if-eqz p1, :cond_6a

    .line 466
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    # invokes: Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->getRawPictureDateTaken()J
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->access$300(Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    goto :goto_70

    :cond_6a
    const-string p0, "handlePictureTaken : raw picture callback was not called yet on raw capture sequence."

    .line 468
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 472
    :cond_70
    :goto_70
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->completeTakePicture()V

    return-void
.end method

.method private isMaxPostProcessingCountReached(I)Z
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "currentPostProcessingCount"
        }
    .end annotation

    .line 484
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    .line 485
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_5c

    .line 486
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMERA_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/CameraResolution;->isSuperResolution(I)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 487
    sget-object v0, Lcom/samsung/android/camera/feature/IntegerTag;->MAX_POST_PROCESSING_COUNT_FOR_BACK_HIGH_RESOLUTION:Lcom/samsung/android/camera/feature/IntegerTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/IntegerTag;)I

    move-result v0

    .line 489
    sget-object v1, Lcom/samsung/android/camera/feature/IntegerTag;->MAX_POST_PROCESSING_COUNT_FOR_BACK_AI_HIGH_RESOLUTION:Lcom/samsung/android/camera/feature/IntegerTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/IntegerTag;)I

    move-result v1

    .line 490
    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->DETAIL_ENHANCER_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p0, v3, :cond_35

    if-eq v1, v2, :cond_35

    move v0, v1

    :cond_35
    if-eq v0, v2, :cond_5c

    if-lt p1, v0, :cond_5c

    .line 495
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isMaxPostProcessingCountReached : maxPostProcessingCount="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " currentPostProcessingCount="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PictureCallbackManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_5c
    const/4 p0, 0x0

    return p0
.end method

.method private isPictureCallbackReceived()Z
    .registers 1

    .line 507
    iget-boolean p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPictureCallbackReceived:Z

    return p0
.end method

.method private reset()V
    .registers 4

    const/4 v0, 0x0

    .line 514
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsDraftPictureSaved:Z

    .line 515
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPictureCallbackReceived:Z

    const/4 v0, 0x0

    .line 516
    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureData:Ljava/nio/ByteBuffer;

    .line 517
    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mSavingType:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    .line 518
    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mCaptureResult:Landroid/hardware/camera2/CaptureResult;

    const-wide/16 v1, 0x0

    .line 519
    iput-wide v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    .line 520
    iput-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mInfo:Lcom/samsung/android/camera/core2/container/PictureDataInfo;

    .line 521
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    # invokes: Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->reset()V
    invoke-static {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->access$400(Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;)V

    return-void
.end method

.method private sendNextPostProcessingCaptureAvailableEvent()V
    .registers 2

    .line 529
    iget-boolean v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPostProcessingMaxCountReached:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    .line 530
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPostProcessingMaxCountReached:Z

    .line 531
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingEventListeners:Ljava/util/List;

    sget-object v0, Lcom/sec/android/app/camera/engine/-$$Lambda$fDqMMTi2cQQxi8ZiJjIuYjxJDeg;->INSTANCE:Lcom/sec/android/app/camera/engine/-$$Lambda$fDqMMTi2cQQxi8ZiJjIuYjxJDeg;

    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    :cond_e
    return-void
.end method

.method private startShutterEffect()V
    .registers 4

    .line 539
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->isMotionPhotoAudioRecordingEnabled()Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentCaptureType()Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;->SMART_SCAN_CAPTURE:Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    if-eq v0, v1, :cond_26

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->isLongTakePicture()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_26

    .line 544
    :cond_1b
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance v1, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$0o51AzG_2fkRnvymhZXRsVxjHcE;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$0o51AzG_2fkRnvymhZXRsVxjHcE;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    goto :goto_4c

    .line 540
    :cond_26
    :goto_26
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->isLongTakePicture()Z

    move-result v0

    if-eqz v0, :cond_31

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;->LONG_EXPOSURE_SHUTTER_STOP:Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;

    goto :goto_33

    :cond_31
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;->SINGLE_SHUTTER:Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;

    .line 541
    :goto_33
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraAudioManager()Lcom/sec/android/app/camera/interfaces/CameraAudioManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraAudioManager;->playSound(Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;I)V

    .line 542
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;->CAMERA_SHUTTER_CALLBACK:Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->playHaptic(Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;)V

    .line 547
    :goto_4c
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getScreenFlashController()Lcom/sec/android/app/camera/engine/ScreenFlashController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/ScreenFlashController;->getScreenFlashTypeForCapture()Lcom/sec/android/app/camera/interfaces/InternalEngine$ScreenFlashType;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/InternalEngine$ScreenFlashType;->NONE:Lcom/sec/android/app/camera/interfaces/InternalEngine$ScreenFlashType;

    if-eq v0, v1, :cond_64

    .line 548
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getScreenFlashController()Lcom/sec/android/app/camera/engine/ScreenFlashController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/ScreenFlashController;->stopScreenFlash()V

    goto :goto_6e

    .line 550
    :cond_64
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance v1, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$bQlzWo9kKFSYcJBMdr1jM3NilIw;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$bQlzWo9kKFSYcJBMdr1jM3NilIw;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    :goto_6e
    return-void
.end method

.method private waitPictureLatch()V
    .registers 5

    const-string v0, "PictureCallbackManager"

    :try_start_2
    const-string/jumbo v1, "waitPictureLatch : Waiting."

    .line 559
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureLatch:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v1, 0x1f4

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    .line 561
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "waitPictureLatch : Waiting completed - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_29
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_29} :catch_2a

    goto :goto_30

    :catch_2a
    const-string/jumbo p0, "waitPictureLatch : Interrupted while waiting mPictureLatch."

    .line 563
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_30
    return-void
.end method


# virtual methods
.method countDownPictureLatch()V
    .registers 1

    .line 297
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method getThumbnailCallbackManager()Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;
    .registers 1

    .line 306
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mThumbnailCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$ThumbnailCallbackManager;

    return-object p0
.end method

.method public handleTakePictureStopped()V
    .registers 3

    const-string v0, "TakePictureRequest"

    const/4 v1, 0x0

    .line 116
    invoke-static {v0, v1}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string v0, "TakeProcessingPictureRequest"

    .line 117
    invoke-static {v0, v1}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string v0, "Capture - TakePictureStopped"

    .line 118
    invoke-static {v0}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;)V

    .line 120
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->startShutterEffect()V

    .line 121
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/engine/request/RequestId;->STOP_TAKE_PICTURE:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->notifyRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 123
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->notifyCurrentLightCondition()V

    .line 124
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->notifyCurrentDynamicShotCaptureDurationTime()V

    .line 125
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->reset()V

    return-void
.end method

.method isDraftPictureSaved()Z
    .registers 3

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDraftPictureSaved : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsDraftPictureSaved:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PictureCallbackManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    iget-boolean p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsDraftPictureSaved:Z

    return p0
.end method

.method isMaxPostProcessingCountReached()Z
    .registers 2

    .line 328
    iget v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingCount:I

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->isMaxPostProcessingCountReached(I)Z

    move-result p0

    return p0
.end method

.method public synthetic lambda$completeTakePicture$6$PictureCallbackManager()V
    .registers 2

    .line 402
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCaptureEventListeners()Ljava/util/List;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/engine/-$$Lambda$4bZ28G47UY3yT2Xm_V3x08EClcQ;->INSTANCE:Lcom/sec/android/app/camera/engine/-$$Lambda$4bZ28G47UY3yT2Xm_V3x08EClcQ;

    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public synthetic lambda$onDraftPostProcessingPictureTaken$0$PictureCallbackManager(Lcom/sec/android/app/camera/engine/LastContentData;)V
    .registers 3

    .line 135
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getGenericEventListener()Lcom/sec/android/app/camera/interfaces/Engine$GenericEventListener;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lcom/sec/android/app/camera/interfaces/Engine$GenericEventListener;->onPictureSaved(Lcom/sec/android/app/camera/interfaces/Engine$ContentData;Z)V

    return-void
.end method

.method public synthetic lambda$onPostProcessorSequenceCountChanged$1$PictureCallbackManager(I)V
    .registers 4

    .line 221
    iget v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingCount:I

    if-le v0, p1, :cond_7

    .line 222
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->sendNextPostProcessingCaptureAvailableEvent()V

    .line 224
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPostProcessorSequenceCountChanged : Post processing count "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PictureCallbackManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iput p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingCount:I

    return-void
.end method

.method public synthetic lambda$onProcessingPictureTaken$2$PictureCallbackManager()V
    .registers 1

    .line 241
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getGenericEventListener()Lcom/sec/android/app/camera/interfaces/Engine$GenericEventListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Engine$GenericEventListener;->onPictureProcessingCompleted()V

    return-void
.end method

.method public synthetic lambda$onShutter$3$PictureCallbackManager()V
    .registers 3

    .line 278
    iget v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->isMaxPostProcessingCountReached(I)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 279
    iput-boolean v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPostProcessingMaxCountReached:Z

    .line 280
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingEventListeners:Ljava/util/List;

    sget-object v0, Lcom/sec/android/app/camera/engine/-$$Lambda$biaP_P33JitPjJHfC22oZKwj_zw;->INSTANCE:Lcom/sec/android/app/camera/engine/-$$Lambda$biaP_P33JitPjJHfC22oZKwj_zw;

    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    :cond_13
    return-void
.end method

.method public synthetic lambda$onShutter$4$PictureCallbackManager()V
    .registers 1

    .line 285
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getGenericEventListener()Lcom/sec/android/app/camera/interfaces/Engine$GenericEventListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Engine$GenericEventListener;->onPictureProcessingStarted()V

    return-void
.end method

.method public synthetic lambda$onShutter$5$PictureCallbackManager()V
    .registers 2

    .line 289
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCaptureEventListeners()Ljava/util/List;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/engine/-$$Lambda$-wYazvkTFYRdzo1rJyv4JtrC_uA;->INSTANCE:Lcom/sec/android/app/camera/engine/-$$Lambda$-wYazvkTFYRdzo1rJyv4JtrC_uA;

    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public synthetic lambda$startShutterEffect$7$PictureCallbackManager()V
    .registers 2

    .line 544
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->MOTION_PHOTO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->startQuickSettingItemIntroduceAnimation(Lcom/sec/android/app/camera/interfaces/CommandId;)V

    return-void
.end method

.method public synthetic lambda$startShutterEffect$8$PictureCallbackManager()V
    .registers 1

    .line 550
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewAnimationLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;->startShutterAnimation()V

    return-void
.end method

.method public onDraftPostProcessingPictureTaken(Landroid/net/Uri;Ljava/io/File;Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "resultUri",
            "resultFile",
            "camDevice"
        }
    .end annotation

    const-string p3, "PictureCallbackManager"

    const-string v0, "onDraftPostProcessingPictureTaken"

    .line 130
    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-object p3, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p3}, Lcom/sec/android/app/camera/engine/CommonEngine;->getLastContentData()Lcom/sec/android/app/camera/interfaces/Engine$ContentData;

    move-result-object p3

    check-cast p3, Lcom/sec/android/app/camera/engine/LastContentData;

    .line 132
    invoke-virtual {p3}, Lcom/sec/android/app/camera/engine/LastContentData;->clear()V

    .line 133
    invoke-virtual {p3, p1}, Lcom/sec/android/app/camera/engine/LastContentData;->setContentUriForReading(Landroid/net/Uri;)V

    .line 134
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->getCurrentTimeInMillis()J

    move-result-wide v3

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getOrientationForCapture()I

    move-result v5

    sget-object v6, Lcom/sec/android/app/camera/interfaces/Engine$ContentData$Type;->IMAGE:Lcom/sec/android/app/camera/interfaces/Engine$ContentData$Type;

    const/4 v1, 0x0

    const/4 v7, 0x0

    move-object v0, p3

    invoke-virtual/range {v0 .. v7}, Lcom/sec/android/app/camera/engine/LastContentData;->updateLastContentData(Ljava/nio/ByteBuffer;Ljava/lang/String;JILcom/sec/android/app/camera/interfaces/Engine$ContentData$Type;I)V

    .line 135
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance p2, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$fxUIOOJ4Gart6FBZJ5-rP3zemtY;

    invoke-direct {p2, p0, p3}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$fxUIOOJ4Gart6FBZJ5-rP3zemtY;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;Lcom/sec/android/app/camera/engine/LastContentData;)V

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onEffectPictureTaken(Ljava/nio/ByteBuffer;Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pictureData",
            "type"
        }
    .end annotation

    const-string v0, "PictureCallbackManager"

    const-string v1, "onEffectPictureTaken"

    .line 140
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureData:Ljava/nio/ByteBuffer;

    .line 142
    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->getCurrentTimeInMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    .line 143
    iput-object p2, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mSavingType:Lcom/sec/android/app/camera/interfaces/InternalEngine$PictureSavingType;

    const/4 p1, 0x1

    .line 144
    iput-boolean p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mIsPictureCallbackReceived:Z

    .line 145
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRawCaptureEnabled()Z

    move-result p1

    if-eqz p1, :cond_37

    .line 146
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    # invokes: Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->isRawPictureCallbackReceived()Z
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->access$200(Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 147
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mRawPictureCallbackManager:Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;

    # invokes: Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->getRawPictureDateTaken()J
    invoke-static {p1}, Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;->access$300(Lcom/sec/android/app/camera/engine/PictureCallbackManager$RawPictureCallbackManager;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mDateTaken:J

    goto :goto_37

    :cond_31
    const-string p0, "onEffectPictureTaken : raw picture callback was not called yet on raw capture sequence."

    .line 149
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 153
    :cond_37
    :goto_37
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->completeTakePicture()V

    return-void
.end method

.method public onError(ILcom/samsung/android/camera/core2/CamDevice;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "reason",
            "camDevice"
        }
    .end annotation

    .line 158
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onError : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "PictureCallbackManager"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_1b

    goto :goto_3f

    :cond_1b
    const-string p1, "TakePictureRequest"

    const/4 p2, 0x0

    .line 161
    invoke-static {p1, p2}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p1, "TakeProcessingPictureRequest"

    .line 162
    invoke-static {p1, p2}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p1, "Capture - TakePictureError"

    .line 163
    invoke-static {p1}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->isCameraDeviceOpened()Z

    move-result p1

    if-eqz p1, :cond_3f

    .line 165
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->interruptCaptureRequest()V

    .line 166
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    const/16 p1, -0xa

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->handleCameraError(I)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public onPictureTaken(Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/container/PictureDataInfo;Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pictureData",
            "info",
            "camDevice"
        }
    .end annotation

    const-string p3, "TakePictureRequest"

    const/4 v0, 0x0

    .line 177
    invoke-static {p3, v0}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p3, "Capture - TakePictureRequest"

    .line 178
    invoke-static {p3, v0}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    const-string p3, "PictureCallbackManager"

    const-string v0, "onPictureTaken"

    .line 179
    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->handlePictureTaken(Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/container/PictureDataInfo;)V

    return-void
.end method

.method public onPostProcessingError(Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camDevice"
        }
    .end annotation

    const-string p0, "PictureCallbackManager"

    const-string p1, "onPostProcessingError"

    .line 186
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPostProcessingFrameCollectionCompleted(Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camDevice"
        }
    .end annotation

    const-string p1, "TakeProcessingPictureRequest"

    const/4 v0, 0x0

    .line 191
    invoke-static {p1, v0}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p1, "Capture - TakeProcessingPictureRequest"

    .line 192
    invoke-static {p1, v0}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    const-string p1, "PictureCallbackManager"

    const-string v0, "onPostProcessingFrameCollectionCompleted"

    .line 193
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->completeTakePicture()V

    return-void
.end method

.method public onPostProcessingFrameCollectionStopped(Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camDevice"
        }
    .end annotation

    const-string p1, "TakeProcessingPictureRequest"

    const/4 v0, 0x0

    .line 199
    invoke-static {p1, v0}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p1, "Capture - TakeProcessingPictureRequest"

    .line 200
    invoke-static {p1, v0}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    const-string p1, "PictureCallbackManager"

    const-string v0, "onPostProcessingFrameCollectionStopped"

    .line 201
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/engine/request/RequestId;->WAIT_TAKE_PICTURE_COMPLETED:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->isWaiting(Lcom/sec/android/app/camera/engine/request/RequestId;)Z

    move-result p1

    if-eqz p1, :cond_24

    .line 203
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->completeTakePicture()V

    goto :goto_2b

    .line 205
    :cond_24
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    sget-object p1, Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;->SINGLE_CAPTURE:Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->stopCapture(Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;)V

    :goto_2b
    return-void
.end method

.method public onPostProcessingPictureTaken(Ljava/io/File;Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resultFile",
            "camDevice"
        }
    .end annotation

    const-string p0, "TakePictureSequence"

    const/4 p1, 0x0

    .line 211
    invoke-static {p0, p1}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p0, "Capture - TakePictureSequence"

    .line 212
    invoke-static {p0, p1}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    const-string p0, "PictureCallbackManager"

    const-string p1, "onPostProcessingPictureTaken"

    .line 213
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPostProcessorSequenceCountChanged(ILcom/samsung/android/camera/core2/CamDevice;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sequenceCount",
            "camDevice"
        }
    .end annotation

    .line 218
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPostProcessorSequenceCountChanged : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "PictureCallbackManager"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object p2, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance v0, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$NF70k6duQS0CRDIGmAFtHpcswSE;

    invoke-direct {v0, p0, p1}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$NF70k6duQS0CRDIGmAFtHpcswSE;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;I)V

    invoke-virtual {p2, v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProcessingFrameCollected(ILcom/samsung/android/camera/core2/CamDevice;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "progress",
            "camDevice"
        }
    .end annotation

    .line 231
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onProcessingFrameCollected : "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PictureCallbackManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onProcessingPictureTaken(Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/container/PictureDataInfo;Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pictureData",
            "info",
            "camDevice"
        }
    .end annotation

    const-string p3, "TakeProcessingPictureRequest"

    const/4 v0, 0x0

    .line 236
    invoke-static {p3, v0}, Lcom/sec/android/app/TraceWrapper;->asyncTraceEnd(Ljava/lang/String;I)V

    const-string p3, "Capture - TakeProcessingPictureRequest"

    .line 237
    invoke-static {p3, v0}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    const-string p3, "PictureCallbackManager"

    const-string v0, "onProcessingPictureTaken"

    .line 238
    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->handlePictureTaken(Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/container/PictureDataInfo;)V

    .line 241
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance p2, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$41O1s8I2ojUgBizv4H4fKpvlHMk;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$41O1s8I2ojUgBizv4H4fKpvlHMk;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgress(ILcom/samsung/android/camera/core2/CamDevice;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "progress",
            "camDevice"
        }
    .end annotation

    .line 246
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onProgress : "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PictureCallbackManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onShutter(Ljava/lang/Long;Lcom/samsung/android/camera/core2/CamDevice;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "timeStamp",
            "camDevice"
        }
    .end annotation

    const-string p1, "Capture - ShutterCallback"

    .line 251
    invoke-static {p1}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;)V

    .line 253
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mShutterLatch:Ljava/util/concurrent/CountDownLatch;

    .line 254
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRunning()Z

    move-result p1

    if-nez p1, :cond_3c

    const-string p1, "PictureCallbackManager"

    const-string p2, "onShutter : Returned because camera is not running."

    .line 255
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object p1

    sget-object p2, Lcom/sec/android/app/camera/engine/request/RequestId;->TAKE_PICTURE:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->interruptRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 257
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object p1

    sget-object p2, Lcom/sec/android/app/camera/engine/request/RequestId;->TAKE_PROCESSING_PICTURE:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->interruptRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 258
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mShutterLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    .line 262
    :cond_3c
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->startShutterEffect()V

    .line 264
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p1, p2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPictureLatch:Ljava/util/concurrent/CountDownLatch;

    .line 265
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/engine/request/RequestId;->WAIT_TAKE_PICTURE_COMPLETED:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->addRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 266
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/engine/request/RequestId;->TAKE_PICTURE:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->notifyRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 267
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getRequestQueue()Lcom/sec/android/app/camera/engine/request/RequestQueue;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/engine/request/RequestId;->TAKE_PROCESSING_PICTURE:Lcom/sec/android/app/camera/engine/request/RequestId;

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/engine/request/RequestQueue;->notifyRequest(Lcom/sec/android/app/camera/engine/request/RequestId;)V

    .line 270
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentCaptureType()Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;->SINGLE_CAPTURE:Lcom/sec/android/app/camera/interfaces/Engine$CaptureType;

    if-ne p1, v0, :cond_9e

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getMotionPhotoController()Lcom/sec/android/app/camera/engine/MotionPhotoController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->isMotionPhotoEnabled()Z

    move-result p1

    if-eqz p1, :cond_9e

    .line 271
    sget-object p1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_POST_PROCESSING_MOTION_PHOTO:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {p1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result p1

    if-eqz p1, :cond_8f

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentTakePictureType()Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;->PROCESSING_POST:Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;

    if-eq p1, v0, :cond_9e

    .line 272
    :cond_8f
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getMotionPhotoController()Lcom/sec/android/app/camera/engine/MotionPhotoController;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->prepareStore(Ljava/lang/Long;)V

    .line 275
    :cond_9e
    sget-object p1, Lcom/sec/android/app/camera/engine/PictureCallbackManager$1;->$SwitchMap$com$sec$android$app$camera$interfaces$InternalEngine$TakePictureType:[I

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCurrentTakePictureType()Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/android/app/camera/interfaces/InternalEngine$TakePictureType;->ordinal()I

    move-result v0

    aget p1, p1, v0

    if-eq p1, p2, :cond_bd

    const/4 p2, 0x2

    if-eq p1, p2, :cond_b2

    goto :goto_c7

    .line 285
    :cond_b2
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance p2, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$xD-SiHX34ou6Y7Jd5NmdHfs7UY8;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$xD-SiHX34ou6Y7Jd5NmdHfs7UY8;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    goto :goto_c7

    .line 277
    :cond_bd
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance p2, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$LVa1DkJg3Z92DJDGD3jWMzah5mw;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$LVa1DkJg3Z92DJDGD3jWMzah5mw;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    .line 289
    :goto_c7
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    new-instance p2, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$IFzxWwhvkezB_HTtCU1249l3O2k;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/engine/-$$Lambda$PictureCallbackManager$IFzxWwhvkezB_HTtCU1249l3O2k;-><init>(Lcom/sec/android/app/camera/engine/PictureCallbackManager;)V

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/engine/CommonEngine;->postToUiThread(Ljava/lang/Runnable;)V

    .line 290
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mShutterLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method registerPostProcessingEventListener(Lcom/sec/android/app/camera/interfaces/Engine$PostProcessingEventListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 338
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingEventListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 339
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingEventListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method setSingleCaptureResultListener(Lcom/sec/android/app/camera/interfaces/Engine$SingleCaptureResultListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 349
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mSingleCaptureResultListener:Lcom/sec/android/app/camera/interfaces/Engine$SingleCaptureResultListener;

    return-void
.end method

.method start()V
    .registers 1

    .line 358
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->reset()V

    return-void
.end method

.method stop()V
    .registers 5

    const-string v0, "PictureCallbackManager"

    const-string/jumbo v1, "stop : wait shutter latch - start"

    .line 367
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    :try_start_8
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mShutterLatch:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v1, 0x1388

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_12} :catch_13

    goto :goto_19

    :catch_13
    const-string p0, "Interrupted while waiting shutter latch."

    .line 372
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 374
    :goto_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "stop : wait shutter latch - end, result = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method unregisterPostProcessingEventListener(Lcom/sec/android/app/camera/interfaces/Engine$PostProcessingEventListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 384
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/PictureCallbackManager;->mPostProcessingEventListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
