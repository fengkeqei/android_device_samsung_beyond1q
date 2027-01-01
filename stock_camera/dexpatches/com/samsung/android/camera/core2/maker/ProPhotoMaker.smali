.class Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;
.super Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;
.source "ProPhotoMaker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;
    }
.end annotation


# static fields
.field private static final PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;


# instance fields
.field private mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

.field private mDelayedShutter:Z

.field private mDngManageNode:Lcom/samsung/android/camera/core2/node/DngManageNode;

.field private final mDngNodeCallback:Lcom/samsung/android/camera/core2/node/DngManageNode$NodeCallback;

.field private final mDngPacking:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback<",
            "Lcom/samsung/android/camera/core2/util/ImageBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private final mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

.field private mProBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

.field private volatile mRawCaptureCount:I

.field private mRawPictureSize:Landroid/util/Size;

.field private final mTimestampToRawDataMap:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 96
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-class v1, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 3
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

    .line 184
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 98
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    const/4 p1, 0x0

    .line 100
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    .line 121
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$1;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    .line 140
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$p9FypxiX9H9rzOaJlp2TnYF1xqk;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$p9FypxiX9H9rzOaJlp2TnYF1xqk;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngNodeCallback:Lcom/samsung/android/camera/core2/node/DngManageNode$NodeCallback;

    .line 152
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$pRHbFSbRJIiTScOdDpBFo2QP2Bk;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$pRHbFSbRJIiTScOdDpBFo2QP2Bk;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngPacking:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;

    const/16 p1, 0x23

    .line 187
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCbImageFormat:I

    const/16 p2, 0x100

    .line 188
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstCompPicCbImageFormat:I

    const/16 p2, 0x20

    .line 189
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstRawPicCbImageFormat:I

    .line 190
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mThumbnailCbImageFormat:I

    .line 192
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$qAeNaZzeNSo-ZGasTfvKyVNId2c;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$qAeNaZzeNSo-ZGasTfvKyVNId2c;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDeviceMainPreviewCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;

    .line 204
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$2;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

    .line 307
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$Sm_DVYRH7fQ4f-TANlWk6AGmG0I;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$Sm_DVYRH7fQ4f-TANlWk6AGmG0I;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDeviceThumbnailCallback:Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    return-void
.end method

.method static synthetic access$000()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 94
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)Z
    .registers 1

    .line 94
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDelayedShutter:Z

    return p0
.end method

.method static synthetic access$102(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;Z)Z
    .registers 2

    .line 94
    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDelayedShutter:Z

    return p1
.end method

.method static synthetic access$200(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)I
    .registers 1

    .line 94
    iget p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    return p0
.end method

.method static synthetic access$300(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)Landroid/util/LongSparseArray;
    .registers 1

    .line 94
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    return-object p0
.end method

.method static synthetic access$400(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)Lcom/samsung/android/camera/core2/node/DngManageNode;
    .registers 1

    .line 94
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngManageNode:Lcom/samsung/android/camera/core2/node/DngManageNode;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized cancelTakePicture()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 541
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "cancelTakePicture"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 543
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    const/4 v0, 0x0

    .line 544
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDelayedShutter:Z

    .line 546
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->CAPTURING:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCaptureState()Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    move-result-object v1
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_36

    if-ne v0, v1, :cond_2e

    .line 551
    :try_start_1e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->restartPreviewRepeating()I
    :try_end_23
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_1e .. :try_end_23} :catch_25
    .catchall {:try_start_1e .. :try_end_23} :catchall_36

    .line 555
    monitor-exit p0

    return-void

    :catch_25
    move-exception v0

    .line 553
    :try_start_26
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v2, "cancelTakePicture fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 547
    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "camDevice is not in CAPTURING state"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_36
    .catchall {:try_start_26 .. :try_end_36} :catchall_36

    :catchall_36
    move-exception v0

    monitor-exit p0

    throw v0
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

    .line 412
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "connectCamDevice - %s, %s, %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v4, 0x2

    .line 413
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    .line 412
    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 414
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    .line 415
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureMaxRawSizeOnly()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 416
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getRawPictureSizes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureSize:Landroid/util/Size;

    goto :goto_59

    .line 418
    :cond_37
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v1

    .line 420
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration;->getParameters()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters;->getStreamType()Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters$StreamType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/DeviceConfiguration$Parameters$StreamType;->getValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 419
    invoke-virtual {v0, v2}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableJpegPictureSizes(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object v0

    .line 418
    invoke-static {v1, v0}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getMaximumSizeInRatio(Landroid/util/Size;Ljava/util/Collection;)Landroid/util/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureSize:Landroid/util/Size;

    .line 422
    :goto_59
    invoke-super {p0, p1, p2, p3, p4}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->connectCamDevice(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;Lcom/samsung/android/camera/core2/callback/MakerStateCallback;Landroid/os/Handler;)V
    :try_end_5c
    .catchall {:try_start_1 .. :try_end_5c} :catchall_5e

    .line 423
    monitor-exit p0

    return-void

    :catchall_5e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected createDepthCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method protected createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 366
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstCompPicCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 367
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    .line 369
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureSize:Landroid/util/Size;

    const/4 v3, 0x0

    if-eqz v2, :cond_22

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v4, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstRawPicCbImageFormat:I

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureSize:Landroid/util/Size;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mFirstRawPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v4, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    goto :goto_23

    :cond_22
    move-object v2, v3

    :goto_23
    # aosp-port: drop the RAW stream; CHI's default usecase rejects format 0x20
    # and the 5-stream configuration.
    invoke-direct {v0, v1, v3, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createPreviewCbConfig(Lcom/samsung/android/camera/core2/CamCapability;)Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 355
    new-instance p1, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;

    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCbImageFormat:I

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCbOption:Ljava/lang/Integer;

    invoke-direct {v0, v1, v2, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    const/4 p0, 0x0

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object p1
.end method

.method protected createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method protected createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/samsung/android/camera/core2/MakerPrivateKey<",
            "*>;",
            "Lcom/samsung/android/camera/core2/maker/MakerBase$ApplyRepeatingKeyExecutor<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 594
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_22

    .line 595
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    .line 596
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$AvErPNnCw2e2NFmH9e_s76FUx7E;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$AvErPNnCw2e2NFmH9e_s76FUx7E;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$NZH3AqUMLIY_671JZfYYrLXl4kE;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$NZH3AqUMLIY_671JZfYYrLXl4kE;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    :cond_22
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method protected getMakerPrivateKeyGetterExecutionMap()Ljava/util/HashMap;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/samsung/android/camera/core2/MakerPrivateKey<",
            "*>;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 563
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_4e

    .line 564
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerPrivateKeyGetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    .line 565
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$WqdjKC9SloESbEL-ySZ1YOAWFvE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$WqdjKC9SloESbEL-ySZ1YOAWFvE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    :cond_4e
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method protected getMakerPrivateKeySetterExecutionMap()Ljava/util/HashMap;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/samsung/android/camera/core2/MakerPrivateKey<",
            "*>;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 579
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_2e

    .line 580
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerPrivateKeySetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    .line 581
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$YofI6gTnHq7oSK2vk1HCeLXLMc0;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$YofI6gTnHq7oSK2vk1HCeLXLMc0;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$51YPDBL6nSgdrCipuo6RsfiGS5Q;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$51YPDBL6nSgdrCipuo6RsfiGS5Q;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 583
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$Xoup9XCLtPoL-IMjrsnp4uLQjrY;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProPhotoMaker$Xoup9XCLtPoL-IMjrsnp4uLQjrY;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    :cond_2e
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public getMakerShootingMode()I
    .registers 1

    const/4 p0, 0x5

    return p0
.end method

.method protected getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 694
    sget-object p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 6

    .line 612
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "initializeMaker E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 614
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 616
    :try_start_c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 617
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_6e

    .line 619
    :try_start_17
    new-instance v2, Lcom/samsung/android/camera/core2/node/DngManageNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngNodeCallback:Lcom/samsung/android/camera/core2/node/DngManageNode$NodeCallback;

    invoke-direct {v2, v3}, Lcom/samsung/android/camera/core2/node/DngManageNode;-><init>(Lcom/samsung/android/camera/core2/node/DngManageNode$NodeCallback;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngManageNode:Lcom/samsung/android/camera/core2/node/DngManageNode;

    const/4 v3, 0x1

    .line 620
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/node/DngManageNode;->initialize(Z)V

    .line 622
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngManageNode:Lcom/samsung/android/camera/core2/node/DngManageNode;

    iget-object v2, v2, Lcom/samsung/android/camera/core2/node/DngManageNode;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngPacking:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/node/Node;->setOutputPortDataCallback(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;)V
    :try_end_2d
    .catchall {:try_start_17 .. :try_end_2d} :catchall_67

    .line 624
    :try_start_2d
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 628
    new-instance v2, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    invoke-direct {v2, v3, v1, v4}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    .line 630
    new-instance v1, Lcom/samsung/android/camera/core2/node/NodeChain;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$3;

    const/4 v3, 0x2

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-direct {v2, p0, v3, v4}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$3;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;ILcom/samsung/android/camera/core2/node/Node$PortType;)V

    invoke-direct {v1, v2}, Lcom/samsung/android/camera/core2/node/NodeChain;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain$Key;)V

    .line 631
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    const-class v3, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 633
    new-instance v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v2, v1, v3}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain;Landroid/util/Size;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mProBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;
    :try_end_5c
    .catchall {:try_start_2d .. :try_end_5c} :catchall_6e

    .line 636
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    const-string p0, "initializeMaker X"

    .line 639
    invoke-static {v0, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_67
    move-exception v0

    .line 624
    :try_start_68
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 625
    throw v0
    :try_end_6e
    .catchall {:try_start_68 .. :try_end_6e} :catchall_6e

    :catchall_6e
    move-exception v0

    .line 636
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 637
    throw v0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$7$ProPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 596
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$8$ProPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 597
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setMode(I)Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$4$ProPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 581
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setDeviceOrientation(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$5$ProPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 582
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x2

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setMode(I)Z

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$6$ProPhotoMaker(Ljava/lang/Object;)V
    .registers 4

    .line 583
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setInterval(J)V

    return-void
.end method

.method public synthetic lambda$new$0$ProPhotoMaker()V
    .registers 4

    .line 141
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, p0}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PictureCallbackHelper;->onError(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;ILcom/samsung/android/camera/core2/CamDevice;)V

    return-void
.end method

.method public synthetic lambda$new$1$ProPhotoMaker(Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;)V
    .registers 8

    .line 153
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "onDataReceived : mDngPacking %s"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 154
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureCallback:Lcom/samsung/android/camera/core2/callback/RawPictureCallback;

    if-nez v1, :cond_17

    const-string p0, "onDataReceived - RawPictureCallback is null"

    .line 155
    invoke-static {v0, p0}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    .line 159
    :cond_17
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureCallback:Lcom/samsung/android/camera/core2/callback/RawPictureCallback;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {v0, v1, p1, p2, v3}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$RawPictureCallbackHelper;->onPictureTaken(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/RawPictureCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;Lcom/samsung/android/camera/core2/CamDevice;)V

    .line 160
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    monitor-enter p2

    .line 161
    :try_start_21
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->getImageInfo()Lcom/samsung/android/camera/core2/util/ImageInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getTimestamp()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/util/LongSparseArray;->delete(J)V

    .line 162
    iget p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    .line 163
    iget p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    if-nez p1, :cond_3c

    .line 164
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    invoke-virtual {p0}, Landroid/util/LongSparseArray;->clear()V

    .line 166
    :cond_3c
    monitor-exit p2

    return-void

    :catchall_3e
    move-exception p0

    monitor-exit p2
    :try_end_40
    .catchall {:try_start_21 .. :try_end_40} :catchall_3e

    throw p0
.end method

.method public synthetic lambda$new$2$ProPhotoMaker(Landroid/media/Image;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 5

    .line 194
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/util/FlagLock;->lockIfFlagEnabled()Z

    move-result p2

    if-eqz p2, :cond_28

    .line 196
    :try_start_8
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mProBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    new-instance v0, Lcom/samsung/android/camera/core2/ExtraBundle;

    invoke-direct {v0}, Lcom/samsung/android/camera/core2/ExtraBundle;-><init>()V

    invoke-virtual {p2, p1, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->execute(Landroid/media/Image;Lcom/samsung/android/camera/core2/ExtraBundle;)Ljava/lang/Void;

    .line 197
    sget-object p2, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p2, v0, p1, v1}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PreviewCallbackHelper;->onPreviewFrame(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;Landroid/media/Image;Lcom/samsung/android/camera/core2/CamDevice;)V
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_21

    .line 199
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    goto :goto_28

    :catchall_21
    move-exception p1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 200
    throw p1

    :cond_28
    :goto_28
    return-void
.end method

.method public synthetic lambda$new$3$ProPhotoMaker(Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 10

    .line 308
    sget-object p2, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ThumbnailCallback onThumbnailTaken - thumbnailData "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 309
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    if-lez v0, :cond_94

    .line 310
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 311
    :try_start_1f
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->getImageInfo()Lcom/samsung/android/camera/core2/util/ImageInfo;

    move-result-object v1

    .line 312
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getCaptureResult()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v2

    .line 313
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 315
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getStrideInfo()Lcom/samsung/android/camera/core2/util/StrideInfo;

    move-result-object v5

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/util/StrideInfo;->isPackedFormat()Z

    move-result v5

    if-nez v5, :cond_54

    .line 316
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getSize()Landroid/util/Size;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getNV21BufferSize(Landroid/util/Size;)I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->allocate(ILcom/samsung/android/camera/core2/util/ImageInfo;)Lcom/samsung/android/camera/core2/util/ImageBuffer;

    move-result-object v5

    .line 317
    invoke-static {p1, v5}, Lcom/samsung/android/camera/core2/util/ImageUtils;->convertNV21ToPackedNV21(Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/util/ImageBuffer;)Z

    move-object p1, v5

    .line 321
    :cond_54
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    invoke-virtual {v5, v3, v4}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;

    if-nez v5, :cond_70

    .line 323
    new-instance p2, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;

    invoke-direct {p2, p0, v2}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;-><init>(Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 324
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {p2, p1, v1}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;->setThumbnailData(Lcom/samsung/android/camera/core2/util/DirectBuffer;Landroid/util/Size;)V

    .line 325
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    invoke-virtual {p0, v3, v4, p2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_8f

    .line 327
    :cond_70
    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;->getCaptureResult()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_82

    .line 328
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p0

    invoke-virtual {v5, p1, p0}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker$RawData;->setThumbnailData(Lcom/samsung/android/camera/core2/util/DirectBuffer;Landroid/util/Size;)V

    goto :goto_8f

    :cond_82
    const-string p1, "ThumbnailCallback onThumbnailTaken - can not find same capture result data from data map."

    .line 330
    invoke-static {p2, p1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 331
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p2, p1, v1, p0}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PictureCallbackHelper;->onError(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;ILcom/samsung/android/camera/core2/CamDevice;)V

    .line 334
    :goto_8f
    monitor-exit v0

    goto :goto_94

    :catchall_91
    move-exception p0

    monitor-exit v0
    :try_end_93
    .catchall {:try_start_1f .. :try_end_93} :catchall_91

    throw p0

    :cond_94
    :goto_94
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

    .line 345
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawPictureSize:Landroid/util/Size;

    .line 346
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableThumbnailSizes()Ljava/util/List;

    move-result-object p1

    .line 345
    invoke-static {v0, p1}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getMinimumSizeInRatio(Landroid/util/Size;Ljava/util/Collection;)Landroid/util/Size;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mThumbnailCbImageSize:Landroid/util/Size;

    return-void
.end method

.method protected releaseMaker()V
    .registers 3

    .line 653
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 655
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 657
    :try_start_c
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_44

    .line 659
    :try_start_11
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngManageNode:Lcom/samsung/android/camera/core2/node/DngManageNode;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 660
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/DngManageNode;->release()V

    .line 661
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDngManageNode:Lcom/samsung/android/camera/core2/node/DngManageNode;
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_3d

    .line 664
    :cond_1b
    :try_start_1b
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 668
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mProBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    if-eqz v0, :cond_29

    .line 669
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->release()V

    .line 670
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mProBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    .line 673
    :cond_29
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;
    :try_end_2b
    .catchall {:try_start_1b .. :try_end_2b} :catchall_44

    .line 675
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 678
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 679
    :try_start_33
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mTimestampToRawDataMap:Landroid/util/LongSparseArray;

    invoke-virtual {p0}, Landroid/util/LongSparseArray;->clear()V

    .line 680
    monitor-exit v0

    return-void

    :catchall_3a
    move-exception p0

    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_33 .. :try_end_3c} :catchall_3a

    throw p0

    :catchall_3d
    move-exception v0

    .line 664
    :try_start_3e
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 665
    throw v0
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_44

    :catchall_44
    move-exception v0

    .line 675
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 676
    throw v0
.end method

.method public declared-synchronized takePicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dynamicShotInfo"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 442
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takePicture - dynamicShotInfo %s runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const/4 v4, 0x2

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v6, v2, v4

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 444
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCapturePhysicalId:I

    .line 445
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 446
    iput-boolean v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDelayedShutter:Z

    .line 448
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    .line 449
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSensorInfoExposureTimeRange()Landroid/util/Range;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 450
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/util/BlockingReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v1, :cond_82

    if-eqz v2, :cond_82

    .line 452
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v1, v6, v1

    if-ltz v1, :cond_82

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureShutterNotificationAvailable()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_82

    .line 453
    iput-boolean v5, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDelayedShutter:Z

    .line 456
    :cond_82
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object v1

    .line 458
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_d7

    .line 459
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_HINT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsCondition()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 460
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_EXTRA_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 461
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotDeviceInfoAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_c1

    .line 462
    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_DEVICE_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsDeviceInfo()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 464
    :cond_c1
    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCapturePhysicalId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 465
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result p1

    invoke-static {p1}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsExtraInfoNeedPreviewTarget(I)Z

    move-result p1

    invoke-virtual {v1, p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    .line 468
    :cond_d7
    sget-object p1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {v1, p1, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Z)V

    .line 469
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mThumbnailCbImageSize:Landroid/util/Size;

    if-eqz p1, :cond_e1

    move v3, v5

    :cond_e1
    invoke-virtual {v1, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V
    :try_end_e4
    .catchall {:try_start_1 .. :try_end_e4} :catchall_f9

    .line 472
    :try_start_e4
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDevice;->takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)V
    :try_end_ed
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_e4 .. :try_end_ed} :catch_ef
    .catchall {:try_start_e4 .. :try_end_ed} :catchall_f9

    .line 476
    monitor-exit p0

    return-void

    :catch_ef
    move-exception p1

    .line 474
    :try_start_f0
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v1, "takePicture fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_f9
    .catchall {:try_start_f0 .. :try_end_f9} :catchall_f9

    :catchall_f9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized takeRawPicture()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 497
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->PRO_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takeRawPicture"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 498
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCapturePhysicalId:I

    .line 499
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_2e
    .catchall {:try_start_1 .. :try_end_2e} :catchall_b6

    const/4 v0, 0x1

    .line 502
    :try_start_2f
    iget v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    .line 504
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    .line 505
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSensorInfoExposureTimeRange()Landroid/util/Range;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Range;

    invoke-virtual {v2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 506
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/util/BlockingReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v2, :cond_76

    if-eqz v3, :cond_76

    .line 508
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v2, v3, v5

    if-ltz v2, :cond_76

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureShutterNotificationAvailable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_76

    .line 509
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mDelayedShutter:Z

    .line 511
    :cond_76
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object v2

    .line 513
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 514
    sget-object v1, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCapturePhysicalId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 516
    :cond_8f
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {v2, v1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Z)V

    .line 517
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_RAW:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-virtual {v2, v1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Z)V

    .line 518
    invoke-virtual {v2, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V

    .line 519
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDevice;->takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)V
    :try_end_a5
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_2f .. :try_end_a5} :catch_a7
    .catchall {:try_start_2f .. :try_end_a5} :catchall_b6

    .line 524
    monitor-exit p0

    return-void

    :catch_a7
    move-exception v1

    .line 521
    :try_start_a8
    iget v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/samsung/android/camera/core2/maker/ProPhotoMaker;->mRawCaptureCount:I

    .line 522
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "takeRawPicture fail"

    invoke-direct {v0, v2, v1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_b6
    .catchall {:try_start_a8 .. :try_end_b6} :catchall_b6

    :catchall_b6
    move-exception v0

    monitor-exit p0

    throw v0
.end method
