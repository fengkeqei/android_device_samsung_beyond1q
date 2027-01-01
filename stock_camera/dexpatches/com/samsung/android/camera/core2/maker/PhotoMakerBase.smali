.class abstract Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;
.super Lcom/samsung/android/camera/core2/maker/MakerBase;
.source "PhotoMakerBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;
    }
.end annotation


# static fields
.field protected static final BURST_PICTURE_BUFFER_FORWARDER_MAX_CONCURRENT:I = 0x2

.field protected static final BURST_PICTURE_BUFFER_FORWARDER_MODE:I = 0x1

.field protected static final PREVIEW_BUFFER_FORWARDER_MAX_CONCURRENT:I = 0x2

.field protected static final PREVIEW_BUFFER_FORWARDER_MODE:I


# instance fields
.field protected final TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

.field protected final mBurstPictureBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/util/MutableReference<",
            "Lcom/samsung/android/camera/core2/callbackutil/BufferForwarder;",
            ">;"
        }
    .end annotation
.end field

.field protected mCamDeviceBurstPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;

.field protected mCamDeviceMultiPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;

.field protected mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

.field protected mCamDevicePictureDepthCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;

.field protected mCamDevicePreviewDepthCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewDepthCallback;

.field private final mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

.field protected mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

.field protected mCamDeviceThumbnailCallback:Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

.field private mEnableProducePreviewFrame:Z

.field private mIsFirstExtraProduceFrame:Z

.field private mIsFirstPreviewProduceFrame:Z

.field protected final mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/util/BlockingReference<",
            "Landroid/hardware/camera2/TotalCaptureResult;",
            ">;"
        }
    .end annotation
.end field

.field protected final mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/util/MutableReference<",
            "Lcom/samsung/android/camera/core2/callbackutil/BufferForwarder;",
            ">;"
        }
    .end annotation
.end field

.field protected mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

.field protected mPictureDepthCbImageFormat:I

.field protected mPictureDepthCbImageSize:Landroid/util/Size;

.field protected mPreviewDepthCbImageFormat:I

.field protected mPreviewDepthCbImageSize:Landroid/util/Size;

.field protected mPrivateExtraSurface:Landroid/view/Surface;

.field protected mPrivatePreviewSurface:Landroid/view/Surface;

.field protected mRawPictureCallback:Lcom/samsung/android/camera/core2/callback/RawPictureCallback;

.field protected final mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

.field protected final mSubPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/util/MutableReference<",
            "Lcom/samsung/android/camera/core2/callbackutil/BufferForwarder;",
            ">;"
        }
    .end annotation
.end field

.field protected mSubPreviewCbFrameRate:Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;

.field protected mThumbnailCallback:Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;

.field protected mThumbnailCbImageFormat:I

.field protected mThumbnailCbImageSize:Landroid/util/Size;


# direct methods
.method protected constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handler",
            "context"
        }
    .end annotation

    .line 857
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/MakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 151
    new-instance p1, Lcom/samsung/android/camera/core2/util/MutableReference;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/util/MutableReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    .line 152
    new-instance p1, Lcom/samsung/android/camera/core2/util/MutableReference;

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/util/MutableReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    .line 153
    new-instance p1, Lcom/samsung/android/camera/core2/util/MutableReference;

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/util/MutableReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    .line 155
    new-instance p1, Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-direct {p1}, Lcom/samsung/android/camera/core2/util/BlockingReference;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    .line 157
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    .line 158
    new-instance v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;

    invoke-direct {v0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;-><init>(Lcom/samsung/android/camera/core2/util/CLog$Tag;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    const/4 p1, 0x0

    .line 164
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCbImageFormat:I

    .line 165
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageFormat:I

    .line 166
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageFormat:I

    .line 176
    sget-object v0, Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;->RATIO_MAX_PREVIEW_FPS:Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbFrameRate:Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;

    .line 180
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mEnableProducePreviewFrame:Z

    .line 191
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$1;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDeviceBurstPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;

    .line 277
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$2;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDeviceMultiPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;

    .line 310
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$3;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$3;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

    .line 343
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$4;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$4;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevicePictureDepthCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;

    .line 374
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$5;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$5;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevicePreviewDepthCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewDepthCallback;

    .line 405
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$6;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$6;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDeviceThumbnailCallback:Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    .line 436
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$7;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$7;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 640
    new-instance p1, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$8;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$8;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    const-string p0, "context"

    .line 858
    invoke-static {p2, p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;)Z
    .registers 2

    .line 143
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->checkIfBokehAvailable(Lcom/samsung/android/camera/core2/CamCapability;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$102(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Z)Z
    .registers 2

    .line 143
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstPreviewProduceFrame:Z

    return p1
.end method

.method static synthetic access$202(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Z)Z
    .registers 2

    .line 143
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstExtraProduceFrame:Z

    return p1
.end method

.method private checkIfBokehAvailable(Lcom/samsung/android/camera/core2/CamCapability;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 626
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureBokehAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 627
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureBokehSpecialEffectAvailable()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2b

    .line 628
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerShootingMode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/16 p1, 0x19

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    goto :goto_2c

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    :goto_2c
    return p0
.end method

.method private declared-synchronized getPublicSettingInternal(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    monitor-enter p0

    .line 2227
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_44

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2228
    monitor-exit p0

    return-object v1

    .line 2233
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureRequestBuilderMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2234
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/CamDevice;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 2235
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest$Builder;
    :try_end_38
    .catchall {:try_start_8 .. :try_end_38} :catchall_44

    goto :goto_3a

    :cond_39
    move-object v0, v1

    :goto_3a
    if-nez v0, :cond_3e

    .line 2240
    monitor-exit p0

    return-object v1

    .line 2243
    :cond_3e
    :try_start_3e
    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_44

    monitor-exit p0

    return-object p1

    :catchall_44
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$11(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1023
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$2(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Landroid/view/Surface;)V
    .registers 5

    .line 961
    :try_start_0
    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object p2
    :try_end_4
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_0 .. :try_end_4} :catch_23

    .line 965
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 966
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "previewSize(%s) is not available"

    invoke-static {p1, p2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_23
    move-exception p0

    .line 963
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getSurfaceSize for previewSurface fail - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$3(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Landroid/util/Size;)V
    .registers 5

    .line 971
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    .line 972
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "previewSize(%s) is not available"

    invoke-static {p1, p2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$4(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Landroid/view/Surface;)V
    .registers 5

    .line 979
    :try_start_0
    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object p2
    :try_end_4
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_0 .. :try_end_4} :catch_23

    .line 983
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 984
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "previewExtraSurfaceSize(%s) is not available"

    invoke-static {p1, p2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_23
    move-exception p0

    .line 981
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getSurfaceSize for previewExtraSurfaceSize fail - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$5(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;)V
    .registers 5

    .line 990
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 991
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p2

    aput-object p2, v0, v1

    const-string p2, "mainPreviewCbImgSize(%s) is not available"

    invoke-static {p1, p2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$6(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;)V
    .registers 5

    .line 997
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 998
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p2

    aput-object p2, v0, v1

    const-string/jumbo p2, "subPreviewCbImgSize(%s) is not available"

    invoke-static {p1, p2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$7(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1003
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$9(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1013
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static synthetic lambda$checkValidConnection$0(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 2

    .line 928
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p0

    const-string v0, "SecondPicCbImgSizeConfig-Size"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$checkValidConnection$1(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 2

    .line 930
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p0

    const-string v0, "ThirdPicCbImgSizeConfig-Size"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$prepareThirdPicCbConfig$14(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1223
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method


# virtual methods
.method public declared-synchronized addMainPreviewSurface(Landroid/view/Surface;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mainPreviewSurface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 871
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "addMainPreviewSurface - %s"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "mainPreviewSurface"

    .line 873
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 875
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_ad

    .line 879
    :try_start_1c
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object v0
    :try_end_20
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_1c .. :try_end_20} :catch_a4
    .catchall {:try_start_1c .. :try_end_20} :catchall_ad

    .line 884
    :try_start_20
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_28
    .catchall {:try_start_20 .. :try_end_28} :catchall_ad

    if-eqz v1, :cond_8b

    .line 890
    :try_start_2a
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/CamDevice;->addMainPreviewSurface(Landroid/view/Surface;)V
    :try_end_2f
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_2a .. :try_end_2f} :catch_61
    .catchall {:try_start_2a .. :try_end_2f} :catchall_ad

    .line 899
    :try_start_2f
    sget-object v0, Lcom/samsung/android/camera/core2/MakerPublicKey;->SEM_REQUEST_SENSOR_SENSOR_FLIP_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-direct {p0, v0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPublicSettingInternal(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 900
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    invoke-virtual {p0, p1, v1, v0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createPrivatePreviewSurface(Landroid/view/Surface;Lcom/samsung/android/camera/core2/CamCapability;I)Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivatePreviewSurface:Landroid/view/Surface;

    .line 901
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setMainPreviewSurface(Landroid/view/Surface;)V

    .line 902
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p1, v0, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z
    :try_end_5f
    .catchall {:try_start_2f .. :try_end_5f} :catchall_ad

    .line 903
    monitor-exit p0

    return-void

    :catch_61
    move-exception p1

    .line 892
    :try_start_62
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;->getType()Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    if-ne v0, v1, :cond_83

    .line 893
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mainPreviewSurface is invalid - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 895
    :cond_83
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v1, "addMainPreviewSurface fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 885
    :cond_8b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    sget-object v1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const-string v3, "previewSurfaceSize %s is not equal with previous size %s getting in connectCamDevice"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v4

    .line 886
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    aput-object v0, v5, v2

    .line 885
    invoke-static {v1, v3, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_a4
    move-exception p1

    .line 881
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v1, "getSurfaceSize for mainPreviewSurface fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_ad
    .catchall {:try_start_62 .. :try_end_ad} :catchall_ad

    :catchall_ad
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected final varargs applyMultiRepeatingKey([Landroid/util/Pair;)I
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "repeatingKeys"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/util/Pair<",
            "Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;",
            "Ljava/lang/Boolean;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 1655
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "applyMultiRepeatingKey"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1659
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_b
    const/4 v4, 0x1

    if-ge v2, v0, :cond_38

    aget-object v5, p1, v2

    .line 1660
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    iget-object v8, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    aput-object v8, v7, v1

    iget-object v8, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    aput-object v8, v7, v4

    const-string v4, "applyMultiRepeatingKey - %s, enable %b"

    invoke-static {v6, v4, v7}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1661
    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v4, v6, v5}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    move-result v4

    or-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_38
    if-eqz v3, :cond_4b

    .line 1665
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-ne v4, p1, :cond_4b

    .line 1666
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_4b
    const/4 p0, -0x1

    return p0
.end method

.method protected final applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;Z)I
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "repeatingKey",
            "frameRate",
            "enable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1693
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v1, v4

    const-string v3, "applyRepeatingKey - %s, frameRate %s, enable %b"

    invoke-static {v0, v3, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1695
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->backUpCurMaxRepeatingFrameRate(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;)V

    .line 1696
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;Z)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 1697
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-ne v2, p1, :cond_35

    .line 1698
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_35
    const/4 p0, -0x1

    return p0
.end method

.method protected final applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "repeatingKey",
            "enable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1724
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "applyRepeatingKey - %s, enable %b"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1726
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->backUpCurMaxRepeatingFrameRate(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;)V

    .line 1727
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    move-result p1

    if-eqz p1, :cond_32

    .line 1728
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-ne v3, p1, :cond_32

    .line 1729
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_32
    const/4 p0, -0x1

    return p0
.end method

.method protected final checkAvailableDeviceConfiguration(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camDevice",
            "deviceConfiguration"
        }
    .end annotation

    .line 947
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "checkAvailableDeviceConfiguration"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 949
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object p1

    .line 951
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicFovAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_30

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSensorCropAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 952
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;->getStreamType()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters$StreamType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters$StreamType;->getValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    .line 956
    :goto_31
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkAvailableDeviceConfiguration - streamType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 958
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$Il2w60iIjhnw7NgiVlYH5fllPR8;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$Il2w60iIjhnw7NgiVlYH5fllPR8;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 970
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$Df4txP20qP-6ZXYsYFzqaffuMC0;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$Df4txP20qP-6ZXYsYFzqaffuMC0;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 976
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$dN4fkkW-Zeu2kz0D2-5djhvAcXo;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$dN4fkkW-Zeu2kz0D2-5djhvAcXo;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 988
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$dkw0WkqsrASqE-8G_nP1c131f4Y;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$dkw0WkqsrASqE-8G_nP1c131f4Y;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 995
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSubPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$q_P1wyY6URJluOxINsSqTE5IYM0;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$q_P1wyY6URJluOxINsSqTE5IYM0;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1002
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$UPwMAczWMx5XNgg1-TghAh7Tk-4;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$UPwMAczWMx5XNgg1-TghAh7Tk-4;

    .line 1003
    invoke-virtual {v1, v2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$PQZ2h5c3tKfzflEYItCRILWBeuM;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$PQZ2h5c3tKfzflEYItCRILWBeuM;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    .line 1004
    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1012
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$vs_u-IRER525Y_XSFe6_Z23P4WE;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$vs_u-IRER525Y_XSFe6_Z23P4WE;

    .line 1013
    invoke-virtual {v1, v2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$t5MTEEnZxdXEA7SO8sHyvli6UkQ;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$t5MTEEnZxdXEA7SO8sHyvli6UkQ;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    .line 1014
    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1022
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getThirdPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    sget-object v1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$ceePOEuP0IelCLaKGYuySAvO2a0;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$ceePOEuP0IelCLaKGYuySAvO2a0;

    .line 1023
    invoke-virtual {p2, v1}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p2

    new-instance v1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$KypEJu1otlPfbEBYvVgw44x7uBA;

    invoke-direct {v1, p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$KypEJu1otlPfbEBYvVgw44x7uBA;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    .line 1024
    invoke-virtual {p2, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method protected checkValidConnection(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camDevice",
            "deviceConfiguration"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 920
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "checkValidConnection"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const-string p0, "camDevice"

    .line 921
    invoke-static {p1, p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 922
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->checkValidDeviceStatus()V

    const-string p0, "deviceConfiguration"

    .line 923
    invoke-static {p2, p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 924
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object p0

    const-string p1, "parameters in deviceConfiguration"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 925
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p0

    const-string p1, "FirstPicCbImgSizeConfig"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 926
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p0

    const-string p1, "FirstPicCbImgSizeConfig-Size"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 927
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$LnpxfvqbDuSn5P21lPt791rtfqU;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$LnpxfvqbDuSn5P21lPt791rtfqU;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 929
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getThirdPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$v8susPgfu2hqULZzTOKE1yU9PsY;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$v8susPgfu2hqULZzTOKE1yU9PsY;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public declared-synchronized connectCamDevice(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;Lcom/samsung/android/camera/core2/callback/MakerStateCallback;Landroid/os/Handler;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "camDevice",
            "deviceConfiguration",
            "callback",
            "handler"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1435
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "[CAMFWKPI] connectCamDevice E - %s, %s, %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v4, 0x2

    .line 1436
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    .line 1435
    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1438
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->checkValidConnection(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    const-string v0, "callback"

    .line 1439
    invoke-static {p3, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1440
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->checkAvailableDeviceConfiguration(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1442
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1444
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v1

    if-eqz v0, :cond_36

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->RECONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    goto :goto_38

    :cond_36
    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    :goto_38
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkTransitState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z

    .line 1446
    const-class v1, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$StateCallbackForwarder;

    invoke-static {p4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p4

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {p4, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/os/Handler;

    invoke-static {v1, p3, p4}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/samsung/android/camera/core2/callback/MakerStateCallback;

    iput-object p3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMakerStateCallback:Lcom/samsung/android/camera/core2/callback/MakerStateCallback;

    .line 1448
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object p3

    .line 1449
    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    .line 1451
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1452
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->preparePreviewCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1453
    invoke-virtual {p0, p3, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareFirstPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1454
    invoke-virtual {p0, p3, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareSecondPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1455
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareThirdPicCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1456
    invoke-virtual {p0, p3, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareRawPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1457
    invoke-virtual {p0, p3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareThumbnailCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)V

    .line 1458
    invoke-virtual {p0, p3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareDepthCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)V

    .line 1460
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getDeviceUsageType()I

    move-result p4

    iput p4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mDeviceUsageType:I

    .line 1461
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getPictureEncodeFormat()I

    move-result p4

    iput p4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureEncodeFormat:I

    if-eqz v0, :cond_a0

    .line 1464
    # aosp-port: v3 is still the array index (0) here, so the stock code
    # disabled the processing pipeline and every capture ended in
    # "pictureProcess is not enabled" (nothing saved).
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->enableProcesses(Z)V

    .line 1465
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "-releaseMaker"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V

    .line 1466
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->releaseMaker()V

    .line 1467
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    .line 1470
    :cond_a0
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->startInitializeMakerThread()V
    :try_end_a3
    .catchall {:try_start_1 .. :try_end_a3} :catchall_156

    .line 1473
    :try_start_a3
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createMakerRequestBuilder()V

    .line 1474
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/CamCapability;->getAvailableSamsungSessionKeyNames()Ljava/util/List;

    move-result-object p4

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;->getSessionKeys()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0, p4, v1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setSessionKeys(Ljava/util/List;Ljava/util/Map;)V

    .line 1476
    iget-object p4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "[CAMFWKPI] createCaptureSession E"

    invoke-static {p4, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1477
    new-instance p4, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    .line 1479
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;

    move-result-object v1

    .line 1480
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createBuilderConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    move-result-object v2

    .line 1481
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->buildCameraParameter(Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;)Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;

    move-result-object p2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    invoke-direct {p4, v1, v2, p2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V

    .line 1483
    invoke-virtual {p0, p3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createPreviewCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setPreviewCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1484
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setFirstPicCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1485
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setSecondPicCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1486
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setThirdPicCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1487
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createThumbnailCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setThumbnailCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1488
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createDepthCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setDepthCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->build()Lcom/samsung/android/camera/core2/container/SessionConfig;

    move-result-object p2

    .line 1477
    invoke-virtual {p1, p2}, Lcom/samsung/android/camera/core2/CamDevice;->createCaptureSession(Lcom/samsung/android/camera/core2/container/SessionConfig;)V

    .line 1489
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p2, "[CAMFWKPI] createCaptureSession X"

    invoke-static {p1, p2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_111
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_a3 .. :try_end_111} :catch_147
    .catch Lcom/samsung/android/camera/core2/exception/CamAccessException; {:try_start_a3 .. :try_end_111} :catch_127
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a3 .. :try_end_111} :catch_127
    .catchall {:try_start_a3 .. :try_end_111} :catchall_156

    .line 1501
    :try_start_111
    invoke-virtual {p0, p3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setRepeatingKey(Lcom/samsung/android/camera/core2/CamCapability;)V

    if-eqz v0, :cond_119

    .line 1502
    sget-object p1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->RECONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    goto :goto_11b

    :cond_119
    sget-object p1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    :goto_11b
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setCamDeviceSessionState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)V

    .line 1503
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p2, "[CAMFWKPI] connectCamDevice X"

    invoke-static {p1, p2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_125
    .catchall {:try_start_111 .. :try_end_125} :catchall_156

    .line 1504
    monitor-exit p0

    return-void

    :catch_127
    move-exception p1

    .line 1495
    :try_start_128
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "createCaptureSession fail - "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1496
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->joinInitializeMakerThread()V

    .line 1497
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->releaseMaker()V

    .line 1498
    throw p1

    :catch_147
    move-exception p1

    .line 1491
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->joinInitializeMakerThread()V

    .line 1492
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->releaseMaker()V

    .line 1493
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string p3, "createCaptureSession fail"

    invoke-direct {p2, p3, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_156
    .catchall {:try_start_128 .. :try_end_156} :catchall_156

    :catchall_156
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected createBuilderConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;
    .registers 4

    .line 1393
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewRequestBuilderMap:Ljava/util/Map;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureRequestBuilderMap:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method

.method protected createDepthCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;
    .registers 6

    .line 1378
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageSize:Landroid/util/Size;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageFormat:I

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageSize:Landroid/util/Size;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v4, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 1317
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImageFormat:I

    .line 1318
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstUnCompPicCbImageFormat:I

    .line 1319
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    # aosp-port: drop the uncompressed YUV picture-callback stream; CHI's default
    # usecase rejects the resulting 5-stream configuration.
    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected declared-synchronized createMakerRequestBuilder()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1741
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    if-nez v0, :cond_e

    .line 1742
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createMakerRequestBuilder fail - mCamDevice is null"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_21

    .line 1743
    monitor-exit p0

    return-void

    .line 1745
    :cond_e
    :try_start_e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createRequestBuilder(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 1747
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureRequestBuilderMap:Ljava/util/Map;

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createRequestBuilder(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;
    :try_end_1f
    .catchall {:try_start_e .. :try_end_1f} :catchall_21

    .line 1749
    monitor-exit p0

    return-void

    :catchall_21
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected createPreviewCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 1302
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    .line 1304
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSubPreviewCbAvailable()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_23

    new-instance p1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbOption:Ljava/lang/Integer;

    invoke-direct {p1, v2, v3, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createPrivatePreviewSurface(Landroid/view/Surface;Lcom/samsung/android/camera/core2/CamCapability;I)Landroid/view/Surface;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "previewSurface",
            "camCapability",
            "flipMode"
        }
    .end annotation

    .line 1942
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1943
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapability;->getLensFacing()Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapability;->getSensorOrientation()Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x3

    aput-object v1, v0, v3

    const-string v1, "createPrivatePreviewSurface - %s, lensFacing %d, sensorOrientation %d, flipMode %d"

    .line 1942
    invoke-static {p0, v1, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_6b

    .line 1947
    :try_start_24
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->createPrivateSurface(Landroid/view/Surface;)Landroid/view/Surface;

    move-result-object p0

    const/16 p1, 0x11

    .line 1948
    invoke-static {p0, p1, v2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->setSurfaceFormat(Landroid/view/Surface;IZ)V

    .line 1949
    invoke-static {p0, v2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->setScalingMode(Landroid/view/Surface;I)V

    .line 1951
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapability;->getLensFacing()Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1952
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapability;->getSensorOrientation()Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 1950
    invoke-static {p0, p1, p2, p3}, Lcom/samsung/android/camera/core2/util/NativeUtils;->setSurfaceOrientation(Landroid/view/Surface;III)V
    :try_end_4f
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_24 .. :try_end_4f} :catch_50

    goto :goto_6c

    :catch_50
    move-exception p0

    .line 1956
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo p3, "set attribute for privatePreviewSurface fail - "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6b
    const/4 p0, 0x0

    :goto_6c
    return-object p0
.end method

.method protected createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 1333
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImageFormat:I

    .line 1334
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondUnCompPicCbImageFormat:I

    .line 1335
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    # aosp-port: drop the uncompressed YUV picture-callback stream; CHI's default
    # usecase rejects the resulting 5-stream configuration.
    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1283
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;

    .line 1284
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v4

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSource()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {v1, v2, v3, v4, p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;-><init>(Landroid/view/Surface;Ljava/lang/Integer;Landroid/util/Size;Ljava/lang/Class;)V

    new-instance p1, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;

    .line 1287
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewExtraSurfaceOption:Ljava/lang/Integer;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    invoke-direct {p1, v2, v3, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;-><init>(Landroid/view/Surface;Ljava/lang/Integer;Ljava/lang/Boolean;)V

    const/4 p0, 0x0

    invoke-direct {v0, v1, p0, p0, p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;)V

    return-object v0
.end method

.method protected createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 1349
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImageFormat:I

    .line 1350
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdUnCompPicCbImageFormat:I

    .line 1351
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    # aosp-port: drop the uncompressed YUV picture-callback stream; CHI's default
    # usecase rejects the resulting 5-stream configuration.
    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createThumbnailCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;
    .registers 4

    .line 1365
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCbImageFormat:I

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCbImageSize:Landroid/util/Size;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCbOption:Ljava/lang/Integer;

    invoke-direct {v0, v1, v2, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public declared-synchronized disconnectCamDevice()V
    .registers 4

    monitor-enter p0

    .line 1514
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "disconnectCamDevice"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1516
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->DISCONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkTransitState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_26

    .line 1519
    :try_start_11
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->closeCaptureSession()V
    :try_end_16
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_11 .. :try_end_16} :catch_1d
    .catchall {:try_start_11 .. :try_end_16} :catchall_26

    .line 1524
    :try_start_16
    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->DISCONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setCamDeviceSessionState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)V
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_26

    .line 1525
    monitor-exit p0

    return-void

    :catch_1d
    move-exception v0

    .line 1521
    :try_start_1e
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v2, "closeCaptureSession fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_26

    :catchall_26
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public dumpLatestRepeatingCaptureResult()V
    .registers 1

    .line 1532
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/BlockingReference;->getNow()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    .line 1534
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/DebugUtils;->dumpCaptureResult(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method protected final enableProducePreviewFrame(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 1879
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mEnableProducePreviewFrame:Z

    return-void
.end method

.method protected getCamDevicePreviewStateCallback()Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;
    .registers 1

    .line 2317
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    return-object p0
.end method

.method protected getCamDeviceSessionStateCallback()Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;
    .registers 1

    .line 2321
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    return-object p0
.end method

.method public getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;
    .registers 1

    .line 2345
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    return-object p0
.end method

.method public getLatestRepeatingCaptureResult()Landroid/hardware/camera2/CaptureResult;
    .registers 1

    .line 2329
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/BlockingReference;->getNow()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    return-object p0
.end method

.method public getMakerType()I
    .registers 1

    const/4 p0, 0x1

    return p0
.end method

.method public declared-synchronized getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    monitor-enter p0

    .line 2221
    :try_start_1
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 2222
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPublicSettingInternal(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    monitor-exit p0

    return-object p1

    :catchall_10
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;
    .registers 1

    .line 2361
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 2

    .line 2299
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "initializeMaker"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected final isProducePreviewFrameEnabled()Z
    .registers 1

    .line 1894
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mEnableProducePreviewFrame:Z

    return p0
.end method

.method public synthetic lambda$checkAvailableDeviceConfiguration$10$PhotoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 5

    .line 1015
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImageFormat:I

    if-nez v0, :cond_8

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondUnCompPicCbImageFormat:I

    if-eqz p0, :cond_16

    .line 1016
    :cond_8
    invoke-virtual {p1, p2}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableJpegPictureSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    :cond_16
    return-void

    .line 1017
    :cond_17
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p3

    aput-object p3, p2, v0

    const-string p3, "secondPicCbImgSize(%s) is not available"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic lambda$checkAvailableDeviceConfiguration$12$PhotoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 5

    .line 1025
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImageFormat:I

    if-nez v0, :cond_8

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdUnCompPicCbImageFormat:I

    if-eqz p0, :cond_16

    .line 1026
    :cond_8
    invoke-virtual {p1, p2}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableJpegPictureSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    :cond_16
    return-void

    .line 1027
    :cond_17
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p3

    aput-object p3, p2, v0

    const-string/jumbo p3, "thirdPicCbImgSize(%s) is not available"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic lambda$checkAvailableDeviceConfiguration$8$PhotoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 5

    .line 1005
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImageFormat:I

    if-nez v0, :cond_8

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstUnCompPicCbImageFormat:I

    if-eqz p0, :cond_16

    .line 1006
    :cond_8
    invoke-virtual {p1, p2}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableJpegPictureSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    :cond_16
    return-void

    .line 1007
    :cond_17
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p3

    aput-object p3, p2, v0

    const-string p3, "firstPicCbImgSize(%s) is not available"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic lambda$prepareSecondPicCbConfig$13$PhotoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 3

    .line 1197
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicFovAvailable()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 1198
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    or-int/lit16 p1, p1, 0x200

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    goto :goto_36

    .line 1199
    :cond_19
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_36

    .line 1200
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    :cond_36
    :goto_36
    return-void
.end method

.method public synthetic lambda$prepareThirdPicCbConfig$15$PhotoMakerBase(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 3

    .line 1224
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method protected on1stPrevRepeatingRequestApplied(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sequenceId"
        }
    .end annotation

    .line 2191
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "on1stPrevRepeatingRequestApplied : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onCamDeviceClosed()V
    .registers 2

    .line 2263
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceClosed"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onCamDeviceConnectFailed()V
    .registers 2

    .line 2248
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceConnectFailed"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onCamDeviceConnected()V
    .registers 2

    .line 2253
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceConnected"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onCamDeviceDisconnected()V
    .registers 2

    .line 2258
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceDisconnected"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected prepareDepthCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 1257
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageFormat:I

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 1258
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageFormat:I

    .line 1259
    invoke-virtual {p1, v2}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungDepthAvailableDepthSizes(I)Ljava/util/List;

    move-result-object v2

    .line 1258
    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getNearestSizeInRatio(Landroid/util/Size;Ljava/util/Collection;)Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageSize:Landroid/util/Size;

    goto :goto_18

    .line 1261
    :cond_16
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewDepthCbImageSize:Landroid/util/Size;

    .line 1263
    :goto_18
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageFormat:I

    if-eqz v0, :cond_2f

    .line 1264
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    iget v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageFormat:I

    .line 1265
    invoke-virtual {p1, v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungDepthAvailableDepthSizes(I)Ljava/util/List;

    move-result-object p1

    .line 1264
    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getNearestSizeInRatio(Landroid/util/Size;Ljava/util/Collection;)Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageSize:Landroid/util/Size;

    goto :goto_31

    .line 1267
    :cond_2f
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureDepthCbImageSize:Landroid/util/Size;

    :goto_31
    return-void
.end method

.method protected prepareFirstPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camCapability",
            "deviceConfiguration"
        }
    .end annotation

    .line 1175
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->isFirstPicCbImageSupported()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1176
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    :cond_c
    return-void
.end method

.method protected declared-synchronized preparePreviewBufferCallbackForwarder()V
    .registers 13

    monitor-enter p0

    .line 1627
    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getPaddedNV21BufferSize(Landroid/util/Size;)I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V

    .line 1629
    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getPaddedNV21BufferSize(Landroid/util/Size;)I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_21} :catch_25
    .catchall {:try_start_1 .. :try_end_21} :catchall_23

    .line 1634
    monitor-exit p0

    return-void

    :catchall_23
    move-exception v0

    goto :goto_2e

    :catch_25
    move-exception v0

    .line 1632
    :try_start_26
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v2, "prepareBufferCallbackForwarder fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_23

    :goto_2e
    monitor-exit p0

    throw v0
.end method

.method protected preparePreviewCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1080
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object v0

    .line 1081
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_15

    if-eqz v0, :cond_15

    .line 1082
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    goto :goto_1b

    .line 1084
    :cond_15
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    .line 1087
    :goto_1b
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSubPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object p1

    if-eqz p1, :cond_28

    .line 1089
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    goto :goto_2e

    .line 1091
    :cond_28
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    :goto_2e
    return-void
.end method

.method protected preparePrivateSurfaces(Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    const-string v0, "createPrivatePreviewSurface fail"

    if-nez p1, :cond_5

    return-void

    .line 2271
    :cond_5
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "preparePrivateSurfaces"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2276
    sget-object v1, Lcom/samsung/android/camera/core2/MakerPublicKey;->SEM_REQUEST_SENSOR_SENSOR_FLIP_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-direct {p0, v1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPublicSettingInternal(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 2278
    :try_start_27
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {p0, v2, p1, v1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createPrivatePreviewSurface(Landroid/view/Surface;Lcom/samsung/android/camera/core2/CamCapability;I)Landroid/view/Surface;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivatePreviewSurface:Landroid/view/Surface;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_31} :catch_53

    .line 2284
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v2

    if-eqz v2, :cond_4f

    .line 2286
    :try_start_37
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {p0, v2, p1, v1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->createPrivatePreviewSurface(Landroid/view/Surface;Lcom/samsung/android/camera/core2/CamCapability;I)Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivateExtraSurface:Landroid/view/Surface;
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_41} :catch_42

    goto :goto_52

    :catch_42
    move-exception p1

    .line 2288
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->joinInitializeMakerThread()V

    .line 2289
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->releaseMaker()V

    .line 2290
    new-instance p0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    invoke-direct {p0, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    :cond_4f
    const/4 p1, 0x0

    .line 2293
    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivateExtraSurface:Landroid/view/Surface;

    :goto_52
    return-void

    :catch_53
    move-exception p1

    .line 2280
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->joinInitializeMakerThread()V

    .line 2281
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->releaseMaker()V

    .line 2282
    new-instance p0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    invoke-direct {p0, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0
.end method

.method protected prepareRawPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camCapability",
            "deviceConfiguration"
        }
    .end annotation

    return-void
.end method

.method protected prepareSecondPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camCapability",
            "deviceConfiguration"
        }
    .end annotation

    .line 1193
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->isSecondPicCbImageSupported()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1194
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 p2, 0x2

    .line 1195
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    .line 1196
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$Dj7RiGGyx6knoFheepZQW8xHMR4;

    invoke-direct {v0, p0, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$Dj7RiGGyx6knoFheepZQW8xHMR4;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;)V

    invoke-virtual {p2, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1204
    :cond_21
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondUnCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method protected prepareSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1046
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1047
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    goto :goto_19

    .line 1048
    :cond_b
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_58

    .line 1050
    :try_start_11
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object v0
    :try_end_19
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_11 .. :try_end_19} :catch_4f

    .line 1058
    :goto_19
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setMainPreviewSurface(Landroid/view/Surface;)V

    const/4 v1, 0x1

    .line 1059
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceUsageType()I

    move-result v2

    if-ne v1, v2, :cond_36

    .line 1060
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    or-int/lit16 v1, v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    goto :goto_44

    .line 1062
    :cond_36
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit16 v1, v1, -0x401

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    .line 1064
    :goto_44
    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setMainPreviewSurfaceSize(Landroid/util/Size;)V

    .line 1065
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setPreviewExtraSurface(Landroid/view/Surface;)V

    return-void

    :catch_4f
    move-exception p0

    .line 1052
    new-instance p1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v0, "getSurfaceSize for previewSurface fail"

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1055
    :cond_58
    new-instance p0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string p1, "previewSurfaceSize is null."

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected prepareThirdPicCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1219
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->isThirdPicCbImageSupported()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1220
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getThirdPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 p1, 0x2

    .line 1221
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    .line 1222
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$qWIyZzQyOvsmnRzLwkfSGAWUBe0;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$qWIyZzQyOvsmnRzLwkfSGAWUBe0;

    .line 1223
    invoke-virtual {p1, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$YmpVZm15GiFFMw_27Mz0zPyb91M;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$PhotoMakerBase$YmpVZm15GiFFMw_27Mz0zPyb91M;-><init>(Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;)V

    .line 1224
    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1226
    :cond_27
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdUnCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method protected prepareThumbnailCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 1241
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 1242
    :goto_c
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableThumbnailSizes()Ljava/util/List;

    move-result-object p1

    .line 1241
    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getMinimumSizeInRatio(Landroid/util/Size;Ljava/util/Collection;)Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCbImageSize:Landroid/util/Size;

    return-void
.end method

.method protected produceExtraPreviewFrame(Landroid/media/Image;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "previewData"
        }
    .end annotation

    .line 1910
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivateExtraSurface:Landroid/view/Surface;

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_4f

    .line 1915
    :cond_d
    :try_start_d
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstExtraProduceFrame:Z

    if-eqz v0, :cond_30

    .line 1916
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "first produceExtraPreviewFrame : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/StringUtils;->toString(Landroid/media/Image;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1917
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstExtraProduceFrame:Z

    .line 1919
    :cond_30
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivateExtraSurface:Landroid/view/Surface;

    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->produceFrameWithYuv420(Landroid/view/Surface;Landroid/media/Image;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_35} :catch_36

    goto :goto_4f

    :catch_36
    move-exception p1

    .line 1921
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "produceFrameWithNV21 for privateExtraSurface fail - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    :cond_4f
    :goto_4f
    return-void
.end method

.method protected producePreviewFrame(Landroid/media/Image;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "previewData"
        }
    .end annotation

    .line 1843
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstPreviewProduceFrame:Z

    if-eqz v1, :cond_12

    const-string v1, " first "

    goto :goto_14

    :cond_12
    const-string v1, ""

    :goto_14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-producePreviewFrame"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V

    .line 1845
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->isProducePreviewFrameEnabled()Z

    move-result v0

    if-eqz v0, :cond_93

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->isRepeatingModeEnabled(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)Z

    move-result v0

    if-eqz v0, :cond_36

    goto :goto_93

    .line 1851
    :cond_36
    :try_start_36
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstPreviewProduceFrame:Z

    if-eqz v0, :cond_69

    .line 1852
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[CAMFWKPI] first producePreviewFrame E - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/StringUtils;->toString(Landroid/media/Image;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1853
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivatePreviewSurface:Landroid/view/Surface;

    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->produceFrameWithYuv420(Landroid/view/Surface;Landroid/media/Image;)V

    .line 1854
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "[CAMFWKPI] first producePreviewFrame X"

    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1855
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mIsFirstPreviewProduceFrame:Z
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_65} :catch_74
    .catchall {:try_start_36 .. :try_end_65} :catchall_72

    .line 1863
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    return-void

    .line 1859
    :cond_69
    :try_start_69
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivatePreviewSurface:Landroid/view/Surface;

    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->produceFrameWithYuv420(Landroid/view/Surface;Landroid/media/Image;)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6e} :catch_74
    .catchall {:try_start_69 .. :try_end_6e} :catchall_72

    .line 1863
    :goto_6e
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    goto :goto_8e

    :catchall_72
    move-exception p0

    goto :goto_8f

    :catch_74
    move-exception p1

    .line 1861
    :try_start_75
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "produceFrameWithNV21 for privatePreviewSurface fail - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_8d
    .catchall {:try_start_75 .. :try_end_8d} :catchall_72

    goto :goto_6e

    :goto_8e
    return-void

    .line 1863
    :goto_8f
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    .line 1864
    throw p0

    .line 1847
    :cond_93
    :goto_93
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    return-void
.end method

.method protected releaseMaker()V
    .registers 3

    .line 2304
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2306
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivatePreviewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_15

    .line 2307
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "Deleting Private Surface"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2308
    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPrivatePreviewSurface:Landroid/view/Surface;

    :cond_15
    const/4 v0, 0x0

    .line 2311
    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->enableProducePreviewFrame(Z)V

    .line 2312
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->reset()V

    return-void
.end method

.method public declared-synchronized restartPreviewRepeating()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1583
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "restartPreviewRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1585
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_22

    .line 1588
    :try_start_11
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->restartPreviewRepeating()I

    move-result v0
    :try_end_17
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_11 .. :try_end_17} :catch_19
    .catchall {:try_start_11 .. :try_end_17} :catchall_22

    monitor-exit p0

    return v0

    :catch_19
    move-exception v0

    .line 1590
    :try_start_1a
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v2, "restartPreviewRepeating fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_22

    :catchall_22
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected final sendJpegThumbnail(Lcom/samsung/android/camera/core2/util/ImageBuffer;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pictureData"
        }
    .end annotation

    .line 1824
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->getImageInfo()Lcom/samsung/android/camera/core2/util/ImageInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getCaptureResult()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v0

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->JPEG_THUMBNAIL_SIZE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/util/Size;

    .line 1825
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendJpegThumbnail - pictureData "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", Thumbnail size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1827
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCallback:Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;

    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->extractThumbnailFromJpeg(Lcom/samsung/android/camera/core2/util/ImageBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Lcom/samsung/android/camera/core2/util/ImgFormat;->JPEG:Lcom/samsung/android/camera/core2/util/ImgFormat;

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static/range {v1 .. v6}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$ThumbnailCallbackHelper;->onThumbnailTaken(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/util/ImgFormat;Landroid/util/Size;Lcom/samsung/android/camera/core2/CamDevice;)V

    return-void
.end method

.method public declared-synchronized setAePreCaptureTrigger(I)V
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
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 2043
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setAePreCaptureTrigger(%d)"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2045
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_2d

    .line 2048
    :try_start_1c
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/CamDevice;->setAePreCaptureTrigger(I)V
    :try_end_21
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_1c .. :try_end_21} :catch_23
    .catchall {:try_start_1c .. :try_end_21} :catchall_2d

    .line 2052
    monitor-exit p0

    return-void

    :catch_23
    move-exception p1

    .line 2050
    :try_start_24
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v1, "setAePreCaptureTrigger fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2d

    :catchall_2d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setAfAndAePreCaptureTrigger(II)V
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
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 2015
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setAfAndAePreCaptureTrigger(%d)(%d)"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2017
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_34

    .line 2020
    :try_start_23
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/camera/core2/CamDevice;->setAfAndAePreCaptureTrigger(II)V
    :try_end_28
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_23 .. :try_end_28} :catch_2a
    .catchall {:try_start_23 .. :try_end_28} :catchall_34

    .line 2024
    monitor-exit p0

    return-void

    :catch_2a
    move-exception p1

    .line 2022
    :try_start_2b
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v0, "setAfAndAePreCaptureTrigger fail"

    invoke-direct {p2, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_34

    :catchall_34
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMainPreviewCallback(Lcom/samsung/android/camera/core2/callback/PreviewCallback;Landroid/os/Handler;)I
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 2089
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setMainPreviewCallback(%s)"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2091
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$PreviewCallbackForwarder;

    .line 2092
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/android/camera/core2/callback/PreviewCallback;

    .line 2091
    invoke-static {p2}, Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;->newInstance(Lcom/samsung/android/camera/core2/callback/PreviewCallback;)Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    .line 2094
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {p2, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->compareState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z

    move-result p2
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_8f

    if-eqz p2, :cond_81

    .line 2096
    :try_start_3f
    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getPaddedNV21BufferSize(Landroid/util/Size;)I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V
    :try_end_4f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3f .. :try_end_4f} :catch_5b
    .catchall {:try_start_3f .. :try_end_4f} :catchall_8f

    .line 2103
    :try_start_4f
    sget-object p2, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    if-eqz p1, :cond_54

    goto :goto_55

    :cond_54
    move v2, v5

    :goto_55
    invoke-virtual {p0, p2, v2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p1
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_8f

    monitor-exit p0

    return p1

    :catch_5b
    move-exception p1

    .line 2099
    :try_start_5c
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setMainPreviewCallback - IllegalArgumentException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2100
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v0, "prepareBufferCallbackForwarder fail"

    invoke-direct {p2, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 2105
    :cond_81
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    if-eqz p1, :cond_88

    goto :goto_89

    :cond_88
    move v2, v5

    :goto_89
    invoke-virtual {p2, v0, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z
    :try_end_8c
    .catchall {:try_start_5c .. :try_end_8c} :catchall_8f

    const/4 p1, -0x1

    .line 2106
    monitor-exit p0

    return p1

    :catchall_8f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setPictureCallback(Lcom/samsung/android/camera/core2/callback/PictureCallback;Landroid/os/Handler;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .line 2068
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "setPictureCallback(%s)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2069
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$PictureCallbackForwarder;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/callback/PictureCallback;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

    return-void
.end method

.method public declared-synchronized setPrivateCommand(Lcom/samsung/android/camera/core2/MakerPrivateCommand;)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "privateCommand"
        }
    .end annotation

    monitor-enter p0

    .line 2204
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setPrivateCommand - %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "privateCommand"

    .line 2206
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2208
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 2210
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setPrivateCommandInternal(Lcom/samsung/android/camera/core2/MakerPrivateCommand;)I

    move-result p1
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_23

    monitor-exit p0

    return p1

    :catchall_23
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected setRawPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camCapability",
            "rawStreamConfigList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/camera/core2/CamCapability;",
            "Ljava/util/List<",
            "Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1123
    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 1124
    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 1125
    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v0, 0x0

    .line 1127
    iput v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImageFormat:I

    .line 1128
    iput v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbImageFormat:I

    .line 1129
    iput v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbImageFormat:I

    .line 1131
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSingleCamSupportMultiRawStream()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 1132
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/samsung/android/camera/core2/util/StreamConfigUtils;->getFirstOverFitRawStreamConfig(Ljava/util/List;Landroid/util/Size;)Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;

    move-result-object p1

    if-eqz p1, :cond_3b

    const/16 p2, 0x20

    .line 1134
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImageFormat:I

    .line 1135
    new-instance p2, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getDeviceId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;-><init>(Landroid/util/Size;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    :cond_3b
    return-void

    .line 1140
    :cond_3c
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_40
    :goto_40
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;

    .line 1141
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    .line 1142
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getDeviceId()I

    move-result v1

    .line 1143
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getSensorPixelMode()Lcom/samsung/android/camera/core2/PublicMetadata$SensorPixelMode;

    move-result-object v2

    .line 1145
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-nez v3, :cond_6e

    .line 1146
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getFormat()I

    move-result p2

    iput p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImageFormat:I

    .line 1147
    new-instance p2, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1, v2}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;-><init>(Landroid/util/Size;Ljava/lang/String;Lcom/samsung/android/camera/core2/PublicMetadata$SensorPixelMode;)V

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    goto :goto_40

    .line 1148
    :cond_6e
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x2

    if-nez v3, :cond_9a

    .line 1149
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getFormat()I

    move-result p2

    iput p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbImageFormat:I

    .line 1150
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbOption:Ljava/lang/Integer;

    .line 1151
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbOption:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    shl-int/lit8 v3, v1, 0x10

    or-int/2addr p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbOption:Ljava/lang/Integer;

    .line 1152
    new-instance p2, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1, v2}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;-><init>(Landroid/util/Size;Ljava/lang/String;Lcom/samsung/android/camera/core2/PublicMetadata$SensorPixelMode;)V

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    goto :goto_40

    .line 1153
    :cond_9a
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-nez v3, :cond_40

    .line 1154
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$SecStreamConfig;->getFormat()I

    move-result p2

    iput p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbImageFormat:I

    .line 1155
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbOption:Ljava/lang/Integer;

    .line 1156
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbOption:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    shl-int/lit8 v3, v1, 0x10

    or-int/2addr p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbOption:Ljava/lang/Integer;

    .line 1157
    new-instance p2, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1, v2}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;-><init>(Landroid/util/Size;Ljava/lang/String;Lcom/samsung/android/camera/core2/PublicMetadata$SensorPixelMode;)V

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    goto/16 :goto_40

    :cond_c6
    return-void
.end method

.method public setRawPictureCallback(Lcom/samsung/android/camera/core2/callback/RawPictureCallback;Landroid/os/Handler;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .line 2162
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "setRawPictureCallback(%s)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2163
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$RawPictureCallbackForwarder;

    .line 2164
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    .line 2163
    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/callback/RawPictureCallback;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRawPictureCallback:Lcom/samsung/android/camera/core2/callback/RawPictureCallback;

    return-void
.end method

.method protected setRepeatingKey(Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 1408
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_c

    move v2, v3

    goto :goto_d

    :cond_c
    move v2, v4

    :goto_d
    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1409
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_SUB_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    .line 1410
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSubPreviewCbUseRequestSampling()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_21

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbFrameRate:Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;

    goto :goto_23

    :cond_21
    sget-object v2, Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;->RATIO_MAX_PREVIEW_FPS:Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;

    :goto_23
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    if-eqz v5, :cond_29

    move v5, v3

    goto :goto_2a

    :cond_29
    move v5, v4

    .line 1409
    :goto_2a
    invoke-virtual {v0, v1, v2, v5}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;Z)Z

    .line 1413
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v2

    if-eqz v2, :cond_39

    move v2, v3

    goto :goto_3a

    :cond_39
    move v2, v4

    :goto_3a
    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1414
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 1415
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object p0

    if-eqz p0, :cond_50

    goto :goto_51

    :cond_50
    move v3, v4

    :goto_51
    invoke-virtual {p1, v0, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    goto :goto_67

    .line 1417
    :cond_55
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->preparePrivateSurfaces(Lcom/samsung/android/camera/core2/CamCapability;)V

    .line 1418
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object p0

    if-eqz p0, :cond_63

    goto :goto_64

    :cond_63
    move v3, v4

    :goto_64
    invoke-virtual {p1, v0, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    :goto_67
    return-void
.end method

.method public declared-synchronized setSubPreviewCallback(Lcom/samsung/android/camera/core2/callback/PreviewCallback;Landroid/os/Handler;)I
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 2127
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setSubPreviewCallback(%s)"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2129
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$PreviewCallbackForwarder;

    .line 2130
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/android/camera/core2/callback/PreviewCallback;

    .line 2129
    invoke-static {p2}, Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;->newInstance(Lcom/samsung/android/camera/core2/callback/PreviewCallback;)Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    .line 2132
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {p2, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->compareState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z

    move-result p2
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_8f

    if-eqz p2, :cond_81

    .line 2134
    :try_start_3f
    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getPaddedNV21BufferSize(Landroid/util/Size;)I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V
    :try_end_4f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3f .. :try_end_4f} :catch_5b
    .catchall {:try_start_3f .. :try_end_4f} :catchall_8f

    .line 2141
    :try_start_4f
    sget-object p2, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_SUB_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    if-eqz p1, :cond_54

    goto :goto_55

    :cond_54
    move v2, v5

    :goto_55
    invoke-virtual {p0, p2, v2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p1
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_8f

    monitor-exit p0

    return p1

    :catch_5b
    move-exception p1

    .line 2137
    :try_start_5c
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setSubPreviewCallback - IllegalArgumentException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2138
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v0, "prepareBufferCallbackForwarder fail"

    invoke-direct {p2, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 2143
    :cond_81
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_SUB_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    if-eqz p1, :cond_88

    goto :goto_89

    :cond_88
    move v2, v5

    :goto_89
    invoke-virtual {p2, v0, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z
    :try_end_8c
    .catchall {:try_start_5c .. :try_end_8c} :catchall_8f

    const/4 p1, -0x1

    .line 2144
    monitor-exit p0

    return p1

    :catchall_8f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setThumbnailCallback(Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;Landroid/os/Handler;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .line 2181
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "setThumbnailCallback(%s)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2182
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$ThumbnailCallbackForwarder;

    .line 2183
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    .line 2182
    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThumbnailCallback:Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;

    return-void
.end method

.method public declared-synchronized setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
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
            "TT;>;TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    const-string v0, "CaptureRequest key"

    .line 1979
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1981
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setTrigger - %s : %s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/StringUtils;->deepToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1983
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_35

    .line 1986
    :try_start_24
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/camera/core2/CamDevice;->setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_29
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_24 .. :try_end_29} :catch_2b
    .catchall {:try_start_24 .. :try_end_29} :catchall_35

    .line 1990
    monitor-exit p0

    return-void

    :catch_2b
    move-exception p1

    .line 1988
    :try_start_2c
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v0, "setTrigger fail"

    invoke-direct {p2, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_35

    :catchall_35
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected final startBurstPictureRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I
    .registers 10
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
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1768
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string/jumbo v2, "startBurstPictureRepeatingInternal - requestOptions %s"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1771
    :try_start_e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungControlMaxBurstShotFps()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_91

    sget-object v0, Lcom/samsung/android/camera/core2/util/MemoryUtils$MemoryLevel;->MID:Lcom/samsung/android/camera/core2/util/MemoryUtils$MemoryLevel;

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/MemoryUtils;->isGreaterThan(Lcom/samsung/android/camera/core2/util/MemoryUtils$MemoryLevel;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 1772
    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicTypeRequested(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)Z

    move-result v0

    const/16 v1, 0x64

    if-nez v0, :cond_77

    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_UN_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicTypeRequested(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_77

    .line 1776
    :cond_37
    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->SECOND_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicTypeRequested(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)Z

    move-result v0

    if-nez v0, :cond_5d

    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->SECOND_UN_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->isPicTypeRequested(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)Z

    move-result v0

    if-eqz v0, :cond_48

    goto :goto_5d

    .line 1781
    :cond_48
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$BurstPictureBufferCallbackForwarder;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 1782
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->estimateJpegBufferSize(Landroid/util/Size;I)I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x1

    move-object v2, p0

    .line 1781
    invoke-virtual/range {v2 .. v7}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V

    goto :goto_99

    .line 1777
    :cond_5d
    :goto_5d
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$BurstPictureBufferCallbackForwarder;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 1778
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->estimateJpegBufferSize(Landroid/util/Size;I)I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    .line 1777
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V

    goto :goto_99

    .line 1773
    :cond_77
    :goto_77
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$BurstPictureBufferCallbackForwarder;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mBurstPictureBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 1774
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->estimateJpegBufferSize(Landroid/util/Size;I)I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    .line 1773
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V

    goto :goto_99

    .line 1786
    :cond_91
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "startBurstPictureRepeatingInternal - don\'t use BurstPictureBufferForwarder"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_99
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_99} :catch_aa

    .line 1793
    :goto_99
    :try_start_99
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamDevice;->startBurstPictureRepeating(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I

    move-result p0
    :try_end_9f
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_99 .. :try_end_9f} :catch_a0

    return p0

    :catch_a0
    move-exception p0

    .line 1795
    new-instance p1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v0, "startBurstPictureRepeating fail"

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_aa
    move-exception p0

    .line 1789
    new-instance p1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v0, "prepareBufferCallbackForwarder fail"

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public declared-synchronized startPreviewRepeating()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1546
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "[CAMFWKPI] startPreviewRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1548
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 1550
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->preparePreviewBufferCallbackForwarder()V

    .line 1552
    sget-object v0, Lcom/samsung/android/camera/core2/MakerPublicKey;->REQUEST_CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Landroid/util/Range;

    const/16 v2, 0x1e

    .line 1553
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 1555
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v1, v0}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->calculateRepeatingCount(Ljava/lang/Integer;)V
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_c1

    .line 1558
    :try_start_40
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    .line 1559
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1560
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->SUB_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1561
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1562
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_DEPTH:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1563
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewDepthRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_AR_CORE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1564
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setArCoreRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1565
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 1566
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 1558
    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/CamDevice;->startPreviewRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)I

    move-result v0
    :try_end_98
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_40 .. :try_end_98} :catch_9a
    .catchall {:try_start_40 .. :try_end_98} :catchall_c1

    monitor-exit p0

    return v0

    :catch_9a
    move-exception v0

    .line 1569
    :try_start_9b
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startPreviewRepeating fail: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1570
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "startPreviewRepeating fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_c1
    .catchall {:try_start_9b .. :try_end_c1} :catchall_c1

    :catchall_c1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected final stopBurstPictureRepeatingInternal()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1814
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopBurstPictureRepeatingInternal"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1817
    :try_start_8
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamDevice;->stopBurstPictureRepeating()I

    move-result p0
    :try_end_e
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_8 .. :try_end_e} :catch_f

    return p0

    :catch_f
    move-exception p0

    .line 1819
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v1, "stopBurstPictureRepeating fail"

    invoke-direct {v0, v1, p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public declared-synchronized stopRepeating()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1603
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1605
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_23

    .line 1608
    :try_start_12
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->stopRepeating()V
    :try_end_17
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_12 .. :try_end_17} :catch_19
    .catchall {:try_start_12 .. :try_end_17} :catchall_23

    .line 1612
    monitor-exit p0

    return-void

    :catch_19
    move-exception v0

    .line 1610
    :try_start_1a
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "stopRepeating fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_23

    :catchall_23
    move-exception v0

    monitor-exit p0

    throw v0
.end method
