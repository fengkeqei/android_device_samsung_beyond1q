.class abstract Lcom/samsung/android/camera/core2/maker/VideoMakerBase;
.super Lcom/samsung/android/camera/core2/maker/MakerBase;
.source "VideoMakerBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/maker/VideoMakerBase$VideoMakerRepeatingModeManager;
    }
.end annotation


# static fields
.field protected static final PREVIEW_BUFFER_FORWARDER_MAX_CONCURRENT:I = 0x2

.field protected static final PREVIEW_BUFFER_FORWARDER_MODE:I


# instance fields
.field private final VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

.field protected mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

.field private final mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

.field private final mCamDeviceRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

.field private final mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

.field protected final mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/util/BlockingReference<",
            "Landroid/hardware/camera2/CaptureResult;",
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

.field private mNeedPrepareSurface:Z

.field protected mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

.field private final mPrepareSurfaceCondition:Ljava/util/concurrent/locks/Condition;

.field private final mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mRecordStateCallback:Lcom/samsung/android/camera/core2/callback/RecordStateCallback;

.field protected final mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

.field private final mSessionStateCbLock:Ljava/lang/Object;

.field protected final mSubPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/util/MutableReference<",
            "Lcom/samsung/android/camera/core2/callbackutil/BufferForwarder;",
            ">;"
        }
    .end annotation
.end field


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

    .line 923
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/MakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 142
    new-instance p1, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$VideoMakerRepeatingModeManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$VideoMakerRepeatingModeManager;-><init>(Lcom/samsung/android/camera/core2/util/CLog$Tag;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    .line 144
    new-instance p1, Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-direct {p1}, Lcom/samsung/android/camera/core2/util/BlockingReference;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    .line 147
    new-instance p1, Lcom/samsung/android/camera/core2/util/MutableReference;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/util/MutableReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    .line 148
    new-instance p1, Lcom/samsung/android/camera/core2/util/MutableReference;

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/util/MutableReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSubPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    .line 149
    new-instance p1, Lcom/samsung/android/camera/core2/util/MutableReference;

    invoke-direct {p1, v0}, Lcom/samsung/android/camera/core2/util/MutableReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mBurstPictureBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    .line 152
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 153
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceCondition:Ljava/util/concurrent/locks/Condition;

    const/4 p1, 0x0

    .line 154
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    .line 156
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSessionStateCbLock:Ljava/lang/Object;

    .line 158
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    .line 169
    new-instance p1, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$1;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceBurstPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;

    .line 251
    new-instance p1, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$2;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

    .line 284
    new-instance p1, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$3;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$3;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    .line 526
    new-instance p1, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$4;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$4;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 725
    new-instance p1, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$5;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$5;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    const-string p0, "context"

    .line 924
    invoke-static {p2, p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method static synthetic access$100(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)Ljava/lang/Object;
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSessionStateCbLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$200(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)Ljava/util/concurrent/locks/ReentrantLock;
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method

.method static synthetic access$300(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)Z
    .registers 1

    .line 137
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    return p0
.end method

.method static synthetic access$302(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;Z)Z
    .registers 2

    .line 137
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    return p1
.end method

.method static synthetic access$400(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)Ljava/util/concurrent/locks/Condition;
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceCondition:Ljava/util/concurrent/locks/Condition;

    return-object p0
.end method

.method static synthetic access$500(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;)Z
    .registers 2

    .line 137
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->checkIfBokehAvailable(Lcom/samsung/android/camera/core2/CamCapability;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)Lcom/samsung/android/camera/core2/callback/RecordStateCallback;
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRecordStateCallback:Lcom/samsung/android/camera/core2/callback/RecordStateCallback;

    return-object p0
.end method

.method private checkIfBokehAvailable(Lcom/samsung/android/camera/core2/CamCapability;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 711
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureBokehAvailable()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_21

    .line 712
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureBokehSpecialEffectAvailable()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_21

    .line 713
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureVideoBokehAvailable()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 p0, 0x1

    :goto_22
    return p0
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$0(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Landroid/view/Surface;)V
    .registers 5

    .line 1017
    :try_start_0
    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object p2
    :try_end_4
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_0 .. :try_end_4} :catch_23

    .line 1021
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 1022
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

    .line 1019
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

.method static synthetic lambda$checkAvailableDeviceConfiguration$1(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Landroid/util/Size;)V
    .registers 5

    .line 1027
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    .line 1028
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

.method static synthetic lambda$checkAvailableDeviceConfiguration$11(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1119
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

.method static synthetic lambda$checkAvailableDeviceConfiguration$2(Lcom/samsung/android/camera/core2/CamCapability;Landroid/view/Surface;)V
    .registers 5

    .line 1035
    :try_start_0
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object p1
    :try_end_4
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_0 .. :try_end_4} :catch_3c

    .line 1040
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableVideoConfigurations()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/CamCapabilityContainer$VideoStreamConfig;

    .line 1041
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$VideoStreamConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move p0, v1

    goto :goto_27

    :cond_26
    move p0, v2

    :goto_27
    if-eqz p0, :cond_2a

    return-void

    .line 1047
    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object v0, Ljava/util/Locale;->UK:Ljava/util/Locale;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "firstRecorderSurfaceSize(%s) is not available"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_3c
    move-exception p0

    .line 1037
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSurfaceSize for firstRecorderSurface fail - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$3(Lcom/samsung/android/camera/core2/CamCapability;Landroid/view/Surface;)V
    .registers 5

    .line 1055
    :try_start_0
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object p1
    :try_end_4
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_0 .. :try_end_4} :catch_3c

    .line 1060
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableVideoConfigurations()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/CamCapabilityContainer$VideoStreamConfig;

    .line 1061
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapabilityContainer$VideoStreamConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move p0, v1

    goto :goto_27

    :cond_26
    move p0, v2

    :goto_27
    if-eqz p0, :cond_2a

    return-void

    .line 1067
    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object v0, Ljava/util/Locale;->UK:Ljava/util/Locale;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "secondRecorderSurfaceSize(%s) is not available"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_3c
    move-exception p0

    .line 1057
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSurfaceSize for secondRecorderSurface fail - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$checkAvailableDeviceConfiguration$4(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Landroid/view/Surface;)V
    .registers 5

    .line 1075
    :try_start_0
    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object p2
    :try_end_4
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_0 .. :try_end_4} :catch_23

    .line 1079
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 1080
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

    .line 1077
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getSurfaceSize for previewExtraSurface fail - "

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

    .line 1086
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 1087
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

    .line 1093
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailablePreviewSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 1094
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

    .line 1099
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

    .line 1109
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

.method static synthetic lambda$prepareSecondPicCbConfig$13(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1253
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

.method static synthetic lambda$prepareThirdPicCbConfig$15(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)Z
    .registers 1

    .line 1275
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

.method private setRecordSurfacePreAlloc()V
    .registers 7

    const-string/jumbo v0, "setRecordSurfacePreAlloc - X"

    .line 1800
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v1, 0x0

    .line 1802
    :try_start_9
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v2

    if-eqz v2, :cond_63

    iget-boolean v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    if-nez v2, :cond_14

    goto :goto_63

    .line 1807
    :cond_14
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object v2

    .line 1809
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v3

    const/16 v4, 0x1b58

    if-ge v3, v4, :cond_2c

    const/16 v3, 0x14

    .line 1810
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMakerShootingMode()I

    move-result v4

    if-ne v3, v4, :cond_53

    :cond_2c
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    if-eqz v3, :cond_53

    .line 1811
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "setRecordSurfacePreAlloc - prepareSurface "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1812
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/CamDevice;->prepareSurface(Landroid/view/Surface;)V

    goto :goto_be

    .line 1814
    :cond_53
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v3, "setRecordSurfacePreAlloc - prepareSurface skip"

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1815
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceCondition:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Condition;->signalAll()V

    .line 1816
    iput-boolean v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    goto :goto_be

    .line 1803
    :cond_63
    :goto_63
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setRecordSurfacePreAlloc - return "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mNeedPrepareSurface"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_8c
    .catch Lcom/samsung/android/camera/core2/exception/CamAccessException; {:try_start_9 .. :try_end_8c} :catch_99
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_9 .. :try_end_8c} :catch_99
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_9 .. :try_end_8c} :catch_99
    .catchall {:try_start_9 .. :try_end_8c} :catchall_97

    .line 1823
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1824
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_97
    move-exception v1

    goto :goto_c9

    :catch_99
    move-exception v2

    .line 1819
    :try_start_9a
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "setRecordSurfacePreAlloc - prepareSurface failed : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/util/AndroidException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1820
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceCondition:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v2}, Ljava/util/concurrent/locks/Condition;->signalAll()V

    .line 1821
    iput-boolean v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z
    :try_end_be
    .catchall {:try_start_9a .. :try_end_be} :catchall_97

    .line 1823
    :goto_be
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1824
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    .line 1823
    :goto_c9
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1824
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1825
    throw v1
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

    .line 936
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "addMainPreviewSurface - %s"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "mainPreviewSurface"

    .line 938
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 940
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_87

    .line 944
    :try_start_1c
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object v0
    :try_end_20
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_1c .. :try_end_20} :catch_7e
    .catchall {:try_start_1c .. :try_end_20} :catchall_87

    .line 949
    :try_start_20
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_28
    .catchall {:try_start_20 .. :try_end_28} :catchall_87

    if-eqz v1, :cond_65

    .line 955
    :try_start_2a
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/CamDevice;->addMainPreviewSurface(Landroid/view/Surface;)V
    :try_end_2f
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_2a .. :try_end_2f} :catch_3b
    .catchall {:try_start_2a .. :try_end_2f} :catchall_87

    .line 964
    :try_start_2f
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setMainPreviewSurface(Landroid/view/Surface;)V

    .line 965
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p1, v0, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_87

    .line 966
    monitor-exit p0

    return-void

    :catch_3b
    move-exception p1

    .line 957
    :try_start_3c
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;->getType()Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    if-ne v0, v1, :cond_5d

    .line 958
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

    .line 960
    :cond_5d
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v1, "addMainPreviewSurface fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 950
    :cond_65
    new-instance p1, Ljava/lang/IllegalArgumentException;

    sget-object v1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const-string v3, "mainPreviewSurfaceSize %s is not equal with previous size %s getting in connectCamDevice"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v4

    .line 951
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    aput-object v0, v5, v2

    .line 950
    invoke-static {v1, v3, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_7e
    move-exception p1

    .line 946
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v1, "getSurfaceSize for mainPreviewSurface fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_87
    .catchall {:try_start_3c .. :try_end_87} :catchall_87

    :catchall_87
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

    .line 1899
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "applyMultiRepeatingKey"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1903
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_b
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ge v2, v0, :cond_38

    aget-object v6, p1, v2

    .line 1904
    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v8, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    aput-object v8, v4, v1

    iget-object v8, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    aput-object v8, v4, v5

    const-string v5, "applyMultiRepeatingKey - %s, enable %b"

    invoke-static {v7, v5, v4}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1905
    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    iget-object v5, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v4, v5, v6}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    move-result v4

    or-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_38
    if-eqz v3, :cond_53

    .line 1909
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-eq p1, v5, :cond_4e

    if-eq p1, v4, :cond_49

    goto :goto_53

    .line 1913
    :cond_49
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startRecordRepeating()I

    move-result p0

    return p0

    .line 1911
    :cond_4e
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_53
    :goto_53
    const/4 p0, -0x1

    return p0
.end method

.method protected final applyPrivateKey(Lcom/samsung/android/camera/core2/MakerPrivateKey;Z)I
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "privateKey",
            "condition"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/samsung/android/camera/core2/MakerPrivateKey<",
            "TT;>;Z)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2030
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/MakerPrivateKey;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "applyPrivateSetting - privateKey: %s"

    invoke-static {v0, p1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_2d

    .line 2033
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-eq p1, v1, :cond_28

    const/4 p2, 0x2

    if-eq p1, p2, :cond_23

    goto :goto_2d

    .line 2037
    :cond_23
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startRecordRepeating()I

    move-result p0

    return p0

    .line 2035
    :cond_28
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_2d
    :goto_2d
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

    .line 1967
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 1969
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->backUpCurMaxRepeatingFrameRate(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;)V

    .line 1970
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;Z)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 1971
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-eq p1, v2, :cond_38

    if-eq p1, v4, :cond_33

    goto :goto_3d

    .line 1975
    :cond_33
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startRecordRepeating()I

    move-result p0

    return p0

    .line 1973
    :cond_38
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_3d
    :goto_3d
    const/4 p0, -0x1

    return p0
.end method

.method protected final applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I
    .registers 8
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

    .line 1999
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "applyRepeatingKey - %s, enable %b"

    invoke-static {v0, v3, v2}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2001
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->backUpCurMaxRepeatingFrameRate(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;)V

    .line 2002
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 2003
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object p1

    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result p1

    if-eq p1, v4, :cond_35

    if-eq p1, v1, :cond_30

    goto :goto_3a

    .line 2007
    :cond_30
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startRecordRepeating()I

    move-result p0

    return p0

    .line 2005
    :cond_35
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0

    :cond_3a
    :goto_3a
    const/4 p0, -0x1

    return p0
.end method

.method protected final checkAvailableDeviceConfiguration(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 6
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

    .line 1004
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "checkAvailableDeviceConfiguration"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1006
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object p1

    .line 1008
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

    .line 1009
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

    .line 1014
    :goto_31
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$xBUQVXeNoGqLM6mlrq-LNt9QXvg;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$xBUQVXeNoGqLM6mlrq-LNt9QXvg;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1026
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$2uZ0rac3aNONDXJMJA5mASm6jNI;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$2uZ0rac3aNONDXJMJA5mASm6jNI;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1032
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$NIcb7bj4wIr2vLo-3sW62jgEjdY;

    invoke-direct {v2, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$NIcb7bj4wIr2vLo-3sW62jgEjdY;-><init>(Lcom/samsung/android/camera/core2/CamCapability;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1052
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondRecorderSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$JE73cMISPZniJTrsZvrPPubPFcQ;

    invoke-direct {v2, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$JE73cMISPZniJTrsZvrPPubPFcQ;-><init>(Lcom/samsung/android/camera/core2/CamCapability;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1072
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$cNNfEFU5ZqCliTqEIQ05BzZC_G4;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$cNNfEFU5ZqCliTqEIQ05BzZC_G4;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1084
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$_slT-o2o2y6phPxvMvFQlwt6y1A;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$_slT-o2o2y6phPxvMvFQlwt6y1A;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1091
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSubPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$ou3NwwzET6_79qa5E-1g2DExIAE;

    invoke-direct {v2, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$ou3NwwzET6_79qa5E-1g2DExIAE;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1098
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$iFUIlHlx16CoJwcMPXttqk28iBg;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$iFUIlHlx16CoJwcMPXttqk28iBg;

    .line 1099
    invoke-virtual {v1, v2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$S4o_shP_JdBHMNNZ4sMFagfzvzk;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$S4o_shP_JdBHMNNZ4sMFagfzvzk;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    .line 1100
    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1108
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$BwnAMRpeUUNwhPERBmCgUJH2p78;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$BwnAMRpeUUNwhPERBmCgUJH2p78;

    .line 1109
    invoke-virtual {v1, v2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$qlOzaJ2CqzVmnrw4bMxWp9H9qOc;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$qlOzaJ2CqzVmnrw4bMxWp9H9qOc;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    .line 1110
    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1118
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getThirdPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    sget-object v1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$OAfOTfL-JBNyyLQS5bKOU_3gweo;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$OAfOTfL-JBNyyLQS5bKOU_3gweo;

    .line 1119
    invoke-virtual {p2, v1}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p2

    new-instance v1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$IZyBDDOQtoCZV82hDItoiWgopuc;

    invoke-direct {v1, p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$IZyBDDOQtoCZV82hDItoiWgopuc;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;)V

    .line 1120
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

    .line 983
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "checkValidConnection"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const-string p0, "camDevice"

    .line 984
    invoke-static {p1, p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 985
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->checkValidDeviceStatus()V

    const-string p0, "deviceConfiguration"

    .line 986
    invoke-static {p2, p0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 987
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object p0

    const-string p1, "parameters in deviceConfiguration"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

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

    .line 1411
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "[CAMFWKPI] connectCamDevice E - %s, %s, %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v4, 0x2

    .line 1412
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    .line 1411
    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1414
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->checkValidConnection(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    const-string v0, "callback"

    .line 1415
    invoke-static {p3, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1416
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->checkAvailableDeviceConfiguration(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1418
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1420
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v1

    if-eqz v0, :cond_36

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->RECONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    goto :goto_38

    :cond_36
    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    :goto_38
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkTransitState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z

    .line 1422
    const-class v1, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$StateCallbackForwarder;

    .line 1423
    invoke-static {p4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p4

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {p4, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/os/Handler;

    .line 1422
    invoke-static {v1, p3, p4}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/samsung/android/camera/core2/callback/MakerStateCallback;

    iput-object p3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMakerStateCallback:Lcom/samsung/android/camera/core2/callback/MakerStateCallback;

    .line 1425
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object p3

    .line 1426
    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    .line 1428
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1429
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareRecorderSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1430
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->preparePreviewCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1431
    invoke-virtual {p0, p3, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareFirstPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1432
    invoke-virtual {p0, p3, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareSecondPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1433
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareThirdPicCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V

    .line 1435
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getDeviceUsageType()I

    move-result p4

    iput p4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mDeviceUsageType:I

    .line 1436
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getPictureEncodeFormat()I

    move-result p4

    iput p4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPictureEncodeFormat:I

    if-eqz v0, :cond_9a

    .line 1439
    invoke-virtual {p0, v3}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->enableProcesses(Z)V

    .line 1440
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "-releaseMaker"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V

    .line 1441
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->releaseMaker()V

    .line 1442
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    .line 1445
    :cond_9a
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->startInitializeMakerThread()V
    :try_end_9d
    .catchall {:try_start_1 .. :try_end_9d} :catchall_140

    .line 1448
    :try_start_9d
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createMakerRequestBuilder()V

    .line 1449
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/CamCapability;->getAvailableSamsungSessionKeyNames()Ljava/util/List;

    move-result-object p4

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;->getSessionKeys()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0, p4, v1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setSessionKeys(Ljava/util/List;Ljava/util/Map;)V

    .line 1451
    iget-object p4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "[CAMFWKPI] createCaptureSession E"

    invoke-static {p4, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1452
    new-instance p4, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    .line 1454
    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;

    move-result-object v1

    .line 1455
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createBuilderConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    move-result-object v2

    .line 1456
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->buildCameraParameter(Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;)Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;

    move-result-object p2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    invoke-direct {p4, v1, v2, p2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V

    .line 1458
    invoke-virtual {p0, p3}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createPreviewCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setPreviewCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1459
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setFirstPicCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1460
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setSecondPicCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    .line 1461
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->setThirdPicCbConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;)Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$Builder;->build()Lcom/samsung/android/camera/core2/container/SessionConfig;

    move-result-object p2

    .line 1452
    invoke-virtual {p1, p2}, Lcom/samsung/android/camera/core2/CamDevice;->createCaptureSession(Lcom/samsung/android/camera/core2/container/SessionConfig;)V

    .line 1462
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p2, "[CAMFWKPI] createCaptureSession X"

    invoke-static {p1, p2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_fb
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_9d .. :try_end_fb} :catch_131
    .catch Lcom/samsung/android/camera/core2/exception/CamAccessException; {:try_start_9d .. :try_end_fb} :catch_111
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9d .. :try_end_fb} :catch_111
    .catchall {:try_start_9d .. :try_end_fb} :catchall_140

    .line 1474
    :try_start_fb
    invoke-virtual {p0, p3}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setRepeatingKey(Lcom/samsung/android/camera/core2/CamCapability;)V

    if-eqz v0, :cond_103

    .line 1475
    sget-object p1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->RECONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    goto :goto_105

    :cond_103
    sget-object p1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    :goto_105
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setCamDeviceSessionState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)V

    .line 1476
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p2, "[CAMFWKPI] connectCamDevice X"

    invoke-static {p1, p2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_10f
    .catchall {:try_start_fb .. :try_end_10f} :catchall_140

    .line 1477
    monitor-exit p0

    return-void

    :catch_111
    move-exception p1

    .line 1468
    :try_start_112
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 1469
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->joinInitializeMakerThread()V

    .line 1470
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->releaseMaker()V

    .line 1471
    throw p1

    :catch_131
    move-exception p1

    .line 1464
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->joinInitializeMakerThread()V

    .line 1465
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->releaseMaker()V

    .line 1466
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string p3, "createCaptureSession fail"

    invoke-direct {p2, p3, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_140
    .catchall {:try_start_112 .. :try_end_140} :catchall_140

    :catchall_140
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected createBuilderConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;
    .registers 4

    .line 1375
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPreviewRequestBuilderMap:Ljava/util/Map;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPictureRequestBuilderMap:Ljava/util/Map;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRecordRequestBuilderMap:Ljava/util/Map;

    invoke-direct {v0, v1, v2, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method

.method protected createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    # aosp-port: the video snapshot streams (JPEG + its YUV source) push the
    # session to five streams, which CHI rejects with -38 and the camera then
    # dies.  Video recording itself only needs preview + recorder + previewCb.
    const/4 v0, 0x0
    return-object v0

    .line 1327
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImageFormat:I

    .line 1328
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstUnCompPicCbImageFormat:I

    .line 1329
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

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

    .line 2049
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    if-eqz v0, :cond_1e

    .line 2050
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createRequestBuilder(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 2052
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPictureRequestBuilderMap:Ljava/util/Map;

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createRequestBuilder(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 2054
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRecordRequestBuilderMap:Ljava/util/Map;

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->createRequestBuilder(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;

    goto :goto_25

    .line 2057
    :cond_1e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createMakerRequestBuilder fail - mCamDevice is null"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_27

    .line 2059
    :goto_25
    monitor-exit p0

    return-void

    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected createPreviewCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 1312
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;

    .line 1313
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureVideoPreviewCb()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_19

    new-instance p1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbOption:Ljava/lang/Integer;

    invoke-direct {p1, v2, v3, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    goto :goto_1a

    :cond_19
    move-object p1, v1

    :goto_1a
    invoke-direct {v0, p1, v1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 1343
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImageFormat:I

    .line 1344
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondUnCompPicCbImageFormat:I

    .line 1345
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    invoke-direct {v0, v1, v2, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1293
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;

    .line 1294
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v4

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSource()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {v1, v2, v3, v4, p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;-><init>(Landroid/view/Surface;Ljava/lang/Integer;Landroid/util/Size;Ljava/lang/Class;)V

    new-instance p1, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;

    .line 1295
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstRecordSurfaceOption:Ljava/lang/Integer;

    invoke-direct {p1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;-><init>(Landroid/view/Surface;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;

    .line 1296
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getSecondRecorderSurface()Landroid/view/Surface;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondRecordSurfaceOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;-><init>(Landroid/view/Surface;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;

    .line 1297
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPreviewExtraSurfaceOption:Ljava/lang/Integer;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    invoke-direct {v3, v4, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;-><init>(Landroid/view/Surface;Ljava/lang/Integer;Ljava/lang/Boolean;)V

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;)V

    return-object v0
.end method

.method protected createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 1359
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImageFormat:I

    .line 1360
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdUnCompPicCbImageFormat:I

    .line 1361
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    invoke-direct {v0, v1, v2, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method public declared-synchronized disconnectCamDevice()V
    .registers 4

    monitor-enter p0

    .line 1487
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "disconnectCamDevice"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1489
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->DISCONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkTransitState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_26

    .line 1492
    :try_start_11
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->closeCaptureSession()V
    :try_end_16
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_11 .. :try_end_16} :catch_1d
    .catchall {:try_start_11 .. :try_end_16} :catchall_26

    .line 1497
    :try_start_16
    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->DISCONNECTING:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setCamDeviceSessionState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)V
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_26

    .line 1498
    monitor-exit p0

    return-void

    :catch_1d
    move-exception v0

    .line 1494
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

    .line 1504
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/BlockingReference;->getNow()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    .line 1506
    invoke-static {p0}, Lcom/samsung/android/camera/core2/util/DebugUtils;->dumpCaptureResult(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method protected getCamDevicePreviewStateCallback()Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;
    .registers 1

    .line 2063
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    return-object p0
.end method

.method protected getCamDeviceRecordStateCallback()Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;
    .registers 1

    .line 2068
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    return-object p0
.end method

.method getCamDeviceSessionStateCallback()Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;
    .registers 1

    .line 2150
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    return-object p0
.end method

.method public getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;
    .registers 1

    .line 1537
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    return-object p0
.end method

.method public getLatestRepeatingCaptureResult()Landroid/hardware/camera2/CaptureResult;
    .registers 1

    .line 1513
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/BlockingReference;->getNow()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    return-object p0
.end method

.method public getMakerType()I
    .registers 1

    const/4 p0, 0x2

    return p0
.end method

.method public declared-synchronized getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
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

    .line 1564
    :try_start_1
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 1568
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRecordRequestBuilderMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1569
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/CamDevice;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 1570
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest$Builder;

    goto :goto_3d

    :cond_3c
    move-object v0, v2

    :goto_3d
    if-eqz v0, :cond_45

    .line 1575
    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1
    :try_end_43
    .catchall {:try_start_1 .. :try_end_43} :catchall_47

    monitor-exit p0

    return-object p1

    .line 1577
    :cond_45
    monitor-exit p0

    return-object v2

    :catchall_47
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;
    .registers 1

    .line 1553
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 2

    .line 2181
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "initializeMaker"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$checkAvailableDeviceConfiguration$10$VideoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 5

    .line 1111
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImageFormat:I

    if-nez v0, :cond_8

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondUnCompPicCbImageFormat:I

    if-eqz p0, :cond_16

    .line 1112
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

    .line 1113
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

.method public synthetic lambda$checkAvailableDeviceConfiguration$12$VideoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 5

    .line 1121
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImageFormat:I

    if-nez v0, :cond_8

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdUnCompPicCbImageFormat:I

    if-eqz p0, :cond_16

    .line 1122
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

    .line 1123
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

.method public synthetic lambda$checkAvailableDeviceConfiguration$8$VideoMakerBase(Lcom/samsung/android/camera/core2/CamCapability;Ljava/lang/Integer;Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 5

    .line 1101
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImageFormat:I

    if-nez v0, :cond_8

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstUnCompPicCbImageFormat:I

    if-eqz p0, :cond_16

    .line 1102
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

    .line 1103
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

.method public synthetic lambda$prepareSecondPicCbConfig$14$VideoMakerBase(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 3

    .line 1254
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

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

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method public synthetic lambda$prepareThirdPicCbConfig$16$VideoMakerBase(Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;)V
    .registers 3

    .line 1276
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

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

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method protected on1stPrevRepeatingRequestApplied(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sequenceId"
        }
    .end annotation

    .line 2076
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "on1stPrevRepeatingRequestApplied : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2077
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setRecordSurfacePreAlloc()V

    return-void
.end method

.method protected onCamDeviceClosed()V
    .registers 2

    .line 2176
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceClosed"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onCamDeviceConnectFailed()V
    .registers 2

    .line 2155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceConnectFailed"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onCamDeviceConnected()V
    .registers 3

    .line 2160
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "onCamDeviceConnected"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2161
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 2163
    :try_start_c
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureNeedRecordPreAlloc()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_22

    .line 2165
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_22
    move-exception v0

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 2166
    throw v0
.end method

.method protected onCamDeviceDisconnected()V
    .registers 2

    .line 2171
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "onCamDeviceDisconnected"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onRecordRequestApplied(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sequenceId"
        }
    .end annotation

    return-void
.end method

.method protected onRecordRequestRemoved(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sequenceId"
        }
    .end annotation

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

    .line 1229
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->isFirstPicCbImageSupported()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1230
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    :cond_c
    return-void
.end method

.method protected declared-synchronized preparePreviewBufferCallbackForwarder()V
    .registers 7

    monitor-enter p0

    .line 1783
    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getPaddedNV21BufferSize(Landroid/util/Size;)I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V
    :try_end_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_11} :catch_15
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    .line 1788
    monitor-exit p0

    return-void

    :catchall_13
    move-exception v0

    goto :goto_1e

    :catch_15
    move-exception v0

    .line 1786
    :try_start_16
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v2, "prepareBufferCallbackForwarder fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_13

    :goto_1e
    monitor-exit p0

    throw v0
.end method

.method protected preparePreviewCbConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1200
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 1202
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    goto :goto_13

    .line 1204
    :cond_d
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    .line 1207
    :goto_13
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSubPreviewCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;

    move-result-object p1

    if-eqz p1, :cond_20

    .line 1209
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/PreviewCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    goto :goto_26

    .line 1211
    :cond_20
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSubPreviewCbSize:Landroid/util/Size;

    :goto_26
    return-void
.end method

.method protected prepareRecorderSurfaceConfig(Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "deviceConfiguration"
        }
    .end annotation

    .line 1176
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setFirstRecorderSurface(Landroid/view/Surface;)V

    .line 1178
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureVideoPreviewCb()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1179
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstRecordSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    or-int/lit8 v0, v0, 0x40

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mFirstRecordSurfaceOption:Ljava/lang/Integer;

    .line 1181
    :cond_25
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondRecorderSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setSecondRecorderSurface(Landroid/view/Surface;)V

    .line 1183
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureVideoPreviewCb()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 1184
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondRecordSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    or-int/lit8 p1, p1, 0x40

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondRecordSurfaceOption:Ljava/lang/Integer;

    :cond_4a
    return-void
.end method

.method protected prepareSecondPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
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

    .line 1248
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->isSecondPicCbImageSupported()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 1249
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 p1, 0x2

    .line 1250
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    .line 1252
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    sget-object p2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$AINBoe8p1jDEWScUC9fe1F1dzqQ;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$AINBoe8p1jDEWScUC9fe1F1dzqQ;

    .line 1253
    invoke-virtual {p1, p2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$wyi8FNGZsmu0YbX8vQmw25hi5xg;

    invoke-direct {p2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$wyi8FNGZsmu0YbX8vQmw25hi5xg;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    .line 1254
    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1256
    :cond_27
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondCompPicCbOption:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mSecondUnCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method protected prepareStartRecordRepeating()V
    .registers 1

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

    .line 1142
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1143
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceSize()Landroid/util/Size;

    move-result-object v0

    goto :goto_19

    .line 1144
    :cond_b
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_58

    .line 1146
    :try_start_11
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/camera/core2/util/NativeUtils;->getSurfaceSize(Landroid/view/Surface;)Landroid/util/Size;

    move-result-object v0
    :try_end_19
    .catch Lcom/samsung/android/camera/core2/util/NativeUtils$BufferQueueAbandonedException; {:try_start_11 .. :try_end_19} :catch_4f

    .line 1154
    :goto_19
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setMainPreviewSurface(Landroid/view/Surface;)V

    const/4 v1, 0x1

    .line 1155
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getMainPreviewSurfaceUsageType()I

    move-result v2

    if-ne v1, v2, :cond_36

    .line 1156
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    or-int/lit16 v1, v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    goto :goto_44

    .line 1158
    :cond_36
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit16 v1, v1, -0x401

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewSurfaceOption:Ljava/lang/Integer;

    .line 1160
    :goto_44
    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setMainPreviewSurfaceSize(Landroid/util/Size;)V

    .line 1161
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setPreviewExtraSurface(Landroid/view/Surface;)V

    return-void

    :catch_4f
    move-exception p0

    .line 1148
    new-instance p1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v0, "getSurfaceSize for mainPreviewSurface fail "

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1151
    :cond_58
    new-instance p0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo p1, "videoPreviewSurfaceSize is null."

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

    .line 1271
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->isThirdPicCbImageSupported()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1272
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getThirdPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 p1, 0x2

    .line 1273
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    .line 1274
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$Tw0IGeE0R2AJQSR6xOYOn0HMZnY;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$Tw0IGeE0R2AJQSR6xOYOn0HMZnY;

    .line 1275
    invoke-virtual {p1, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$9Ut1u5Sc3fZZ0KoYyjTtxNpgAt4;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VideoMakerBase$9Ut1u5Sc3fZZ0KoYyjTtxNpgAt4;-><init>(Lcom/samsung/android/camera/core2/maker/VideoMakerBase;)V

    .line 1276
    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1278
    :cond_27
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdCompPicCbOption:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mThirdUnCompPicCbOption:Ljava/lang/Integer;

    return-void
.end method

.method protected releaseMaker()V
    .registers 3

    .line 2186
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2188
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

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

    .line 1590
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "restartPreviewRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1592
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_22

    .line 1595
    :try_start_11
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->restartPreviewRepeating()I

    move-result v0
    :try_end_17
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_11 .. :try_end_17} :catch_19
    .catchall {:try_start_11 .. :try_end_17} :catchall_22

    monitor-exit p0

    return v0

    :catch_19
    move-exception v0

    .line 1597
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

.method protected setExtraSurfaceUpdateRate(Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frameRate"
        }
    .end annotation

    .line 1936
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 1941
    :try_start_6
    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Lcom/samsung/android/camera/core2/PublicMetadata$FrameRate;Z)I

    move-result p0
    :try_end_d
    .catch Lcom/samsung/android/camera/core2/exception/CamAccessException; {:try_start_6 .. :try_end_d} :catch_e

    return p0

    :catch_e
    move-exception p0

    .line 1943
    new-instance p1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v0, "setPrivateSettingInternal fail - "

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1937
    :cond_18
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "mPreviewExtraSurface is null, so can\'t adjust EXTRA_SURFACE_UPDATING_RATE"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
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

    .line 2127
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 2129
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$PreviewCallbackForwarder;

    .line 2131
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    .line 2130
    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/android/camera/core2/callback/PreviewCallback;

    .line 2129
    invoke-static {p2}, Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;->newInstance(Lcom/samsung/android/camera/core2/callback/PreviewCallback;)Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    .line 2133
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {p2, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->compareState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Z

    move-result p2
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_8f

    if-eqz p2, :cond_81

    .line 2135
    :try_start_3f
    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewBufferForwarderRef:Lcom/samsung/android/camera/core2/util/MutableReference;

    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getPaddedNV21BufferSize(Landroid/util/Size;)I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->prepareBufferCallbackForwarder(Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder;Lcom/samsung/android/camera/core2/util/MutableReference;III)V
    :try_end_4f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3f .. :try_end_4f} :catch_5b
    .catchall {:try_start_3f .. :try_end_4f} :catchall_8f

    .line 2142
    :try_start_4f
    sget-object p2, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    if-eqz p1, :cond_54

    goto :goto_55

    :cond_54
    move v2, v5

    :goto_55
    invoke-virtual {p0, p2, v2}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p1
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_8f

    monitor-exit p0

    return p1

    :catch_5b
    move-exception p1

    .line 2138
    :try_start_5c
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 2139
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v0, "prepareBufferCallbackForwarder fail"

    invoke-direct {p2, v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 2144
    :cond_81
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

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

    .line 2145
    monitor-exit p0

    return p1

    :catchall_8f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setPictureCallback(Lcom/samsung/android/camera/core2/callback/PictureCallback;Landroid/os/Handler;)V
    .registers 6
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

    .line 1606
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setPictureCallback "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1607
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$PictureCallbackForwarder;

    .line 1608
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    .line 1607
    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/callback/PictureCallback;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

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

    .line 1621
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "setPrivateCommand - %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "privateCommand"

    .line 1623
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1625
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 1627
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->setPrivateCommandInternal(Lcom/samsung/android/camera/core2/MakerPrivateCommand;)I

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

.method public setRecordStateCallback(Lcom/samsung/android/camera/core2/callback/RecordStateCallback;Landroid/os/Handler;)V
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

    .line 1666
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "setRecordStateCallback(%s)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1667
    const-class v0, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$RecordStateCallbackForwarder;

    .line 1668
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    .line 1667
    invoke-static {v0, p1, p2}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/callback/RecordStateCallback;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRecordStateCallback:Lcom/samsung/android/camera/core2/callback/RecordStateCallback;

    return-void
.end method

.method public setRecordingMotionSpeedModeInfoCallback(Lcom/samsung/android/camera/core2/callback/RecordingMotionSpeedModeInfoCallback;Landroid/os/Handler;)V
    .registers 3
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

    .line 1676
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMakerCallbackManager:Lcom/samsung/android/camera/core2/maker/MakerCallbackManager;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/MakerCallbackManager;->setRecordingMotionSpeedModeInfoCallback(Lcom/samsung/android/camera/core2/callback/RecordingMotionSpeedModeInfoCallback;Landroid/os/Handler;)V

    return-void
.end method

.method protected setRepeatingKey(Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 1391
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_c

    move v1, v2

    goto :goto_d

    :cond_c
    move v1, v3

    :goto_d
    invoke-virtual {p1, v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1393
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getMainPreviewSurface()Landroid/view/Surface;

    move-result-object v1

    if-eqz v1, :cond_1c

    move v1, v2

    goto :goto_1d

    :cond_1c
    move v1, v3

    :goto_1d
    invoke-virtual {p1, v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1394
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_FIRST_RECORD_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getFirstRecorderSurface()Landroid/view/Surface;

    move-result-object v1

    if-eqz v1, :cond_2c

    move v1, v2

    goto :goto_2d

    :cond_2c
    move v1, v3

    :goto_2d
    invoke-virtual {p1, v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1395
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_SECOND_RECORD_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getSecondRecorderSurface()Landroid/view/Surface;

    move-result-object v1

    if-eqz v1, :cond_3c

    move v1, v2

    goto :goto_3d

    :cond_3c
    move v1, v3

    :goto_3d
    invoke-virtual {p1, v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1396
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_57

    .line 1397
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->REPEATING_KEY_PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getPreviewExtraSurface()Landroid/view/Surface;

    move-result-object p0

    if-eqz p0, :cond_53

    goto :goto_54

    :cond_53
    move v2, v3

    :goto_54
    invoke-virtual {p1, v0, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    :cond_57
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

    .line 1648
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1650
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 1652
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_35

    .line 1655
    :try_start_24
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/camera/core2/CamDevice;->setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_29
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_24 .. :try_end_29} :catch_2b
    .catchall {:try_start_24 .. :try_end_29} :catchall_35

    .line 1659
    monitor-exit p0

    return-void

    :catch_2b
    move-exception p1

    .line 1657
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

.method public declared-synchronized startPreviewRepeating()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1688
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "[CAMFWKPI] startPreviewRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1690
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 1692
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->preparePreviewBufferCallbackForwarder()V

    .line 1694
    sget-object v0, Lcom/samsung/android/camera/core2/MakerPublicKey;->REQUEST_CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Landroid/util/Range;

    const/16 v2, 0x1e

    .line 1695
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 1697
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v1, v0}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->calculateRepeatingCount(Ljava/lang/Integer;)V
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_a9

    .line 1699
    :try_start_40
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    .line 1700
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1701
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->SUB_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1702
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1703
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1704
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 1705
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevicePreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 1699
    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/CamDevice;->startPreviewRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)I

    move-result v0
    :try_end_80
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_40 .. :try_end_80} :catch_82
    .catchall {:try_start_40 .. :try_end_80} :catchall_a9

    monitor-exit p0

    return v0

    :catch_82
    move-exception v0

    .line 1708
    :try_start_83
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 1709
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "startPreviewRepeating fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_a9
    .catchall {:try_start_83 .. :try_end_a9} :catchall_a9

    :catchall_a9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized startRecordRepeating()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 1731
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "startRecordRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1733
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 1735
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->waitRecordSurfacePreAlloc()V

    .line 1736
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->preparePreviewBufferCallbackForwarder()V

    .line 1738
    sget-object v0, Lcom/samsung/android/camera/core2/MakerPublicKey;->REQUEST_CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Landroid/util/Range;

    const/16 v2, 0x1e

    .line 1739
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 1741
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v1, v0}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->calculateRepeatingCount(Ljava/lang/Integer;)V
    :try_end_44
    .catchall {:try_start_1 .. :try_end_44} :catchall_c5

    .line 1743
    :try_start_44
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    .line 1744
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->FIRST_RECORD_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1745
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setFirstRecordRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->SECOND_RECORD_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1746
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSecondRecordRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1747
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->SUB_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1748
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1749
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 1750
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->getRepeatingCount(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 1751
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDeviceRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    .line 1743
    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/CamDevice;->startRecordRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)I

    move-result v0
    :try_end_9c
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_44 .. :try_end_9c} :catch_9e
    .catchall {:try_start_44 .. :try_end_9c} :catchall_c5

    monitor-exit p0

    return v0

    :catch_9e
    move-exception v0

    .line 1754
    :try_start_9f
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startRecordRepeating fail: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1755
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "startRecordRepeating fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_c5
    .catchall {:try_start_9f .. :try_end_c5} :catchall_c5

    :catchall_c5
    move-exception v0

    monitor-exit p0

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

    .line 1870
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1872
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_23

    .line 1875
    :try_start_12
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->stopRepeating()V
    :try_end_17
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_12 .. :try_end_17} :catch_19
    .catchall {:try_start_12 .. :try_end_17} :catchall_23

    .line 1879
    monitor-exit p0

    return-void

    :catch_19
    move-exception v0

    .line 1877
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

.method protected declared-synchronized waitRecordSurfacePreAlloc()V
    .registers 6

    monitor-enter p0

    .line 1840
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "waitRecordSurfacePreAlloc - E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1841
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_8f

    const/4 v0, 0x0

    .line 1843
    :try_start_f
    iget-boolean v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    if-eqz v1, :cond_4d

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/CamDevice;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object v2

    invoke-interface {v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result v2

    if-eq v1, v2, :cond_21

    goto :goto_4d

    .line 1848
    :cond_21
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "waitRecordSurfacePreAlloc - prepareSurface wait E"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1849
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceCondition:Ljava/util/concurrent/locks/Condition;

    const-wide/16 v2, 0x5

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v1, v2, v3, v4}, Ljava/util/concurrent/locks/Condition;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_3d

    .line 1850
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "waitRecordSurfacePreAlloc - can\'t wait for preparing of surface is done for 5 sec"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_3d} :catch_68
    .catchall {:try_start_f .. :try_end_3d} :catchall_66

    .line 1855
    :cond_3d
    :try_start_3d
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    .line 1856
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1857
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "waitRecordSurfacePreAlloc - X"

    :goto_49
    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_8f

    goto :goto_7d

    .line 1844
    :cond_4d
    :goto_4d
    :try_start_4d
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "waitRecordSurfacePreAlloc - prepareSurface wait skip"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/lang/InterruptedException; {:try_start_4d .. :try_end_55} :catch_68
    .catchall {:try_start_4d .. :try_end_55} :catchall_66

    .line 1855
    :try_start_55
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    .line 1856
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1857
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "waitRecordSurfacePreAlloc - X"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_64
    .catchall {:try_start_55 .. :try_end_64} :catchall_8f

    .line 1845
    monitor-exit p0

    return-void

    :catchall_66
    move-exception v1

    goto :goto_7f

    .line 1853
    :catch_68
    :try_start_68
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "waitRecordSurfacePreAlloc - getting interrupt during wait for preparing of surface is done"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_66

    .line 1855
    :try_start_70
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    .line 1856
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1857
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "waitRecordSurfacePreAlloc - X"
    :try_end_7c
    .catchall {:try_start_70 .. :try_end_7c} :catchall_8f

    goto :goto_49

    .line 1859
    :goto_7d
    monitor-exit p0

    return-void

    .line 1855
    :goto_7f
    :try_start_7f
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mNeedPrepareSurface:Z

    .line 1856
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->mPrepareSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1857
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase;->VIDEO_BASE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "waitRecordSurfacePreAlloc - X"

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1858
    throw v1
    :try_end_8f
    .catchall {:try_start_7f .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception v0

    monitor-exit p0

    throw v0
.end method
