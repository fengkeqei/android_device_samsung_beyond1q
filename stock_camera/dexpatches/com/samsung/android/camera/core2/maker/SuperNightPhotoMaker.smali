.class Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;
.super Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;
.source "SuperNightPhotoMaker.java"


# static fields
.field private static final SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;


# instance fields
.field private mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

.field private final mEncodeResultCallback:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback<",
            "Lcom/samsung/android/camera/core2/util/ImageBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

.field private final mHeifNodeCallback:Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;

.field private mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

.field private final mJpegNodeCallback:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase$NodeCallback;

.field private final mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

.field private final mSceneDetectionCallback:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$NodeCallback;

.field private mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

.field private mSuperNightBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 103
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-class v1, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 231
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 124
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$1;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    .line 143
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$2;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNodeCallback:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase$NodeCallback;

    .line 170
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$3;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$3;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionCallback:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$NodeCallback;

    .line 186
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$4;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$4;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNodeCallback:Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;

    .line 213
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$bDuEwkHc8l4fCQy84bjQfWGW25E;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$bDuEwkHc8l4fCQy84bjQfWGW25E;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mEncodeResultCallback:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;

    const/16 p1, 0x23

    .line 234
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMainPreviewCbImageFormat:I

    const/16 p2, 0x100

    .line 235
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstCompPicCbImageFormat:I

    .line 236
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstUnCompPicCbImageFormat:I

    .line 237
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbImageFormat:I

    .line 238
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondUnCompPicCbImageFormat:I

    .line 239
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbImageFormat:I

    .line 240
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdUnCompPicCbImageFormat:I

    .line 242
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThumbnailCbImageFormat:I

    .line 244
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$jP8TtxBlfOHtckWiqPsie7qzHho;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$jP8TtxBlfOHtckWiqPsie7qzHho;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDeviceMainPreviewCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;

    .line 256
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$5;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$5;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

    return-void
.end method

.method static synthetic access$000()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 101
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)Lcom/samsung/android/camera/core2/node/SecHeifNode;
    .registers 1

    .line 101
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    return-object p0
.end method

.method static synthetic access$200(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;
    .registers 1

    .line 101
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    return-object p0
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$10(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$11(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$12(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$13(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$14(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$15(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$16(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$17(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$18(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$19(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$20(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$21(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$22(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$23(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$24(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$25(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$26(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$27(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$28(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$7(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$8(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method static synthetic lambda$getMakerPrivateKeySetterExecutionMap$9(Ljava/lang/Object;)V
    .registers 1

    return-void
.end method

.method private setDeviceOrientation(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 557
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;->setDeviceOrientation(I)V

    .line 558
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setDeviceOrientation(I)V

    return-void
.end method


# virtual methods
.method protected createDepthCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method protected createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 339
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstCompPicCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 340
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstUnCompPicCbImageFormat:I

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 341
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v4, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstRawPicCbImageFormat:I

    .line 342
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_2f

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_30

    :cond_2f
    const/4 v5, 0x0

    :goto_30
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mFirstRawPicCbOption:Ljava/lang/Integer;

    invoke-direct {v3, v4, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    # aosp-port: drop the uncompressed YUV picture-callback stream; CHI rejects 5 streams.
    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 8

    .line 350
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbImageFormat:I

    .line 351
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondUnCompPicCbImageFormat:I

    .line 352
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, v6}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondRawPicCbImageFormat:I

    .line 353
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v6, :cond_3b

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v4

    :cond_3b
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSecondRawPicCbOption:Ljava/lang/Integer;

    invoke-direct {v3, v5, v4, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 8

    .line 361
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbImageFormat:I

    .line 362
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdUnCompPicCbImageFormat:I

    .line 363
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, v6}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdRawPicCbImageFormat:I

    .line 364
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v6, :cond_3b

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v4

    :cond_3b
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThirdRawPicCbOption:Ljava/lang/Integer;

    invoke-direct {v3, v5, v4, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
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

    .line 546
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_2e

    .line 547
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    .line 548
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$ET3vpiZRcPa6vFMAWqAVl6-Cjm8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$ET3vpiZRcPa6vFMAWqAVl6-Cjm8;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$HKgWZJybo6o1OBuMHoBsZ2Ines8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$HKgWZJybo6o1OBuMHoBsZ2Ines8;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SCENE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$lnncKH4-Jmzfi8dX8Bg-3Dc3Hgs;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$lnncKH4-Jmzfi8dX8Bg-3Dc3Hgs;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    :cond_2e
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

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

    .line 489
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_70

    .line 490
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getMakerPrivateKeyGetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    .line 491
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$WqdjKC9SloESbEL-ySZ1YOAWFvE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$WqdjKC9SloESbEL-ySZ1YOAWFvE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 493
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SCENE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Wp7qVLngNlpjxfPSks1G5cDU8Uk;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Wp7qVLngNlpjxfPSks1G5cDU8Uk;-><init>(Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SUPPORTED_SCENE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$52vzsCg5-pA1uFF8QVcuiJDdl0Y;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$52vzsCg5-pA1uFF8QVcuiJDdl0Y;-><init>(Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    :cond_70
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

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

    .line 507
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_100

    .line 508
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getMakerPrivateKeySetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    .line 509
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$X2FwfBPhJOtWybUVf7le26cv_6E;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$X2FwfBPhJOtWybUVf7le26cv_6E;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$srsYrKU4MXloTULCFze5crjuvvs;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$srsYrKU4MXloTULCFze5crjuvvs;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$WIkVWVLvk4Uz0VfKKuTpoT_XzXI;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$WIkVWVLvk4Uz0VfKKuTpoT_XzXI;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SCENE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$xlRmIqDDV9l-cSN-5Iwwct8sxEA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$xlRmIqDDV9l-cSN-5Iwwct8sxEA;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_BRIGHTEN_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$stED1VRP7rEwZE7qPUPsAVA2HcE;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$stED1VRP7rEwZE7qPUPsAVA2HcE;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_EFFECT_IGNORE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$u3Jr2pvRIyn7r7oIqLRw7VJE37o;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$u3Jr2pvRIyn7r7oIqLRw7VJE37o;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_EYE_ENLARGE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$HgyPSB4KBadnfePohHNAmSMyXI4;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$HgyPSB4KBadnfePohHNAmSMyXI4;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_FACE_COLOR_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$ImgDvui4t_Ur8D6RHmWuBAk6zUk;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$ImgDvui4t_Ur8D6RHmWuBAk6zUk;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_FACE_RETOUCH_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$z9L09EHpRhU1f1bwSQ1P-5XVb6o;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$z9L09EHpRhU1f1bwSQ1P-5XVb6o;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RELIGHT_DIRECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$rkmnLD2clMsvKOnAUQx5UrEN0tM;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$rkmnLD2clMsvKOnAUQx5UrEN0tM;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RELIGHT_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$70XSoY72Mky2_nOpqGMRCGYB8lM;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$70XSoY72Mky2_nOpqGMRCGYB8lM;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_AUTO_SUPPORT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$tkWGW8L0bd7okEEinfwKyD7QbCI;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$tkWGW8L0bd7okEEinfwKyD7QbCI;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_CHEEK_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$k2WSVcf9WgQBb6jMHNKL3ygZUC0;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$k2WSVcf9WgQBb6jMHNKL3ygZUC0;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_CHIN_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$_bpK0l3ppaJTM1sAOG-WbiUzUyc;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$_bpK0l3ppaJTM1sAOG-WbiUzUyc;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 524
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_EYE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$Hsx_L159jezZjtkasXMbrrXY6n4;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$Hsx_L159jezZjtkasXMbrrXY6n4;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_LIP_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$Lwyrjn4Q1m7W9m-iyIS4UVZQjas;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$Lwyrjn4Q1m7W9m-iyIS4UVZQjas;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_NOSE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$qi33qYuVxMAoSY2IjtCYv8ALPno;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$qi33qYuVxMAoSY2IjtCYv8ALPno;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SLIM_FACE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$yebRJiV1ElZKKdGgE4rXyya3fDQ;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$yebRJiV1ElZKKdGgE4rXyya3fDQ;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SMOOTHNESS_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$GwEcuR9c5mHsxWdNu7zbzihM1wY;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$GwEcuR9c5mHsxWdNu7zbzihM1wY;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 529
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SELFIE_TONE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$vkSKVs-e00f6OS7DlYc8X0W3Rmw;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$vkSKVs-e00f6OS7DlYc8X0W3Rmw;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_BEAUTY_BYPASS:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$dEQDV6e6VEUnKOFKvc8lxI2OaQ4;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$dEQDV6e6VEUnKOFKvc8lxI2OaQ4;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_BEAUTY_STR:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$lH1d5rOppqiaj4K1nuXFE8SwuOk;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$lH1d5rOppqiaj4K1nuXFE8SwuOk;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_RELIGHT_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$SWmM6yLDZecLg9x5EXeE7vE9qVA;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$SWmM6yLDZecLg9x5EXeE7vE9qVA;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SMART_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$ordBSlNDi58AuBy5701mWuWSGkg;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$ordBSlNDi58AuBy5701mWuWSGkg;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SW_FACE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$1_DszlPkDHFop2aGfw3RNLJVXeg;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$1_DszlPkDHFop2aGfw3RNLJVXeg;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_BEAUTY_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$YMDeMA4sgezFIzl2u6JySzk4_Ek;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$YMDeMA4sgezFIzl2u6JySzk4_Ek;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 537
    :cond_100
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public getMakerShootingMode()I
    .registers 1

    const/16 p0, 0x1f

    return p0
.end method

.method protected getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 659
    sget-object p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 10

    .line 571
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->initializeMaker()V

    .line 572
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "initializeMaker E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 574
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 576
    :try_start_f
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 577
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_ae

    .line 579
    :try_start_1a
    const-class v2, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNodeCallback:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase$NodeCallback;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v2, v4}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    .line 580
    new-instance v2, Lcom/samsung/android/camera/core2/node/SecHeifNode;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNodeCallback:Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;

    invoke-direct {v2, v1, v4}, Lcom/samsung/android/camera/core2/node/SecHeifNode;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    .line 582
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    iget-object v2, v2, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    iget-object v4, v4, Lcom/samsung/android/camera/core2/node/SecHeifNode;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v2, v4}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 583
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    iget-object v2, v2, Lcom/samsung/android/camera/core2/node/SecHeifNode;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mEncodeResultCallback:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;

    invoke-static {v2, v4}, Lcom/samsung/android/camera/core2/node/Node;->setOutputPortDataCallback(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;)V
    :try_end_49
    .catchall {:try_start_1a .. :try_end_49} :catchall_a7

    .line 585
    :try_start_49
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 588
    const-class v2, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$SceneDetectionInitParam;

    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mContext:Landroid/content/Context;

    invoke-direct {v5, v7, v1, v8}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$SceneDetectionInitParam;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;Landroid/content/Context;)V

    aput-object v5, v4, v6

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionCallback:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$NodeCallback;

    aput-object v5, v4, v3

    invoke-static {v2, v4}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    .line 590
    new-instance v2, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    invoke-direct {v2, v4, v1, v5}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    .line 592
    new-instance v1, Lcom/samsung/android/camera/core2/node/NodeChain;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$6;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-direct {v2, p0, v3, v4}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker$6;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;ILcom/samsung/android/camera/core2/node/Node$PortType;)V

    invoke-direct {v1, v2}, Lcom/samsung/android/camera/core2/node/NodeChain;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain$Key;)V

    .line 593
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    const-class v3, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 594
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    const-class v3, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 596
    new-instance v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v2, v1, v3}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain;Landroid/util/Size;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSuperNightBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;
    :try_end_9c
    .catchall {:try_start_49 .. :try_end_9c} :catchall_ae

    .line 598
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    const-string p0, "initializeMaker X"

    .line 601
    invoke-static {v0, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_a7
    move-exception v0

    .line 585
    :try_start_a8
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 586
    throw v0
    :try_end_ae
    .catchall {:try_start_a8 .. :try_end_ae} :catchall_ae

    :catchall_ae
    move-exception v0

    .line 598
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 599
    throw v0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$29$SuperNightPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 548
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$30$SuperNightPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 549
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setMode(I)Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$31$SuperNightPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 550
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_SCENE_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Integer;

    .line 551
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lez p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 550
    :goto_d
    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$3$SuperNightPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 509
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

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

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$4$SuperNightPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 510
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->setDeviceOrientation(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$5$SuperNightPhotoMaker(Ljava/lang/Object;)V
    .registers 4

    .line 511
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setInterval(J)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$6$SuperNightPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 512
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;->setSceneDetectMode(I)V

    return-void
.end method

.method public synthetic lambda$new$0$SuperNightPhotoMaker(Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;)V
    .registers 6

    .line 214
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataReceived : mEncodeJpeg "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 215
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->sendPictureData(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;)V

    return-void
.end method

.method public synthetic lambda$new$1$SuperNightPhotoMaker(Landroid/media/Image;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 5

    .line 246
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/util/FlagLock;->lockIfFlagEnabled()Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 248
    :try_start_8
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSuperNightBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v0}, Lcom/samsung/android/camera/core2/ExtraBundle;->obtain([Ljava/lang/Object;)Lcom/samsung/android/camera/core2/ExtraBundle;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->execute(Landroid/media/Image;Lcom/samsung/android/camera/core2/ExtraBundle;)Ljava/lang/Void;

    .line 249
    sget-object p2, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p2, v0, p1, v1}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PreviewCallbackHelper;->onPreviewFrame(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;Landroid/media/Image;Lcom/samsung/android/camera/core2/CamDevice;)V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_23

    .line 251
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    goto :goto_2a

    :catchall_23
    move-exception p1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 252
    throw p1

    :cond_2a
    :goto_2a
    return-void
.end method

.method public synthetic lambda$onPreviewResult$2$SuperNightPhotoMaker(Landroid/hardware/camera2/CaptureResult;Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;)V
    .registers 3

    .line 480
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mIsIPPCapturing:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p2, p1, p0}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;->onRepeatingCaptureResult(Landroid/hardware/camera2/CaptureResult;Z)V

    return-void
.end method

.method protected onPreviewResult(Landroid/hardware/camera2/CaptureResult;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "result",
            "camCapability"
        }
    .end annotation

    .line 479
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$aJ9WnmauVYqc8YFqViMznUmHn5E;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$aJ9WnmauVYqc8YFqViMznUmHn5E;

    invoke-virtual {p2, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$A1s7AB_Cg9H0kvkW1mVqqoib6nc;

    invoke-direct {v0, p0, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SuperNightPhotoMaker$A1s7AB_Cg9H0kvkW1mVqqoib6nc;-><init>(Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;Landroid/hardware/camera2/CaptureResult;)V

    .line 480
    invoke-virtual {p2, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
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

    .line 327
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSuperNightPPPAvailable()Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_15

    .line 328
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableSuperNightRawStreamConfigs()Ljava/util/List;

    move-result-object p2

    .line 330
    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/StreamConfigUtils;->getDistinctRawStreamConfigs(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->setRawPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Ljava/util/List;)V

    :cond_15
    return-void
.end method

.method protected releaseMaker()V
    .registers 3

    .line 615
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->releaseMaker()V

    .line 616
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 618
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 620
    :try_start_f
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_46

    .line 622
    :try_start_14
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 623
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;->release()V

    .line 624
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    .line 627
    :cond_1e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    if-eqz v0, :cond_27

    .line 628
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecHeifNode;->release()V

    .line 629
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_3f

    .line 632
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 636
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSuperNightBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    if-eqz v0, :cond_35

    .line 637
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->release()V

    .line 638
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSuperNightBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    .line 641
    :cond_35
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    .line 642
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;
    :try_end_39
    .catchall {:try_start_27 .. :try_end_39} :catchall_46

    .line 644
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    return-void

    :catchall_3f
    move-exception v0

    .line 632
    :try_start_40
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 633
    throw v0
    :try_end_46
    .catchall {:try_start_40 .. :try_end_46} :catchall_46

    :catchall_46
    move-exception v0

    .line 644
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 645
    throw v0
.end method

.method public declared-synchronized stopBurstPictureRepeating()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 391
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopBurstPictureRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 393
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 395
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->stopBurstPictureRepeatingInternal()I

    move-result v0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_18

    monitor-exit p0

    return v0

    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopTakePicture()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 463
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "stopTakePicture: captureState = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/CamDevice;->getCaptureState()Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 465
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_3a

    .line 468
    :try_start_29
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->restartPreviewRepeating()I
    :try_end_2e
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_29 .. :try_end_2e} :catch_30
    .catchall {:try_start_29 .. :try_end_2e} :catchall_3a

    .line 472
    monitor-exit p0

    return-void

    :catch_30
    move-exception v0

    .line 470
    :try_start_31
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "stopTakePicture fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_3a
    .catchall {:try_start_31 .. :try_end_3a} :catchall_3a

    :catchall_3a
    move-exception v0

    monitor-exit p0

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

    .line 415
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->SUPER_NIGHT_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takePicture - dynamicShotInfo %s runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const/4 v4, 0x2

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v6, v2, v4

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "dynamicShotInfo"

    .line 417
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 418
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCapturePhysicalId:I

    .line 419
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 421
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object v0

    .line 422
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    .line 424
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_9e

    .line 425
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_HINT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsCondition()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 426
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_EXTRA_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 427
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotDeviceInfoAvailable()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_88

    .line 428
    sget-object v1, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_DEVICE_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsDeviceInfo()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 430
    :cond_88
    sget-object v1, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCapturePhysicalId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 431
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result v1

    invoke-static {v1}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsExtraInfoNeedPreviewTarget(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    .line 434
    :cond_9e
    iget v1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mPictureEncodeFormat:I

    const v2, 0x48454946

    if-ne v1, v2, :cond_b1

    .line 435
    sget-object v1, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p0, v1, p1}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object p1

    sget-object v1, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v0, p1, v1, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    goto :goto_c4

    .line 437
    :cond_b1
    sget-object v1, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p0, v1, p1}, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object p1

    sget-object v1, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v0, p1, v1, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 438
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mThumbnailCbImageSize:Landroid/util/Size;

    if-eqz p1, :cond_c1

    move v3, v5

    :cond_c1
    invoke-virtual {v0, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V
    :try_end_c4
    .catchall {:try_start_1 .. :try_end_c4} :catchall_d9

    .line 442
    :goto_c4
    :try_start_c4
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/SuperNightPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDevice;->takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)V
    :try_end_cd
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_c4 .. :try_end_cd} :catch_cf
    .catchall {:try_start_c4 .. :try_end_cd} :catchall_d9

    .line 446
    monitor-exit p0

    return-void

    :catch_cf
    move-exception p1

    .line 444
    :try_start_d0
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v1, "takePicture fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_d9
    .catchall {:try_start_d0 .. :try_end_d9} :catchall_d9

    :catchall_d9
    move-exception p1

    monitor-exit p0

    throw p1
.end method
