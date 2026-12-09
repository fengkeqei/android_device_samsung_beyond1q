.class Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;
.super Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;
.source "BeautyPhotoMaker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$BURST_MODE;
    }
.end annotation


# static fields
.field private static final BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;


# instance fields
.field private mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

.field private final mAgifNodeCallback:Lcom/samsung/android/camera/core2/node/AgifNode$NodeCallback;

.field private mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

.field private mBeautyBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

.field private mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

.field private final mBeautyNodeCallback:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase$NodeCallback;

.field private mBeautyPreviewBrighten:I

.field private final mBurstSequenceIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$BURST_MODE;",
            ">;"
        }
    .end annotation
.end field

.field private mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

.field private final mEffectProcessorNodeCallback:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;

.field private final mEncodeResultCallback:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback<",
            "Lcom/samsung/android/camera/core2/util/ImageBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

.field private final mFaceAlignmentNodeCallback:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase$NodeCallback;

.field private mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

.field private final mFaceLandmarkNodeCallback:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase$NodeCallback;

.field private mFaceRestoNode:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

.field private final mFaceRestoNodeCallback:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase$NodeCallback;

.field private mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

.field private final mHeifNodeCallback:Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;

.field private mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

.field private final mJpegNodeCallback:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase$NodeCallback;

.field private mLabsCaptureMode:I

.field private final mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

.field private mPreviewNodeChain:Lcom/samsung/android/camera/core2/node/NodeChain;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/node/NodeChain<",
            "Landroid/media/Image;",
            "Landroid/media/Image;",
            ">;"
        }
    .end annotation
.end field

.field private final mQRCodeCallback:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode$NodeCallback;

.field private mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

.field private final mSceneDetectionCallback:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$NodeCallback;

.field private mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

.field private mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

.field private final mSmartScanCallback:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase$NodeCallback;

.field private mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

.field private final mWaterMarkCallback:Lcom/samsung/android/camera/core2/node/WaterMarkNode$NodeCallback;

.field private mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 157
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-class v1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 499
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 181
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mLabsCaptureMode:I

    .line 183
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBurstSequenceIdMap:Ljava/util/Map;

    .line 185
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyPreviewBrighten:I

    .line 196
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$1;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNodeCallback:Lcom/samsung/android/camera/core2/node/AgifNode$NodeCallback;

    .line 222
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$2;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNodeCallback:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase$NodeCallback;

    .line 253
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$3;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$3;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    .line 272
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$4;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNodeCallback:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase$NodeCallback;

    .line 291
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$5;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$5;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNodeCallback:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase$NodeCallback;

    .line 310
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$6;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$6;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNodeCallback:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase$NodeCallback;

    .line 337
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$7;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$7;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mQRCodeCallback:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode$NodeCallback;

    .line 364
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$8;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionCallback:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$NodeCallback;

    .line 380
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$9;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$9;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNodeCallback:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;

    .line 395
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$10;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$10;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNodeCallback:Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;

    .line 422
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$11;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$11;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkCallback:Lcom/samsung/android/camera/core2/node/WaterMarkNode$NodeCallback;

    .line 438
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$12;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$12;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNodeCallback:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase$NodeCallback;

    .line 459
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$zPUOBwtdc3zd-eHlVgtravQdbAQ;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$zPUOBwtdc3zd-eHlVgtravQdbAQ;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEncodeResultCallback:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;

    .line 473
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$13;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$13;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanCallback:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase$NodeCallback;

    const/16 p1, 0x23

    .line 502
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbImageFormat:I

    const/16 p2, 0x100

    .line 503
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstCompPicCbImageFormat:I

    .line 504
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstUnCompPicCbImageFormat:I

    .line 505
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbImageFormat:I

    .line 506
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondUnCompPicCbImageFormat:I

    .line 507
    iput p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbImageFormat:I

    .line 508
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdUnCompPicCbImageFormat:I

    .line 509
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThumbnailCbImageFormat:I

    .line 510
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewUpdateByHal:Ljava/lang/Boolean;

    .line 512
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$BJ_YIqyYmuTF8aT6tyNdosw0R2k;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$BJ_YIqyYmuTF8aT6tyNdosw0R2k;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDeviceMainPreviewCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;

    .line 526
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$14;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$14;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevicePictureCallback:Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;

    .line 600
    new-instance p1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$15;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$15;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDeviceBurstPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;

    return-void
.end method

.method static synthetic access$000()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 155
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)Lcom/samsung/android/camera/core2/node/AgifNode;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

    return-object p0
.end method

.method static synthetic access$202(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;I)I
    .registers 2

    .line 155
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyPreviewBrighten:I

    return p1
.end method

.method static synthetic access$300(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)Lcom/samsung/android/camera/core2/node/SecHeifNode;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    return-object p0
.end method

.method static synthetic access$400(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    return-object p0
.end method

.method static synthetic access$500(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    return-object p0
.end method

.method static synthetic access$600(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNode:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

    return-object p0
.end method

.method static synthetic access$700(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)Ljava/util/Map;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBurstSequenceIdMap:Ljava/util/Map;

    return-object p0
.end method

.method private enableFaceShapeCorrection(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 1138
    invoke-static {}, Lcom/samsung/android/camera/core2/node/NodeFeature;->isEnableSelfieCorrection()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    if-eqz p1, :cond_f

    .line 1140
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->initialize(Z)V

    goto :goto_29

    .line 1142
    :cond_f
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->deinitialize()V

    goto :goto_29

    :cond_15
    if-eqz p1, :cond_24

    .line 1146
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    invoke-virtual {p1, v1}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->initialize(Z)V

    .line 1147
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    sget-object p1, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->FACE_SHAPE_CORRECTION:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->setEffectMode(Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;)V

    goto :goto_29

    .line 1149
    :cond_24
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->deinitialize()V

    :goto_29
    return-void
.end method

.method private isBeautyPhotoSuperNightSupported(Lcom/samsung/android/camera/core2/CamCapability;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camCapability"
        }
    .end annotation

    .line 860
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSuperNightPPPAvailable()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return v0

    .line 864
    :cond_c
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getLensFacing()Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_26

    .line 865
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureSupportLiteNightInSelfieMode()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_27

    :cond_26
    const/4 v0, 0x1

    :cond_27
    return v0
.end method

.method static synthetic lambda$initializeSequence$6(Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;Ljava/lang/Integer;)V
    .registers 3

    .line 968
    sget-object v0, Lcom/samsung/android/camera/core2/ExtraBundle;->CONTROL_PREVIEW_SENSOR_CAPTURE_EV:Lcom/samsung/android/camera/core2/ExtraBundle$Key;

    invoke-interface {p0, v0, p1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->set(Lcom/samsung/android/camera/core2/ExtraBundle$Key;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onPreviewResult$4(Landroid/hardware/camera2/CaptureResult;Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;)V
    .registers 2

    .line 948
    invoke-virtual {p1, p0}, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;->setLatestRepeatingCaptureResult(Landroid/hardware/camera2/CaptureResult;)V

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

    .line 1108
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setDeviceOrientation(I)V

    .line 1109
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setDeviceOrientation(I)V

    .line 1110
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;->setDeviceOrientation(I)V

    .line 1111
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    invoke-virtual {v0, p1}, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;->setDeviceOrientation(I)V

    .line 1112
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;->setDeviceOrientation(I)V

    return-void
.end method

.method private setLabsCaptureMode(Lcom/samsung/android/camera/core2/PrivateMetadata$LabsCaptureMode;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "labsCaptureMode"
        }
    .end annotation

    .line 1116
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/PrivateMetadata$LabsCaptureMode;->getValue()I

    move-result p1

    .line 1117
    iget v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mLabsCaptureMode:I

    if-ne p1, v0, :cond_9

    return-void

    .line 1120
    :cond_9
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LABS_CAPTURE_MODE : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->w(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_3d

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v1, :cond_37

    new-array p0, v2, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 1131
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v1

    const-string/jumbo p1, "setLabsCaptureMode - unsupported labsCaptureMode %d"

    invoke-static {v0, p1, p0}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 1128
    :cond_37
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-virtual {v0, v2}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->initialize(Z)V

    goto :goto_4a

    .line 1123
    :cond_3d
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 1124
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->deinitialize()V

    .line 1134
    :cond_4a
    :goto_4a
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mLabsCaptureMode:I

    return-void
.end method


# virtual methods
.method protected createFirstPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 7

    .line 816
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstCompPicCbImageFormat:I

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 817
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstUnCompPicCbImageFormat:I

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    .line 818
    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v4, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstRawPicCbImageFormat:I

    .line 819
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_2f

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_30

    :cond_2f
    const/4 v5, 0x0

    :goto_30
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstRawPicCbOption:Ljava/lang/Integer;

    invoke-direct {v3, v4, v5, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    # aosp-port: keep the compressed JPEG and its uncompressed YUV source --
    # CamX's JPEG encoder (JPEGEncodeLiveSnapshotPreviewYuv) consumes the YUV
    # callback stream, so dropping it yields thumbnails without a picture.
    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createSecondPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 8

    # aosp-port: CHI's front usecase cannot host a second picture stream.
    const/4 v0, 0x0
    return-object v0

    .line 827
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbImageFormat:I

    .line 828
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondUnCompPicCbImageFormat:I

    .line 829
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, v6}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondRawPicCbImageFormat:I

    .line 830
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v6, :cond_3b

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v4

    :cond_3b
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSecondRawPicCbOption:Ljava/lang/Integer;

    invoke-direct {v3, v5, v4, p0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;-><init>(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    return-object v0
.end method

.method protected createThirdPicCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;
    .registers 8

    .line 838
    new-instance v0, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    new-instance v1, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbImageFormat:I

    .line 839
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    const/4 v4, 0x0

    if-eqz v3, :cond_12

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v3

    goto :goto_13

    :cond_12
    move-object v3, v4

    :goto_13
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3, v5}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v2, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdUnCompPicCbImageFormat:I

    .line 840
    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v5, :cond_27

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_28

    :cond_27
    move-object v5, v4

    :goto_28
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdUnCompPicCbOption:Ljava/lang/Integer;

    invoke-direct {v2, v3, v5, v6}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;-><init>(ILandroid/util/Size;Ljava/lang/Integer;)V

    new-instance v3, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    iget v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdRawPicCbImageFormat:I

    .line 841
    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    if-eqz v6, :cond_3b

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdRawPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v4

    :cond_3b
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThirdRawPicCbOption:Ljava/lang/Integer;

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

    .line 1090
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_76

    .line 1091
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    .line 1092
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_ALIGNMENT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$do9F-Z4TXFRo-pbshrXuH796E5M;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$do9F-Z4TXFRo-pbshrXuH796E5M;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1093
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_LANDMARK:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$3M4bHrcAWEYDfs6fgnPraQKtDfc;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$3M4bHrcAWEYDfs6fgnPraQKtDfc;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_QR_CODE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$KnrkrBqBAoLeodcmIEPXBbDNzK4;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$KnrkrBqBAoLeodcmIEPXBbDNzK4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$uJLpA4Gjj8NnjWGn1jD3Us6pfs8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$uJLpA4Gjj8NnjWGn1jD3Us6pfs8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_RELIGHT_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$jVY2pZ89S_MShYaKUSirVCIyzm4;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$jVY2pZ89S_MShYaKUSirVCIyzm4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SW_FACE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$QrSEymPNiMN0HvNfPFbkVUxzb5A;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$QrSEymPNiMN0HvNfPFbkVUxzb5A;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$TY7RT4kQv6pdwBPAwFtFgo5LkFo;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$TY7RT4kQv6pdwBPAwFtFgo5LkFo;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1099
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SCENE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$QDaU8WcygbWou_HdXzm7GhDWGnc;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$QDaU8WcygbWou_HdXzm7GhDWGnc;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1101
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->LABS_CAPTURE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$24sVuE1nRe02a9xtMeqhS1ZRhJI;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$24sVuE1nRe02a9xtMeqhS1ZRhJI;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1104
    :cond_76
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method protected getDsExtraInfo(Landroid/hardware/camera2/CaptureResult;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 1159
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getDsExtraInfo(Landroid/hardware/camera2/CaptureResult;)I

    move-result p1

    .line 1161
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->isExtraPostProcessCondition()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->isOverHeatCondition()Z

    move-result p0

    if-nez p0, :cond_13

    const/high16 p0, 0x200000

    or-int/2addr p1, p0

    :cond_13
    return p1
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

    .line 978
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_2ec

    .line 979
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getMakerPrivateKeyGetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    .line 980
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_BRIGHTEN_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$jRkLtAsC9Hg_gkmP9w2Uq6XVglA;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$jRkLtAsC9Hg_gkmP9w2Uq6XVglA;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 981
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_EFFECT_IGNORE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$wlaLGDAdkhrcIiiEMH3tLyi7jPQ;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$wlaLGDAdkhrcIiiEMH3tLyi7jPQ;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 982
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_EYE_ENLARGE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$G7YW2WU2rLvkPQ0pDTlVCI5GzCM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$G7YW2WU2rLvkPQ0pDTlVCI5GzCM;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 983
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_FACE_COLOR_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$rpCl67hHnsd7tuVBAduilWcH18Q;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$rpCl67hHnsd7tuVBAduilWcH18Q;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 984
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_FACE_RETOUCH_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$9wHaRpN7LoRHDYg_Wnxg6-K3RXU;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$9wHaRpN7LoRHDYg_Wnxg6-K3RXU;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 985
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RELIGHT_DIRECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$bFG4YkPcXHti6-sdbdBi3GrRpNg;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$bFG4YkPcXHti6-sdbdBi3GrRpNg;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RELIGHT_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$swngfSKV7wgXx9d1CeQniYXNSKc;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$swngfSKV7wgXx9d1CeQniYXNSKc;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 987
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_AUTO_SUPPORT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$tG9P7uQra3BjN4ym6siMEMAApVM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$tG9P7uQra3BjN4ym6siMEMAApVM;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_CHEEK_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$xXYjq2te-ah4kuU2GKRHOZa8QSM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$xXYjq2te-ah4kuU2GKRHOZa8QSM;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 989
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_CHIN_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$kEeG2IuUVSegbLG9ubIKzOPoRbI;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$kEeG2IuUVSegbLG9ubIKzOPoRbI;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 990
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_EYE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$q_hKl8VEvucPYWMU7pn-QOHCNRM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$q_hKl8VEvucPYWMU7pn-QOHCNRM;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 991
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_LIP_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$jH3XFXjJCHHoT3fuJjMvPby7cqQ;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$jH3XFXjJCHHoT3fuJjMvPby7cqQ;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_NOSE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Yy2e7aICdzfyRaKQIu5oByYDPjk;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Yy2e7aICdzfyRaKQIu5oByYDPjk;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SELFIE_TONE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$U23O5IdSoENFW1L4fL_OyT6Deec;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$U23O5IdSoENFW1L4fL_OyT6Deec;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 994
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SLIM_FACE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$4mWIZeklUKY5oHlgftPKIPYoqjA;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$4mWIZeklUKY5oHlgftPKIPYoqjA;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 995
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SMOOTHNESS_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Nb0aQ3oNWnmlL40MsjYomOgIhmM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Nb0aQ3oNWnmlL40MsjYomOgIhmM;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$bzNeh-IuIhUHdJERnrhiCroD5Hk;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$bzNeh-IuIhUHdJERnrhiCroD5Hk;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 997
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_BEAUTY_BYPASS:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$QYcW3wCPlInwbRFXGuksGNMXjsk;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$QYcW3wCPlInwbRFXGuksGNMXjsk;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 998
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_BEAUTY_STR:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$h51wd__qJDHxq9FScCaL0LdsLlg;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$h51wd__qJDHxq9FScCaL0LdsLlg;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 999
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_CROPPED_QR_IMG_CB:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$3mr6K1QCEkJ540ze-QegHu5gyiI;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$3mr6K1QCEkJ540ze-QegHu5gyiI;-><init>(Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1000
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_ALIGNMENT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$F80mbdtEgWXy1oPzRZCzRG5Q4X4;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$F80mbdtEgWXy1oPzRZCzRG5Q4X4;-><init>(Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1001
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_LANDMARK:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$e9dwoqfSYz32AbnoJXD2vWItVzE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$e9dwoqfSYz32AbnoJXD2vWItVzE;-><init>(Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1002
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_SHAPE_CORRECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$hmLMv2frjGpkL1tzFavO8lfvo4s;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$hmLMv2frjGpkL1tzFavO8lfvo4s;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1004
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1005
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_QR_CODE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ZzyyAJgqNfNsYj0CYXuRTkzfDXc;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ZzyyAJgqNfNsYj0CYXuRTkzfDXc;-><init>(Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1006
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_RELIGHT_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$UUfEd6IRcHoj-4c6yTywTK_E7Rw;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$UUfEd6IRcHoj-4c6yTywTK_E7Rw;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SMART_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x2vQHchqCio-CK-EaY_PdYGu4s8;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x2vQHchqCio-CK-EaY_PdYGu4s8;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SW_FACE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$4kERudasw-0YfVi_sAivy6q19wM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$4kERudasw-0YfVi_sAivy6q19wM;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1009
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_WATERMARK:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$eqjz7QD7xQggwUp3hMfZR-GZSeY;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$eqjz7QD7xQggwUp3hMfZR-GZSeY;-><init>(Lcom/samsung/android/camera/core2/node/WaterMarkNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FACE_ALIGNMENT_TYPE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$8zhBpXXnGahgcvMV-kHPBFY7Ih4;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$8zhBpXXnGahgcvMV-kHPBFY7Ih4;-><init>(Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1011
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FACE_LANDMARK_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$dGYBYfL6mDu-eCIH-0g8-JZwJVc;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$dGYBYfL6mDu-eCIH-0g8-JZwJVc;-><init>(Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1012
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FACE_LANDMARK_TYPE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ZhXMt1fLFukdbxeCIJ-D383CEm4;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ZhXMt1fLFukdbxeCIJ-D383CEm4;-><init>(Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1013
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1014
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1015
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->QR_CODE_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$CVtB-CEWTfaXJn1EXdILXSpYaw8;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$CVtB-CEWTfaXJn1EXdILXSpYaw8;-><init>(Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1016
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->QR_CODE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$lCu0yVVEvcRO5RUbL2bud16Oz8g;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$lCu0yVVEvcRO5RUbL2bud16Oz8g;-><init>(Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1017
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SCENE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Wp7qVLngNlpjxfPSks1G5cDU8Uk;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Wp7qVLngNlpjxfPSks1G5cDU8Uk;-><init>(Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1018
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_BEAUTY_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$TuR4u83eA-AHh9y3ceM_0k66IfY;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$TuR4u83eA-AHh9y3ceM_0k66IfY;-><init>(Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1019
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SUPPORTED_SCENE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$52vzsCg5-pA1uFF8QVcuiJDdl0Y;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$52vzsCg5-pA1uFF8QVcuiJDdl0Y;-><init>(Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1020
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->WATERMARK_IMAGE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$l8RrPFpAPHhEb3Xb1DXAuneSx7E;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$l8RrPFpAPHhEb3Xb1DXAuneSx7E;-><init>(Lcom/samsung/android/camera/core2/node/WaterMarkNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1021
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->WATERMARK_PADDING_POSITION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VL8qMch2XFVs9G9Trqj5hdIxSJI;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$VL8qMch2XFVs9G9Trqj5hdIxSJI;-><init>(Lcom/samsung/android/camera/core2/node/WaterMarkNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1022
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_SCAN_CORNER:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$CtcIkjc3D8T-bo1MzEfazcS-8EM;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$CtcIkjc3D8T-bo1MzEfazcS-8EM;-><init>(Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1023
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_SCAN_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$66q15cP2LJaSSJ1g7OYOs7E3w3g;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$66q15cP2LJaSSJ1g7OYOs7E3w3g;-><init>(Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->LABS_CAPTURE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$8NxGNqPPHnSLE96uGY4CPKX7FGc;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$8NxGNqPPHnSLE96uGY4CPKX7FGc;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1026
    :cond_2ec
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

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

    .line 1035
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_20e

    .line 1036
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getMakerPrivateKeySetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    .line 1037
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_BRIGHTEN_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$ND4ZStZfckBY6aVSLBdHgQ__fc0;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$ND4ZStZfckBY6aVSLBdHgQ__fc0;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1038
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_EFFECT_IGNORE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$ZnqgNSmdlVdjftCMTaeGGI92RjA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$ZnqgNSmdlVdjftCMTaeGGI92RjA;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1039
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_EYE_ENLARGE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$6JbzhrQJjksQ3b48Ogc2GSwqakA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$6JbzhrQJjksQ3b48Ogc2GSwqakA;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1040
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_FACE_COLOR_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$LZ3Wb72NM1iMC3-I96ZRNODO5gA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$LZ3Wb72NM1iMC3-I96ZRNODO5gA;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1041
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_FACE_RETOUCH_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Oxkw0DO33l5atMxjTi-1KtOVm8o;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Oxkw0DO33l5atMxjTi-1KtOVm8o;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1042
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RELIGHT_DIRECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$OUc5hvUhnZShJoblsjySN6_ZC_Q;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$OUc5hvUhnZShJoblsjySN6_ZC_Q;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1043
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RELIGHT_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Niy596RmcDZaMHcR7biKywnEAYM;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Niy596RmcDZaMHcR7biKywnEAYM;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1044
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_AUTO_SUPPORT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$p2HBJk-s3pGgh8b99TmnK5BngA8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$p2HBJk-s3pGgh8b99TmnK5BngA8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1045
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_CHEEK_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$kiXV80XfsfcIWU4JSLaEu2nvYqg;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$kiXV80XfsfcIWU4JSLaEu2nvYqg;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1046
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_CHIN_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$_wg_uJ0t4ns6wJ4XSZemxS06jFU;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$_wg_uJ0t4ns6wJ4XSZemxS06jFU;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1047
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_EYE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$iRLS2UXci8g_-gmFMb7e2Pb3pf0;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$iRLS2UXci8g_-gmFMb7e2Pb3pf0;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1048
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_LIP_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$u8oHU4-hBlB7M9TUHrracShEFJ4;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$u8oHU4-hBlB7M9TUHrracShEFJ4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1049
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_RESHAPE_NOSE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$G4BDY2s2H3cvevxtSdIRDx2Usjg;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$G4BDY2s2H3cvevxtSdIRDx2Usjg;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1050
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SLIM_FACE_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$XfUQOxxDWmjX8yogXNImVjZuYkE;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$XfUQOxxDWmjX8yogXNImVjZuYkE;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1051
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SMOOTHNESS_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Oa8aFbrMSAPvQDjrMBMmiEYMzKk;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Oa8aFbrMSAPvQDjrMBMmiEYMzKk;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1052
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$qyUwBeaBmQOl5HqGhIO6cJO8K7M;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$qyUwBeaBmQOl5HqGhIO6cJO8K7M;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1053
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DISABLE_PREVIEW_SURFACE_UPDATING:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$ozne5TxrJCh6F1RDuiHw0A_EriE;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$ozne5TxrJCh6F1RDuiHw0A_EriE;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1054
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_BEAUTY_BYPASS:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$CrSorkUKrN74YpGBwLtDrcHjYIg;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$CrSorkUKrN74YpGBwLtDrcHjYIg;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1055
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_BEAUTY_STR:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$L1P7pDk-YYe3q5Rb8KgC8t1i954;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$L1P7pDk-YYe3q5Rb8KgC8t1i954;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1056
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_LANDMARK:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$tf_cO2YpCev71ue9YgmZZo7-cSM;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$tf_cO2YpCev71ue9YgmZZo7-cSM;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1057
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_QR_CODE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$fFxdNHOKjbJNhYWmaEaHLHzVuM4;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$fFxdNHOKjbJNhYWmaEaHLHzVuM4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1058
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_RELIGHT_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$_K_CM1quLBmNnRQBSuDVGqH-eww;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$_K_CM1quLBmNnRQBSuDVGqH-eww;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1059
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SMART_BEAUTY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$fPRAMZKxLQIia4cZ0XEmmN-rmA8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$fPRAMZKxLQIia4cZ0XEmmN-rmA8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1060
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SW_FACE_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$aU1sAQbX5hfgefa-khr8yUYnSNg;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$aU1sAQbX5hfgefa-khr8yUYnSNg;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1061
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_WATERMARK:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$46c4m7SV9XXc0VblrBLGJkt435k;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$46c4m7SV9XXc0VblrBLGJkt435k;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1062
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->BEAUTY_SELFIE_TONE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$pwR7IXy0WKG93gQrNOCWi54i5zU;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$pwR7IXy0WKG93gQrNOCWi54i5zU;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1063
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_ALIGNMENT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$5WAhs8a4_vRACqO8VpSGU2v0ptY;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$5WAhs8a4_vRACqO8VpSGU2v0ptY;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1064
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_FACE_SHAPE_CORRECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$NE9_cjkJJHej14vSKnRXsh3dfQ0;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$NE9_cjkJJHej14vSKnRXsh3dfQ0;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1065
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FACE_ALIGNMENT_TYPE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$JTryGRlrGcjJ1D_zjkED_UwpkEs;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$JTryGRlrGcjJ1D_zjkED_UwpkEs;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1066
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FACE_LANDMARK_TYPE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$cDFRIgm90brUWt9pe6cPStfw3Ls;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$cDFRIgm90brUWt9pe6cPStfw3Ls;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1067
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FACE_LANDMARK_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$tilQFxfl7WWOo5RdVxfgEQ-FqUc;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$tilQFxfl7WWOo5RdVxfgEQ-FqUc;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1068
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_CROPPED_QR_IMG_CB:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$VoRXGVZOGPThKOi3NI4j2hCHVj8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$VoRXGVZOGPThKOi3NI4j2hCHVj8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1069
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$2l0iz04LxU2_gv1jrwlpaNivVy4;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$2l0iz04LxU2_gv1jrwlpaNivVy4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1070
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$PypNQBM35tLXocIsktElYOjgUU8;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$PypNQBM35tLXocIsktElYOjgUU8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1071
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->QR_CODE_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$TVHUPx3poE0or1WgG-YIqlXnUjs;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$TVHUPx3poE0or1WgG-YIqlXnUjs;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1072
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->QR_CODE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$1xOwUZyJynGaIxpabsZ1D3uIK4Q;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$1xOwUZyJynGaIxpabsZ1D3uIK4Q;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1073
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SCENE_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$YQ4h_xaM7Mar9FvKd9SYhyxeaYU;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$YQ4h_xaM7Mar9FvKd9SYhyxeaYU;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1074
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_BEAUTY_LEVEL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$vl-x8fTe-LMQ5uPTllPb95bvkY0;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$vl-x8fTe-LMQ5uPTllPb95bvkY0;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1075
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->WATERMARK_IMAGE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$2fwVVksALdLhArnpFC2IKswmjZQ;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$2fwVVksALdLhArnpFC2IKswmjZQ;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1076
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->WATERMARK_PADDING_POSITION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$EpjE5EUlnQOjOlEijsGycZnljoQ;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$EpjE5EUlnQOjOlEijsGycZnljoQ;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1077
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_SCAN_CORNER:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Wvji9RhqckR9JWI4UpaRnhWjLCA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$Wvji9RhqckR9JWI4UpaRnhWjLCA;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1078
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->SMART_SCAN_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$C98TiVJalvjjVdiM0QsD7P3cGbA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$C98TiVJalvjjVdiM0QsD7P3cGbA;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1079
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->LABS_CAPTURE_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$07fH0VaO4pns4JjjovHA1nAtJFA;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$07fH0VaO4pns4JjjovHA1nAtJFA;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    :cond_20e
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public getMakerShootingMode()I
    .registers 1

    const/4 p0, 0x2

    return p0
.end method

.method protected getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 1369
    sget-object p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 10

    .line 1197
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->initializeMaker()V

    .line 1198
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "initializeMaker E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1200
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 1202
    :try_start_f
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 1203
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1fc

    .line 1205
    :try_start_1a
    const-class v1, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    new-instance v4, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase$BeautyInitParam;

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v4, v5, v0}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase$BeautyInitParam;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;)V

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNodeCallback:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase$NodeCallback;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    .line 1207
    invoke-virtual {v1, v6, v6}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->initialize(ZZ)V

    .line 1209
    const-class v1, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanCallback:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase$NodeCallback;

    aput-object v4, v3, v6

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    .line 1210
    new-instance v1, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNodeCallback:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mContext:Landroid/content/Context;

    invoke-direct {v1, v0, v3, v4}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    .line 1211
    new-instance v1, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mContext:Landroid/content/Context;

    invoke-direct {v1, v0, v3}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    .line 1212
    new-instance v1, Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    new-instance v3, Lcom/samsung/android/camera/core2/node/WaterMarkNode$WaterMarkInitParam;

    invoke-direct {v3, v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode$WaterMarkInitParam;-><init>(Lcom/samsung/android/camera/core2/CamCapability;)V

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkCallback:Lcom/samsung/android/camera/core2/node/WaterMarkNode$NodeCallback;

    invoke-direct {v1, v3, v4}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;-><init>(Lcom/samsung/android/camera/core2/node/WaterMarkNode$WaterMarkInitParam;Lcom/samsung/android/camera/core2/node/WaterMarkNode$NodeCallback;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    .line 1213
    const-class v1, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    new-array v3, v6, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNodeCallback:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase$NodeCallback;

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    .line 1214
    new-instance v1, Lcom/samsung/android/camera/core2/node/SecHeifNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNodeCallback:Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;

    invoke-direct {v1, v0, v3}, Lcom/samsung/android/camera/core2/node/SecHeifNode;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/SecHeifNode$NodeCallback;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    .line 1215
    const-class v1, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    new-array v3, v2, [Ljava/lang/Object;

    new-instance v4, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase$FaceAlignmentInitParam;

    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v4, v7, v0}, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase$FaceAlignmentInitParam;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;)V

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNodeCallback:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase$NodeCallback;

    aput-object v4, v3, v6

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    .line 1217
    const-class v1, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    new-array v3, v2, [Ljava/lang/Object;

    new-instance v4, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase$FaceLandmarkInitParam;

    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v4, v7, v0}, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase$FaceLandmarkInitParam;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;)V

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNodeCallback:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase$NodeCallback;

    aput-object v4, v3, v6

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    .line 1219
    const-class v1, Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v0, v3, v5

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNodeCallback:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase$NodeCallback;

    aput-object v4, v3, v6

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNode:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;
    :try_end_cc
    .catchall {:try_start_1a .. :try_end_cc} :catchall_1f5

    .line 1221
    :try_start_cc
    invoke-virtual {v1, v5, v6}, Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;->initialize(ZZ)V
    :try_end_cf
    .catch Ljava/lang/IllegalStateException; {:try_start_cc .. :try_end_cf} :catch_cf
    .catchall {:try_start_cc .. :try_end_cf} :catchall_1f5

    .line 1226
    :catch_cf
    :try_start_cf
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v1

    const/16 v3, 0x280

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/util/ImageUtils;->getNearestSizeWithFixedWidth(Landroid/util/Size;I)Landroid/util/Size;

    move-result-object v1

    .line 1227
    new-instance v3, Lcom/samsung/android/camera/core2/node/AgifNode;

    const/16 v4, 0x1e

    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNodeCallback:Lcom/samsung/android/camera/core2/node/AgifNode$NodeCallback;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mContext:Landroid/content/Context;

    invoke-direct {v3, v1, v4, v7, v8}, Lcom/samsung/android/camera/core2/node/AgifNode;-><init>(Landroid/util/Size;ILcom/samsung/android/camera/core2/node/AgifNode$NodeCallback;Landroid/content/Context;)V

    iput-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

    .line 1228
    invoke-virtual {v3, v6}, Lcom/samsung/android/camera/core2/node/AgifNode;->initialize(Z)V

    .line 1230
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNode:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1231
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1232
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1233
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1234
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1235
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1236
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    iget-object v3, v3, Lcom/samsung/android/camera/core2/node/SecHeifNode;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->connectPort(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$InputPort;)V

    .line 1237
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    iget-object v1, v1, Lcom/samsung/android/camera/core2/node/SecHeifNode;->OUTPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$OutputPort;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEncodeResultCallback:Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/Node;->setOutputPortDataCallback(Lcom/samsung/android/camera/core2/node/Node$OutputPort;Lcom/samsung/android/camera/core2/node/Node$OutputPort$PortDataCallback;)V
    :try_end_141
    .catchall {:try_start_cf .. :try_end_141} :catchall_1f5

    .line 1239
    :try_start_141
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1242
    invoke-virtual {p0, v6}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->enableProducePreviewFrame(Z)V

    .line 1243
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-virtual {v1, v6}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setPreviewBeautyEnable(Z)V

    .line 1244
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_LIVE_BEAUTY:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    invoke-virtual {v1, v3, v6}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->enableRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)Z

    .line 1246
    new-instance v1, Lcom/samsung/android/camera/core2/node/NodeChain;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$16;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-direct {v3, p0, v6, v4}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$16;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;ILcom/samsung/android/camera/core2/node/Node$PortType;)V

    invoke-direct {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain$Key;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewNodeChain:Lcom/samsung/android/camera/core2/node/NodeChain;

    .line 1247
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    const-class v4, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    sget-object v7, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v1, v3, v4, v7}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1250
    new-instance v1, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    invoke-direct {v1, v3, v0, v4}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    .line 1251
    new-instance v1, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mQRCodeCallback:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode$NodeCallback;

    invoke-direct {v1, v3, v4}, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode$NodeCallback;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    .line 1252
    const-class v1, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    new-array v3, v2, [Ljava/lang/Object;

    new-instance v4, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$SceneDetectionInitParam;

    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v8, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mContext:Landroid/content/Context;

    invoke-direct {v4, v7, v0, v8}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$SceneDetectionInitParam;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;Landroid/content/Context;)V

    aput-object v4, v3, v5

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionCallback:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase$NodeCallback;

    aput-object v0, v3, v6

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    .line 1255
    new-instance v0, Lcom/samsung/android/camera/core2/node/NodeChain;

    new-instance v1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$17;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-direct {v1, p0, v2, v3}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$17;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;ILcom/samsung/android/camera/core2/node/Node$PortType;)V

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/node/NodeChain;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain$Key;)V

    .line 1256
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    const-class v2, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1257
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    const-class v2, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1258
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    const-class v2, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1259
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    const-class v2, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1260
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    const-class v2, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1261
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    const-class v2, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    sget-object v3, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 1263
    new-instance v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v1, v0, v2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain;Landroid/util/Size;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;
    :try_end_1e8
    .catchall {:try_start_141 .. :try_end_1e8} :catchall_1fc

    .line 1265
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1267
    sget-object p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "initializeMaker X"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_1f5
    move-exception v0

    .line 1239
    :try_start_1f6
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1240
    throw v0
    :try_end_1fc
    .catchall {:try_start_1f6 .. :try_end_1fc} :catchall_1fc

    :catchall_1fc
    move-exception v0

    .line 1265
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1266
    throw v0
.end method

.method protected initializeSequence(Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sequence"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence<",
            "*>;)V"
        }
    .end annotation

    .line 957
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->initializeSequence(Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;)V

    .line 958
    sget-object v0, Lcom/samsung/android/camera/core2/ExtraBundle;->BEAUTY_CONTROL_PREVIEW_BRIGHTEN:Lcom/samsung/android/camera/core2/ExtraBundle$Key;

    iget v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyPreviewBrighten:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->set(Lcom/samsung/android/camera/core2/ExtraBundle$Key;Ljava/lang/Object;)V

    .line 959
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->isActivated()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->getWaterMarkImage()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 960
    sget-object v0, Lcom/samsung/android/camera/core2/ExtraBundle;->WATERMARK_DATA_BITMAP:Lcom/samsung/android/camera/core2/ExtraBundle$Key;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->getWaterMarkImage()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->set(Lcom/samsung/android/camera/core2/ExtraBundle$Key;Ljava/lang/Object;)V

    .line 962
    :cond_2d
    invoke-interface {p1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getProcessType()Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;->POST_PROCESS:Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;

    if-ne v0, v1, :cond_48

    .line 963
    invoke-interface {p1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getExtraInfo()I

    move-result v0

    const/high16 v1, 0x100000

    and-int/2addr v0, v1

    if-eqz v0, :cond_48

    .line 964
    sget-object v0, Lcom/samsung/android/camera/core2/ExtraBundle;->JPEG_INFO_NEED_KEEP_ORIGIN_IMAGE:Lcom/samsung/android/camera/core2/ExtraBundle$Key;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->set(Lcom/samsung/android/camera/core2/ExtraBundle$Key;Ljava/lang/Object;)V

    .line 966
    :cond_48
    invoke-interface {p1}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getMode()I

    move-result v0

    invoke-static {v0}, Lcom/samsung/android/camera/core2/PublicMetadata;->isUdcRawDsMode(I)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 967
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/BlockingReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->SENSOR_CAPTURE_EV:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 968
    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$12QZcftUF2HI6MkC5l3rwdtqnFI;

    invoke-direct {v0, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$12QZcftUF2HI6MkC5l3rwdtqnFI;-><init>(Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_6e
    return-void
.end method

.method protected isExtraPostProcessCondition()Z
    .registers 2

    .line 1180
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->needPictureBeauty()Z

    move-result v0

    if-nez v0, :cond_2f

    :cond_a
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    if-eqz v0, :cond_14

    .line 1181
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->isActivated()Z

    move-result v0

    if-nez v0, :cond_2f

    :cond_14
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    if-eqz v0, :cond_1e

    .line 1182
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->isActivated()Z

    move-result v0

    if-nez v0, :cond_2f

    :cond_1e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    if-eqz v0, :cond_28

    .line 1183
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->isActivated()Z

    move-result v0

    if-nez v0, :cond_2f

    :cond_28
    const v0, 0x48454946

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureEncodeFormat:I

    if-ne v0, p0, :cond_31

    :cond_2f
    const/4 p0, 0x1

    goto :goto_32

    :cond_31
    const/4 p0, 0x0

    :goto_32
    return p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$52$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1092
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_FACE_ALIGNMENT:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$53$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1093
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_FACE_LANDMARK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$54$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1094
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_QR_CODE_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$55$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1095
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$56$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1096
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_RELIGHT_BEAUTY:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$57$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1097
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_SW_FACE_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$58$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1098
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setMode(I)Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$59$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1099
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_SCENE_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Integer;

    .line 1100
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lez p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 1099
    :goto_d
    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$60$BeautyPhotoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1101
    sget-object v0, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase$PhotoMakerRepeatingModeManager;->REPEATING_KEY_LABS_CAPTURE_MODE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Lcom/samsung/android/camera/core2/PrivateMetadata$LabsCaptureMode;

    .line 1102
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/PrivateMetadata$LabsCaptureMode;->getValue()I

    move-result p1

    if-lez p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 1101
    :goto_d
    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeyGetterExecutionMap$7$BeautyPhotoMaker()Ljava/lang/Object;
    .registers 2

    .line 1002
    invoke-static {}, Lcom/samsung/android/camera/core2/node/NodeFeature;->isEnableSelfieCorrection()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1003
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->isActivated()Z

    move-result p0

    goto :goto_13

    :cond_d
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->isActivated()Z

    move-result p0

    .line 1002
    :goto_13
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeyGetterExecutionMap$8$BeautyPhotoMaker()Ljava/lang/Object;
    .registers 1

    .line 1024
    iget p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mLabsCaptureMode:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$10$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1038
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setBeautyEffectIgnore(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$11$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1039
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setEyeEnlargementLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$12$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1040
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setFaceColorLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$13$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1041
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setBeautyFaceRetouchLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$14$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1042
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Landroid/graphics/Point;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setRelightDirection(Landroid/graphics/Point;)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$15$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1043
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setRelightLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$16$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1044
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setReshapeAutoSupport(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$17$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1045
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setReshapeCheekLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$18$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1046
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setReshapeChinLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$19$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1047
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setReshapeEyeLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$20$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1048
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setReshapeLipLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$21$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1049
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setReshapeNoseLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$22$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1050
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setSlimFaceLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$23$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1051
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setBeautySmoothnessLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$24$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1052
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->setDeviceOrientation(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$25$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1053
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->enableProducePreviewFrame(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$26$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1054
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setBeautyBypass(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$27$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1055
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setBeautyStrEnable(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$28$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 3

    .line 1056
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;->initializeNode(ZZ)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$29$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 3

    .line 1057
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;->initializeNode(ZZ)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$30$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1058
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setRelightEnabled(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$31$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1059
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setSmartBeautyEnable(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$32$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1060
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setFaceDetectionEnable(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$33$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 3

    .line 1061
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->initializeNode(ZZ)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$34$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1062
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setSelfieToneMode(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$35$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 3

    .line 1063
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;->initializeNode(ZZ)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$36$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1064
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->enableFaceShapeCorrection(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$37$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1065
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;->setFaceAlignmentType(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$38$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1066
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;->setFaceLandmarkType(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$39$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1067
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;->setFaceLandmarkMode(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$40$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1068
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;->setCroppedQRImgCbEnable(Z)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$41$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1069
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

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

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$42$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 4

    .line 1070
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setInterval(J)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$43$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 4

    .line 1071
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;->setInterval(J)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$44$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1072
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;->setQRDetectionMode(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$45$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1073
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;->setSceneDetectMode(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$46$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1074
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setSmartBeautyLevel(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$47$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1075
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->setWaterMarkImage(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$48$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1076
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    check-cast p1, Landroid/graphics/Point;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->setPaddingPosition(Landroid/graphics/Point;)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$49$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1077
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    check-cast p1, [F

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->setCorners([F)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$50$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 4

    .line 1078
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->setInterval(J)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$51$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1079
    check-cast p1, Lcom/samsung/android/camera/core2/PrivateMetadata$LabsCaptureMode;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->setLabsCaptureMode(Lcom/samsung/android/camera/core2/PrivateMetadata$LabsCaptureMode;)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$9$BeautyPhotoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 1037
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setSkinBrightLevel(I)V

    return-void
.end method

.method public synthetic lambda$new$0$BeautyPhotoMaker(Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;)V
    .registers 6

    .line 460
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 461
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->sendPictureData(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;)V

    return-void
.end method

.method public synthetic lambda$new$1$BeautyPhotoMaker(Landroid/media/Image;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 5

    .line 514
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/util/FlagLock;->lockIfFlagEnabled()Z

    move-result p2

    if-eqz p2, :cond_36

    .line 516
    :try_start_8
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    new-instance v0, Lcom/samsung/android/camera/core2/ExtraBundle;

    invoke-direct {v0}, Lcom/samsung/android/camera/core2/ExtraBundle;-><init>()V

    invoke-virtual {p2, p1, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->execute(Landroid/media/Image;Lcom/samsung/android/camera/core2/ExtraBundle;)Ljava/lang/Void;

    .line 517
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewNodeChain:Lcom/samsung/android/camera/core2/node/NodeChain;

    invoke-virtual {p2, p1}, Lcom/samsung/android/camera/core2/node/NodeChain;->process(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/Image;

    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->producePreviewFrame(Landroid/media/Image;)V

    .line 518
    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->produceExtraPreviewFrame(Landroid/media/Image;)V

    .line 519
    sget-object p2, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mMainPreviewCallback:Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p2, v0, p1, v1}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PreviewCallbackHelper;->onPreviewFrame(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callbackutil/BufferCallbackForwarder$PreviewBufferCallbackForwarder;Landroid/media/Image;Lcom/samsung/android/camera/core2/CamDevice;)V
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_2f

    .line 521
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    goto :goto_36

    :catchall_2f
    move-exception p1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 522
    throw p1

    :cond_36
    :goto_36
    return-void
.end method

.method public synthetic lambda$onPreviewResult$2$BeautyPhotoMaker(Landroid/hardware/camera2/CaptureResult;Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;)V
    .registers 3

    .line 944
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mIsIPPCapturing:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p2, p1, p0}, Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;->onRepeatingCaptureResult(Landroid/hardware/camera2/CaptureResult;Z)V

    return-void
.end method

.method public synthetic lambda$onPreviewResult$3$BeautyPhotoMaker(Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;)V
    .registers 2

    .line 946
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mIsIPPCapturing:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;->enablePreviewDetection(Z)V

    return-void
.end method

.method public synthetic lambda$onPreviewResult$5$BeautyPhotoMaker(Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;)V
    .registers 2

    .line 950
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mIsIPPCapturing:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->enablePreviewScan(Z)V

    return-void
.end method

.method protected onPreviewResult(Landroid/hardware/camera2/CaptureResult;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 8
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

    .line 928
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    if-eqz p2, :cond_d

    .line 929
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 930
    invoke-virtual {p2, p1}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->setPreviewProperties(Landroid/hardware/camera2/CaptureResult;)V

    .line 932
    :cond_d
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    if-eqz p2, :cond_4a

    .line 934
    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->CONTROL_TRANSIENT_ACTION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    .line 935
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_31

    move v0, v2

    goto :goto_32

    :cond_31
    move v0, v1

    .line 937
    :goto_32
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->isActivated()Z

    move-result v3

    if-eq v3, v0, :cond_4a

    .line 938
    sget-object v3, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v1

    const-string v1, "beautyBgNodeChainExecutor activate %b"

    invoke-static {v3, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 939
    invoke-virtual {p2, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->setActivate(Z)V

    .line 943
    :cond_4a
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$aJ9WnmauVYqc8YFqViMznUmHn5E;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$aJ9WnmauVYqc8YFqViMznUmHn5E;

    invoke-virtual {p2, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$pHcte_9Cd71H8s3MgCAYruaaV-8;

    invoke-direct {v0, p0, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$pHcte_9Cd71H8s3MgCAYruaaV-8;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;Landroid/hardware/camera2/CaptureResult;)V

    .line 944
    invoke-virtual {p2, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 945
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$E8S3qnIPidbir35S-0P6MjB2uTk;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$E8S3qnIPidbir35S-0P6MjB2uTk;

    invoke-virtual {p2, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$jaODQX09kYDzeMgkrNHfWQAWaVs;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$jaODQX09kYDzeMgkrNHfWQAWaVs;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    .line 946
    invoke-virtual {p2, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 947
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$83ftA4dGSDfESjCw1inSguHlOyc;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$83ftA4dGSDfESjCw1inSguHlOyc;

    invoke-virtual {p2, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$WcYdQVd6_DRUOSLNX3hJmaVAPJo;

    invoke-direct {v0, p1}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$WcYdQVd6_DRUOSLNX3hJmaVAPJo;-><init>(Landroid/hardware/camera2/CaptureResult;)V

    .line 948
    invoke-virtual {p2, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 949
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    sget-object p2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$Kd3_lr1bBtbB5ZhVeGjzvhexSGU;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$Kd3_lr1bBtbB5ZhVeGjzvhexSGU;

    invoke-virtual {p1, p2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$be66NIZYJ0hn965fIlNI5XG3Np4;

    invoke-direct {p2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$BeautyPhotoMaker$be66NIZYJ0hn965fIlNI5XG3Np4;-><init>(Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;)V

    .line 950
    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method protected prepareRawPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;)V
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

    .line 849
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 850
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->isBeautyPhotoSuperNightSupported(Lcom/samsung/android/camera/core2/CamCapability;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 851
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableSuperNightRawStreamConfigs()Ljava/util/List;

    move-result-object p2

    goto :goto_1e

    .line 852
    :cond_10
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureUdcAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 853
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungScalerAvailableUdcRawStreamConfigs()Ljava/util/List;

    move-result-object p2

    .line 856
    :cond_1e
    :goto_1e
    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/StreamConfigUtils;->getDistinctRawStreamConfigs(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->setRawPicCbConfig(Lcom/samsung/android/camera/core2/CamCapability;Ljava/util/List;)V

    return-void
.end method

.method protected releaseMaker()V
    .registers 3

    .line 1281
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->releaseMaker()V

    .line 1282
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1284
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 1286
    :try_start_f
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_94

    .line 1288
    :try_start_14
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 1289
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/AgifNode;->release()V

    .line 1290
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

    .line 1293
    :cond_1e
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    if-eqz v0, :cond_27

    .line 1294
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->release()V

    .line 1295
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    .line 1298
    :cond_27
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    if-eqz v0, :cond_30

    .line 1299
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->release()V

    .line 1300
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    .line 1303
    :cond_30
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    if-eqz v0, :cond_39

    .line 1304
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecHeifNode;->release()V

    .line 1305
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mHeifNode:Lcom/samsung/android/camera/core2/node/SecHeifNode;

    .line 1308
    :cond_39
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    if-eqz v0, :cond_42

    .line 1309
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;->release()V

    .line 1310
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mJpegNode:Lcom/samsung/android/camera/core2/node/jpeg/JpegNodeBase;

    .line 1313
    :cond_42
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    if-eqz v0, :cond_4b

    .line 1314
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->release()V

    .line 1315
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    .line 1318
    :cond_4b
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    if-eqz v0, :cond_54

    .line 1319
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->release()V

    .line 1320
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    .line 1323
    :cond_54
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNode:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

    if-eqz v0, :cond_5d

    .line 1324
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;->release()V

    .line 1325
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceRestoNode:Lcom/samsung/android/camera/core2/node/faceRestoration/FaceRestoNodeBase;

    .line 1328
    :cond_5d
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    if-eqz v0, :cond_66

    .line 1329
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->release()V

    .line 1330
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;
    :try_end_66
    .catchall {:try_start_14 .. :try_end_66} :catchall_8d

    .line 1333
    :cond_66
    :try_start_66
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1337
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewNodeChain:Lcom/samsung/android/camera/core2/node/NodeChain;

    if-eqz v0, :cond_74

    .line 1338
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/NodeChain;->release()V

    .line 1339
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewNodeChain:Lcom/samsung/android/camera/core2/node/NodeChain;

    .line 1343
    :cond_74
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    if-eqz v0, :cond_7d

    .line 1344
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->release()V

    .line 1345
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    .line 1348
    :cond_7d
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    .line 1349
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSaivQRCodeNode:Lcom/samsung/android/camera/core2/node/qrCode/SaivQRCodeNode;

    .line 1350
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceAlignmentNode:Lcom/samsung/android/camera/core2/node/faceAlignment/FaceAlignmentNodeBase;

    .line 1351
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mFaceLandmarkNode:Lcom/samsung/android/camera/core2/node/faceLandmark/FaceLandmarkNodeBase;

    .line 1352
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSceneDetectionNode:Lcom/samsung/android/camera/core2/node/sceneDetection/SceneDetectionNodeBase;
    :try_end_87
    .catchall {:try_start_66 .. :try_end_87} :catchall_94

    .line 1354
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    return-void

    :catchall_8d
    move-exception v0

    .line 1333
    :try_start_8e
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1334
    throw v0
    :try_end_94
    .catchall {:try_start_8e .. :try_end_94} :catchall_94

    :catchall_94
    move-exception v0

    .line 1354
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1355
    throw v0
.end method

.method public declared-synchronized startAgifBurstPictureRepeating(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;Landroid/net/Uri;I)I
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dynamicShotInfo",
            "resultUri",
            "burstFps"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 685
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "startAgifBurstPictureRepeating - %s burstFps %d runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 686
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    const/4 v5, 0x2

    aput-object v3, v2, v5

    const/4 v3, 0x3

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v6, v2, v3

    .line 685
    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 688
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    .line 689
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCapturePhysicalId:I

    const-string v1, "burstFps"

    .line 691
    invoke-static {p3, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v1, "dynamicShotInfo"

    .line 692
    invoke-static {p1, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "resultUri"

    .line 693
    invoke-static {p2, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 695
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 697
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

    const/16 v2, 0x3e8

    div-int/2addr v2, p3

    invoke-virtual {v1, p2, v2}, Lcom/samsung/android/camera/core2/node/AgifNode;->prepareTakePicture(Landroid/net/Uri;I)Z

    move-result p2

    if-eqz p2, :cond_b6

    .line 701
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object p2

    .line 702
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 703
    sget-object v1, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_BURST_SHOT_FPS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 704
    sget-object p3, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_HINT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 705
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_93

    .line 706
    sget-object p3, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCapturePhysicalId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 709
    :cond_93
    invoke-virtual {p2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    .line 710
    sget-object p3, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p0, p3, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object p1

    sget-object p3, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p2, p1, p3, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 712
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->startBurstPictureRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I

    move-result p1

    .line 713
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBurstSequenceIdMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$BURST_MODE;->AGIF:Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$BURST_MODE;

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b4
    .catchall {:try_start_1 .. :try_end_b4} :catchall_be

    .line 714
    monitor-exit p0

    return p1

    .line 698
    :cond_b6
    :try_start_b6
    new-instance p1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string p2, "Agif is capturing"

    invoke-direct {p1, p2}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_be
    .catchall {:try_start_b6 .. :try_end_be} :catchall_be

    :catchall_be
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized startBurstPictureRepeating(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;I)I
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dynamicShotInfo",
            "burstFps"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 737
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "startBurstPictureRepeating - %s burstFps %d runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 738
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const/4 v4, 0x2

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    aput-object v6, v2, v4

    const/4 v4, 0x3

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v6, v2, v4

    .line 737
    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 740
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    .line 741
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCapturePhysicalId:I

    const-string v1, "burstFps"

    .line 743
    invoke-static {p2, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkPositive(ILjava/lang/String;)I

    const-string v1, "dynamicShotInfo"

    .line 744
    invoke-static {p1, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 746
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 748
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object v1

    .line 749
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 750
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_BURST_SHOT_FPS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, v2, p2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 751
    sget-object p2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_HINT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 752
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_83

    .line 753
    sget-object p2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCapturePhysicalId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, p2, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 756
    :cond_83
    invoke-virtual {v1, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    .line 757
    sget-object p2, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p0, p2, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object p1

    sget-object p2, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v1, p1, p2, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 758
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThumbnailCbImageSize:Landroid/util/Size;

    if-eqz p1, :cond_96

    move v3, v5

    :cond_96
    invoke-virtual {v1, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V

    .line 760
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->startBurstPictureRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I

    move-result p1

    .line 761
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBurstSequenceIdMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$BURST_MODE;->NORMAL:Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker$BURST_MODE;

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ac
    .catchall {:try_start_1 .. :try_end_ac} :catchall_ae

    .line 762
    monitor-exit p0

    return p1

    :catchall_ae
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopAgifBurstPictureRepeating()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 781
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopAgifBurstPictureRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 783
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 784
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mAgifNode:Lcom/samsung/android/camera/core2/node/AgifNode;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/AgifNode;->stopPicture()V

    .line 785
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->stopBurstPictureRepeatingInternal()I

    move-result v0
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    monitor-exit p0

    return v0

    :catchall_1d
    move-exception v0

    monitor-exit p0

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

    .line 804
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "stopBurstPictureRepeating"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 806
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 808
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

    .line 885
    :try_start_1
    sget-object v0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->BEAUTY_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takePicture - dynamicShotInfo %s runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const/4 v4, 0x2

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v6, v2, v4

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "dynamicShotInfo"

    .line 887
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 888
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    .line 889
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCapturePhysicalId:I

    .line 890
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 892
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object v1

    .line 894
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_98

    .line 895
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_HINT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsCondition()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 896
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_EXTRA_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 897
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotDeviceInfoAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_82

    .line 898
    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_DEVICE_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsDeviceInfo()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 900
    :cond_82
    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCapturePhysicalId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 901
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result v0

    invoke-static {v0}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsExtraInfoNeedPreviewTarget(I)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    .line 904
    :cond_98
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mBeautyNode:Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/beauty/BeautyNodeBase;->needPictureBeauty()Z

    move-result v0

    if-nez v0, :cond_e4

    iget v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mPictureEncodeFormat:I

    const v2, 0x48454946

    if-eq v0, v2, :cond_e4

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mEffectProcessorNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    .line 906
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->isActivated()Z

    move-result v0

    if-nez v0, :cond_e4

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSelfieCorrectionNode:Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;

    .line 907
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/SecSelfieCorrectionNode;->isActivated()Z

    move-result v0

    if-nez v0, :cond_e4

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mWaterMarkNode:Lcom/samsung/android/camera/core2/node/WaterMarkNode;

    .line 908
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/WaterMarkNode;->isActivated()Z

    move-result v0

    if-nez v0, :cond_e4

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    .line 909
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->isActivated()Z

    move-result v0

    if-eqz v0, :cond_d0

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mSmartScanNode:Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/smartScan/SmartScanNodeBase;->isTextDetected()Z

    move-result v0

    if-eqz v0, :cond_d0

    goto :goto_e4

    .line 912
    :cond_d0
    sget-object v0, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object p1

    sget-object v0, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v1, p1, v0, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 913
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mThumbnailCbImageSize:Landroid/util/Size;

    if-eqz p1, :cond_e0

    move v3, v5

    :cond_e0
    invoke-virtual {v1, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V

    goto :goto_ef

    .line 910
    :cond_e4
    :goto_e4
    sget-object v0, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object p1

    sget-object v0, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v1, p1, v0, v5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V
    :try_end_ef
    .catchall {:try_start_1 .. :try_end_ef} :catchall_104

    .line 917
    :goto_ef
    :try_start_ef
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/BeautyPhotoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/CamDevice;->takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)V
    :try_end_f8
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_ef .. :try_end_f8} :catch_fa
    .catchall {:try_start_ef .. :try_end_f8} :catchall_104

    .line 921
    monitor-exit p0

    return-void

    :catch_fa
    move-exception p1

    .line 919
    :try_start_fb
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v1, "takePicture fail"

    invoke-direct {v0, v1, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_104
    .catchall {:try_start_fb .. :try_end_104} :catchall_104

    :catchall_104
    move-exception p1

    monitor-exit p0

    throw p1
.end method
