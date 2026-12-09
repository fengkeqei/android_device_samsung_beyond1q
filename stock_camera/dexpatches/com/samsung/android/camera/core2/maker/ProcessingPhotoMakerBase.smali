.class public abstract Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;
.super Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;
.source "ProcessingPhotoMakerBase.java"


# static fields
.field private static final PRIVATE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;


# instance fields
.field private final PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

.field protected mBasketCollectorMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/samsung/android/camera/core2/util/BasketCollector;",
            ">;"
        }
    .end annotation
.end field

.field protected final mCurrentPictureProcessLock:Ljava/lang/Object;

.field protected mCurrentPictureProcessSequence:Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence<",
            "Lcom/samsung/android/camera/core2/util/ImageBuffer;",
            ">;"
        }
    .end annotation
.end field

.field protected mCurrentPictureSequenceId:I

.field private final mEffectProcessorNodeCallback:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;

.field protected mFilterID:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mFilterIntensity:I

.field protected mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

.field private final mImmediateProcessCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$ImmediateProcessCallback;

.field protected mIsIPPCapturing:Z

.field protected mIsMotionPhotoPPPEnabled:Z

.field protected mMakerPrivateKeys:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/samsung/android/camera/core2/MakerPrivateKey<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final mPPPStatusCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PPPStatusCallback;

.field private final mPostProcessCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PostProcessCallback;

.field protected mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 98
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "P_PhotoMakerBase"

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PRIVATE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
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

    .line 213
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 100
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessLock:Ljava/lang/Object;

    .line 102
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    .line 107
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeys:Ljava/util/concurrent/ConcurrentHashMap;

    .line 108
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mBasketCollectorMap:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 p1, 0x0

    .line 117
    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    .line 119
    sget-object p1, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->NONE:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    .line 121
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$1;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mEffectProcessorNodeCallback:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;

    .line 128
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$2;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mImmediateProcessCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$ImmediateProcessCallback;

    .line 167
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$3;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$3;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPostProcessCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PostProcessCallback;

    .line 204
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$4;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$4;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPPPStatusCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PPPStatusCallback;

    .line 215
    new-instance p1, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$5;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$5;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDeviceMultiPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;

    .line 420
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$SZjfwpECfKtWVJBcZhOMaF7YyLM;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$SZjfwpECfKtWVJBcZhOMaF7YyLM;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDeviceThumbnailCallback:Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 96
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method protected static checkDynamicShotInfoForProcessingPicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dynamicShotInfo"
        }
    .end annotation

    .line 463
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getProcessingMode()I

    move-result v0

    if-eqz v0, :cond_1c

    .line 465
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsCondition()I

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_1b

    .line 466
    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "DynamicShotInfo is not proper for processingPicture"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    :goto_1b
    return-void

    .line 464
    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "SingleMode is not supported for processingPicture"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected static checkPostProcessorState()V
    .registers 2

    .line 482
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v0

    invoke-interface {v0}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->isPPPInitialized()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 483
    :cond_b
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v1, "PostProcessor is not initialized"

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getLensPositionList(II)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dsMode",
            "dsPicCnt"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x6e

    if-eq p1, v0, :cond_9

    .line 756
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 759
    :cond_9
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/BlockingReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CaptureResult;

    sget-object v0, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->LENS_INFO_CURRENT_INFO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    sget-object v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$oKNKSxFzTbH53JXsIhHWSyapBqs;->INSTANCE:Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$oKNKSxFzTbH53JXsIhHWSyapBqs;

    .line 760
    invoke-virtual {p1, v0}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x4

    new-array v1, v0, [I

    fill-array-data v1, :array_130

    .line 761
    invoke-virtual {p1, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 762
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mLatestRepeatingCaptureResult:Lcom/samsung/android/camera/core2/util/BlockingReference;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/BlockingReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CaptureResult;

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 763
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 765
    new-instance v2, Lcom/samsung/android/camera/core2/container/AIFLensPos;

    const/4 v3, 0x3

    aget v4, p1, v3

    const/4 v5, 0x0

    aget v6, p1, v5

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v7, v1

    invoke-direct {v2, v4, v6, v7}, Lcom/samsung/android/camera/core2/container/AIFLensPos;-><init>(IIF)V

    .line 766
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "moving lensPosition : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", current lensPosition : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const/4 p0, 0x5

    const/4 v1, 0x2

    const/4 v4, 0x1

    const/4 v6, 0x6

    const/16 v7, 0x9

    if-ne p2, v7, :cond_ef

    new-array p2, v7, [Ljava/lang/Integer;

    .line 770
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos1()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, p2, v5

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos1()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, p2, v4

    .line 771
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos2()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, p2, v1

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos2()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v3

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos2()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v0

    .line 772
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos3()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, p0

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos3()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, p2, v6

    const/4 p0, 0x7

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos3()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, p0

    const/16 p0, 0x8

    aget p1, p1, v3

    .line 773
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, p0

    .line 769
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_ef
    new-array p2, v6, [Ljava/lang/Integer;

    .line 777
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos1()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, p2, v5

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos1()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, p2, v4

    .line 778
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos2()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, p2, v1

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos2()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v3

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/container/AIFLensPos;->getPos2()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v0

    aget p1, p1, v3

    .line 779
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, p0

    .line 776
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :array_130
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static synthetic lambda$getEvCompensationList$1(IILjava/lang/Float;)Ljava/lang/Integer;
    .registers 3

    .line 749
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    int-to-float p0, p0

    mul-float/2addr p2, p0

    int-to-float p0, p1

    add-float/2addr p2, p0

    float-to-int p0, p2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getLensPositionList$2([I)Z
    .registers 2

    .line 760
    array-length p0, p0

    const/4 v0, 0x4

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method private setFilterID(Landroid/util/Pair;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1020
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    .line 1021
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setPrivateSettingInternal FILTER_ID = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private setFilterIntensity(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 1025
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterIntensity:I

    .line 1026
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setPrivateSettingInternal FILTER_INTENSITY = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterIntensity:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private setFilterMode(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "modeId"
        }
    .end annotation

    .line 1030
    invoke-static {p1}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->from(I)Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    .line 1031
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setPrivateSettingInternal FILTER_MODE = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1032
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    sget-object v0, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->NONE:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {p1, v0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    .line 1033
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->initialize(Z)V

    goto :goto_37

    .line 1035
    :cond_32
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->deinitialize()V

    :goto_37
    return-void
.end method

.method private takeProcessingPictureInternal(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;Ljava/io/File;)V
    .registers 30
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dynamicShotInfo",
            "postModeFile"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    .line 622
    iget-object v1, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "takeProcessingPictureInternal - dynamicShotInfo %s isPostMode %b runningPhysicalId %s DFovStreamType %s"

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v8, v3, v9

    const/4 v10, 0x1

    if-eqz p2, :cond_14

    move v4, v10

    goto :goto_15

    :cond_14
    move v4, v9

    .line 623
    :goto_15
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v10

    iget-object v4, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mRunningPhysicalId:Ljava/lang/String;

    const/4 v5, 0x2

    aput-object v4, v3, v5

    iget-object v4, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mDFovStreamType:Ljava/lang/Integer;

    const/4 v6, 0x3

    aput-object v4, v3, v6

    .line 622
    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 625
    iget-object v1, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessLock:Ljava/lang/Object;

    monitor-enter v1

    .line 626
    :try_start_2b
    iget-object v2, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessSequence:Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;

    if-eqz v2, :cond_3e

    invoke-interface {v2}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->isInvalid()Z

    move-result v2

    if-nez v2, :cond_36

    goto :goto_3e

    .line 627
    :cond_36
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v2, "previous sequence is not finished"

    invoke-direct {v0, v2}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 629
    :cond_3e
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_2b .. :try_end_3f} :catchall_242

    .line 631
    iget-object v1, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v11

    .line 632
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 634
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsCondition()I

    move-result v13

    .line 635
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsExtraInfo()I

    move-result v14

    .line 636
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->getDsDeviceInfo()J

    move-result-wide v15

    .line 637
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsMode(Ljava/lang/Integer;)I

    move-result v7

    .line 638
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsPicMainCount(Ljava/lang/Integer;)I

    move-result v4

    .line 640
    invoke-static {v7}, Lcom/samsung/android/camera/core2/container/DynamicShotMode;->getDsMode(I)Lcom/samsung/android/camera/core2/container/DynamicShotMode;

    move-result-object v3

    .line 641
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/DynamicShotMode;->getNeedSeparatedCompCapture()Z

    move-result v17

    .line 642
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/container/DynamicShotMode;->getNeedRawCapture()Z

    move-result v2

    .line 643
    invoke-static {v14}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsExtraInfoNeedPreviewTarget(I)Z

    move-result v1

    .line 644
    iget-object v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v10, "takeProcessingPictureInternal - needRawCapture %b, needSeparatedCompCapture %b, needPreviewTarget %b"

    new-array v6, v6, [Ljava/lang/Object;

    .line 645
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    aput-object v20, v6, v9

    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    const/16 v19, 0x1

    aput-object v20, v6, v19

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    const/16 v18, 0x2

    aput-object v20, v6, v18

    .line 644
    invoke-static {v5, v10, v6}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 647
    invoke-static {v13, v14}, Lcom/samsung/android/camera/core2/PublicMetadata;->isDsProcessingMode(II)Z

    move-result v5

    if-eqz v5, :cond_23a

    .line 651
    iget-object v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mRunningPhysicalId:Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v5

    .line 652
    invoke-virtual {v11}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 651
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCapturePhysicalId:I

    .line 654
    sget-object v5, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v0, v5, v8}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object v10

    .line 656
    iget-object v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFirstCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    .line 657
    sget-object v6, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;->THIRD:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    if-ne v10, v6, :cond_c9

    .line 658
    iget-object v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThirdCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    goto :goto_d3

    .line 659
    :cond_c9
    sget-object v6, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;->SECOND:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    if-ne v10, v6, :cond_d3

    .line 660
    iget-object v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mSecondCompPicCbImgSizeConfig:Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;->getSize()Landroid/util/Size;

    move-result-object v5

    .line 663
    :cond_d3
    :goto_d3
    new-instance v6, Lcom/samsung/android/camera/core2/processor/ProcessRequestImpl$Sequence;

    iget v9, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureEncodeFormat:I

    move/from16 v20, v7

    iget-object v7, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeys:Ljava/util/concurrent/ConcurrentHashMap;

    move/from16 v21, v1

    iget-object v1, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureDepthCbImageSize:Landroid/util/Size;

    move-object/from16 v22, v12

    move/from16 v12, v21

    if-eqz v1, :cond_e8

    const/16 v21, 0x1

    goto :goto_ea

    :cond_e8
    const/16 v21, 0x0

    :goto_ea
    move-object v1, v6

    move/from16 v23, v2

    move v2, v9

    move-object v9, v3

    move-object v3, v5

    move v5, v4

    move-object/from16 v4, p2

    move-object/from16 v24, v10

    move v10, v5

    move-object/from16 v5, p1

    move/from16 v25, v12

    move-object v12, v6

    move-object v6, v7

    move-object/from16 v26, v9

    move/from16 v9, v20

    move/from16 v7, v21

    invoke-direct/range {v1 .. v7}, Lcom/samsung/android/camera/core2/processor/ProcessRequestImpl$Sequence;-><init>(ILandroid/util/Size;Ljava/io/File;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;Ljava/util/Map;Z)V

    .line 666
    invoke-virtual {v0, v12}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->initializeSequence(Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;)V

    .line 669
    invoke-interface {v12}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getProcessType()Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;

    move-result-object v1

    sget-object v2, Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;->POST_PROCESS:Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;

    if-ne v1, v2, :cond_126

    if-eqz v17, :cond_126

    add-int/lit8 v13, v13, 0x1

    .line 671
    iget-object v1, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "takeProcessingPictureInternal dsCondition increasing - 0x%X"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v1, v2, v4}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 675
    :cond_126
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    move-result-object v1

    .line 676
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_HINT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 677
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_EXTRA_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 678
    invoke-virtual {v11}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotDeviceInfoAvailable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_14f

    .line 679
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_DYNAMIC_SHOT_DEVICE_INFO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 681
    :cond_14f
    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->CONTROL_CAPTURE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v3, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCapturePhysicalId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 683
    invoke-virtual {v0, v11, v9}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getEvCompensationList(Lcom/samsung/android/camera/core2/CamCapability;I)Ljava/util/List;

    move-result-object v2

    .line 684
    invoke-direct {v0, v9, v10}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getLensPositionList(II)Ljava/util/List;

    move-result-object v3

    .line 686
    new-instance v4, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;

    invoke-direct {v4, v8}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;-><init>(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V

    .line 687
    sget-object v5, Lcom/samsung/android/camera/core2/container/DynamicShotMode;->SINGLE:Lcom/samsung/android/camera/core2/container/DynamicShotMode;

    move-object/from16 v6, v26

    if-ne v5, v6, :cond_177

    iget-boolean v5, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mNeedFusionHighres:Z

    if-eqz v5, :cond_177

    const v5, 0xd40001

    .line 688
    invoke-virtual {v4, v5}, Lcom/samsung/android/camera/core2/container/DynamicShotInfo;->setDsCondition(I)V

    :cond_177
    const/4 v5, 0x0

    :goto_178
    if-ge v5, v10, :cond_21c

    .line 692
    sget-object v6, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v0, v6, v4, v5}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;I)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object v6

    .line 693
    sget-object v7, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->RAW:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v0, v7, v4, v5}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getPicType(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Lcom/samsung/android/camera/core2/container/DynamicShotInfo;I)Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object v7

    .line 695
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1a7

    .line 696
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_19d

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    goto :goto_19e

    :cond_19d
    const/4 v8, 0x0

    .line 697
    :goto_19e
    sget-object v9, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v9, v8}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 700
    :cond_1a7
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1c3

    .line 701
    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v1, v8, v11}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 702
    sget-object v8, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->LENS_FOCUS_LENS_POS_STALL:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v1, v8, v11}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->put(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_1c4

    :cond_1c3
    const/4 v9, 0x0

    .line 705
    :goto_1c4
    invoke-interface {v12}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getProcessType()Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;

    move-result-object v8

    sget-object v11, Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;->POST_PROCESS:Lcom/samsung/android/camera/core2/processor/ProcessRequest$ProcessType;

    if-ne v8, v11, :cond_1f0

    if-nez v5, :cond_1f0

    move/from16 v8, v25

    .line 706
    invoke-virtual {v1, v8}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    .line 707
    sget-object v11, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    move-object/from16 v13, v24

    const/4 v14, 0x1

    invoke-virtual {v1, v13, v11, v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 708
    invoke-virtual {v1, v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V

    if-eqz v17, :cond_1ed

    .line 711
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object v11

    move-object/from16 v15, v22

    invoke-interface {v15, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 712
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->clearStreamOption()V

    goto :goto_1f7

    :cond_1ed
    move-object/from16 v15, v22

    goto :goto_1f7

    :cond_1f0
    move-object/from16 v15, v22

    move-object/from16 v13, v24

    move/from16 v8, v25

    const/4 v14, 0x1

    .line 716
    :goto_1f7
    invoke-virtual {v1, v8}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPreview(Z)V

    # aosp-port: every dynamic-shot option needs a picture target.  Only the
    # POST_PROCESS branch used to request FIRST_COMP, so the other four
    # options were empty and addTarget/submit failed (or the multi-picture
    # callback never completed and nothing was saved).
    sget-object v11, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    const/4 v14, 0x1

    invoke-virtual {v1, v13, v11, v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    # aosp-port: thumbnail must be requested on every option as well, otherwise
    # the maker reports hasThumbnailImage=false and the multi-picture sequence
    # never completes (nothing is saved).
    invoke-virtual {v1, v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setThumbnail(Z)V

    .line 717
    sget-object v11, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->UN_COMP:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    move/from16 v9, v23

    # aosp-port: the uncompressed snapshot stream was trimmed from the maker
    # configs (CHI four-stream budget), so requesting FIRST_UN_COMP pushed the
    # capture down takeMultiPicture, whose whitelist set is empty and then
    # dropped every surface.  Do not request it.
    const/4 v14, 0x0

    invoke-virtual {v1, v6, v11, v14}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 718
    sget-object v6, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;->RAW:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    invoke-virtual {v1, v7, v6, v9}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->setPictureRequestOption(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;Z)V

    .line 720
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    move-result-object v6

    invoke-interface {v15, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 721
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;->clearStreamOption()V

    add-int/lit8 v5, v5, 0x1

    move/from16 v25, v8

    move-object/from16 v24, v13

    move-object/from16 v22, v15

    goto/16 :goto_178

    :cond_21c
    move-object/from16 v15, v22

    .line 725
    :try_start_21e
    iget-object v1, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_221
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_21e .. :try_end_221} :catch_230

    .line 726
    :try_start_221
    iget-object v2, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v2, v15}, Lcom/samsung/android/camera/core2/CamDevice;->takeMultiPicture(Ljava/util/List;)I

    move-result v2

    iput v2, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureSequenceId:I

    .line 727
    iput-object v12, v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessSequence:Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;

    .line 728
    monitor-exit v1

    return-void

    :catchall_22d
    move-exception v0

    monitor-exit v1
    :try_end_22f
    .catchall {:try_start_221 .. :try_end_22f} :catchall_22d

    :try_start_22f
    throw v0
    :try_end_230
    .catch Lcom/samsung/android/camera/core2/exception/CamDeviceException; {:try_start_22f .. :try_end_230} :catch_230

    :catch_230
    move-exception v0

    .line 730
    new-instance v1, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string/jumbo v2, "takeProcessingPictureInternal fail"

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 648
    :cond_23a
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    const-string v1, "dynamicShotConditionForMultiPicture is invalid - wrong shot mode"

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_242
    move-exception v0

    .line 629
    :try_start_243
    monitor-exit v1
    :try_end_244
    .catchall {:try_start_243 .. :try_end_244} :catchall_242

    throw v0
.end method


# virtual methods
.method public bridge synthetic addMainPreviewSurface(Landroid/view/Surface;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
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

    .line 96
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->addMainPreviewSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public bridge synthetic connectCamDevice(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;Lcom/samsung/android/camera/core2/callback/MakerStateCallback;Landroid/os/Handler;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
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

    .line 96
    invoke-super {p0, p1, p2, p3, p4}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->connectCamDevice(Lcom/samsung/android/camera/core2/CamDevice;Lcom/samsung/android/camera/core2/container/DeviceConfiguration;Lcom/samsung/android/camera/core2/callback/MakerStateCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public bridge synthetic disconnectCamDevice()V
    .registers 1

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->disconnectCamDevice()V

    return-void
.end method

.method public bridge synthetic dumpLatestRepeatingCaptureResult()V
    .registers 1

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->dumpLatestRepeatingCaptureResult()V

    return-void
.end method

.method protected getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;
    .registers 2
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

    .line 884
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_a

    .line 885
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    .line 887
    :cond_a
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method protected getDsExtraInfo(Landroid/hardware/camera2/CaptureResult;)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 918
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getDsExtraInfo(Landroid/hardware/camera2/CaptureResult;)I

    move-result p1

    .line 920
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    sget-object v1, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->NONE:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    if-eqz p0, :cond_19

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz p0, :cond_19

    const/high16 p0, 0x100000

    or-int/2addr p1, p0

    :cond_19
    return p1
.end method

.method protected getEvCompensationList(Lcom/samsung/android/camera/core2/CamCapability;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camCapability",
            "dsMode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/camera/core2/CamCapability;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 736
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 738
    invoke-static {p2}, Lcom/samsung/android/camera/core2/PublicMetadata;->isMfHdrDsMode(I)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 739
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungControlMfHdrEvCompensationList()[F

    move-result-object p2

    invoke-static {p2}, Lcom/google/common/primitives/Floats;->asList([F)Ljava/util/List;

    move-result-object v0

    goto :goto_22

    .line 740
    :cond_14
    invoke-static {p2}, Lcom/samsung/android/camera/core2/PublicMetadata;->isLlHdrDsMode(I)Z

    move-result p2

    if-eqz p2, :cond_22

    .line 741
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungControlLlHdrEvCompensationList()[F

    move-result-object p2

    invoke-static {p2}, Lcom/google/common/primitives/Floats;->asList([F)Ljava/util/List;

    move-result-object v0

    .line 744
    :cond_22
    :goto_22
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamCapability;->getControlAeCompensationStepReciprocal()I

    move-result p1

    .line 745
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, p2}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    const/4 p2, 0x0

    .line 746
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 748
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$efTxklcH_o7bEI4ERLF--7f2dQs;

    invoke-direct {v0, p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$efTxklcH_o7bEI4ERLF--7f2dQs;-><init>(II)V

    .line 749
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 750
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public bridge synthetic getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;
    .registers 1

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getFirstPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getLatestRepeatingCaptureResult()Landroid/hardware/camera2/CaptureResult;
    .registers 1

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getLatestRepeatingCaptureResult()Landroid/hardware/camera2/CaptureResult;

    move-result-object p0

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

    .line 850
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_3f

    .line 851
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerPrivateKeyGetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    .line 852
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_MOTION_PHOTO_PPP:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$jCIDYOCLNmqkSUYohmcozNFnEzk;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$jCIDYOCLNmqkSUYohmcozNFnEzk;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 853
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FILTER_ID:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$W9cksHeJjPNSmzRt-YtaHtKGU4I;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$W9cksHeJjPNSmzRt-YtaHtKGU4I;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 854
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FILTER_INTENSITY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$Gnrf6Vx6A8ZnevbET6VUTpJ8d9U;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$Gnrf6Vx6A8ZnevbET6VUTpJ8d9U;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 855
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FILTER_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$1cNwd8yRXQwuklBBzutjZQl3vO4;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$1cNwd8yRXQwuklBBzutjZQl3vO4;-><init>(Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 857
    :cond_3f
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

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

    .line 867
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_3a

    .line 868
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerPrivateKeySetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    .line 869
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_MOTION_PHOTO_PPP:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$gayW513PWaARQT98lvj_oSCF9ho;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$gayW513PWaARQT98lvj_oSCF9ho;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 870
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FILTER_ID:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$VAN5H4pDl20MWd6Ns9Y4TKQB3bU;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$VAN5H4pDl20MWd6Ns9Y4TKQB3bU;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 871
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FILTER_INTENSITY:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$7Rw1Kmle7MJ1cCo7u8zAtI8WT7s;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$7Rw1Kmle7MJ1cCo7u8zAtI8WT7s;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->FILTER_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$56tfuZGeirvPpSuz4i1O5piznH4;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$ProcessingPhotoMakerBase$56tfuZGeirvPpSuz4i1O5piznH4;-><init>(Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 874
    :cond_3a
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public bridge synthetic getMakerType()I
    .registers 1

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getMakerType()I

    move-result p0

    return p0
.end method

.method public getNumberOfPostProcessorSequenceStacked()I
    .registers 1

    .line 837
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 838
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object p0

    invoke-interface {p0}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->getNumberOfPostProcessorSequenceStacked()I

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "key"
        }
    .end annotation

    .line 96
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getPublicSetting(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;
    .registers 1

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->getSecondPicCbImgSizeConfig()Lcom/samsung/android/camera/core2/container/PicCbImgSizeConfig;

    move-result-object p0

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 6

    .line 959
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PRIVATE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "initializeProcessingPhotoMaker E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 960
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 961
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    .line 963
    :try_start_12
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_40

    .line 964
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mContext:Landroid/content/Context;

    invoke-interface {v2, v1, v3}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->initialize(Lcom/samsung/android/camera/core2/CamCapability;Landroid/content/Context;)V

    .line 965
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mImmediateProcessCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$ImmediateProcessCallback;

    invoke-interface {v2, v3}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->setImmediateProcessCallback(Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$ImmediateProcessCallback;)V

    .line 966
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPostProcessCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PostProcessCallback;

    invoke-interface {v2, v3}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->setPostProcessCallback(Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PostProcessCallback;)V

    .line 967
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPPPStatusCallback:Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PPPStatusCallback;

    invoke-interface {v2, v3}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->setPPPStatusCallback(Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$PPPStatusCallback;)V

    .line 970
    :cond_40
    new-instance v2, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mEffectProcessorNodeCallback:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mContext:Landroid/content/Context;

    invoke-direct {v2, v1, v3, v4}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;-><init>(Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$NodeCallback;Landroid/content/Context;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    const/4 v1, 0x0

    .line 973
    iput-boolean v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mIsMotionPhotoPPPEnabled:Z
    :try_end_4e
    .catchall {:try_start_12 .. :try_end_4e} :catchall_59

    .line 975
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    const-string p0, "initializeProcessingPhotoMaker X"

    .line 977
    invoke-static {v0, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_59
    move-exception v0

    .line 975
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 976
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

    .line 829
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProcessSequence : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeyGetterExecutionMap$3$ProcessingPhotoMakerBase()Ljava/lang/Object;
    .registers 1

    .line 852
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mIsMotionPhotoPPPEnabled:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeyGetterExecutionMap$4$ProcessingPhotoMakerBase()Ljava/lang/Object;
    .registers 1

    .line 853
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeyGetterExecutionMap$5$ProcessingPhotoMakerBase()Ljava/lang/Object;
    .registers 1

    .line 854
    iget p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterIntensity:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$6$ProcessingPhotoMakerBase(Ljava/lang/Object;)V
    .registers 2

    .line 869
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mIsMotionPhotoPPPEnabled:Z

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$7$ProcessingPhotoMakerBase(Ljava/lang/Object;)V
    .registers 2

    .line 870
    check-cast p1, Landroid/util/Pair;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->setFilterID(Landroid/util/Pair;)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$8$ProcessingPhotoMakerBase(Ljava/lang/Object;)V
    .registers 2

    .line 871
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->setFilterIntensity(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$9$ProcessingPhotoMakerBase(Ljava/lang/Object;)V
    .registers 2

    .line 872
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->setFilterMode(I)V

    return-void
.end method

.method public synthetic lambda$new$0$ProcessingPhotoMakerBase(Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 9

    .line 422
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    .line 424
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v0, :cond_6f

    .line 423
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->getImageInfo()Lcom/samsung/android/camera/core2/util/ImageInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getCaptureResult()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v0

    .line 424
    sget-object v3, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->CONTROL_DYNAMIC_SHOT_EXTRA_INFO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v0, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-static {v3}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 425
    sget-object v4, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->CONTROL_DYNAMIC_SHOT_HINT:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v0, v4}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-static {v4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 426
    sget-object v5, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->CONTROL_CAPTURE_HINT:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v0, v5}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 427
    invoke-static {v4, v3}, Lcom/samsung/android/camera/core2/PublicMetadata;->isDsProcessingMode(II)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    move v1, v3

    .line 430
    :cond_6f
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    .line 431
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MultiPictureCallback onThumbnailTaken :filterID = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", filterMode = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    if-eqz v0, :cond_e7

    .line 432
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v2, :cond_e7

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    sget-object v3, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->NONE:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e7

    .line 433
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    if-eqz v2, :cond_e7

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->isActivated()Z

    move-result v2

    if-eqz v2, :cond_e7

    .line 434
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v3, "MultiPictureCallback onThumbnailTaken filterEffectProcessorNode E"

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 435
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    invoke-virtual {v2, p2}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->reconfigure(Lcom/samsung/android/camera/core2/CamCapability;)V

    .line 436
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    invoke-virtual {p2, v2}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->setEffectMode(Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;)V

    .line 437
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterIntensity:I

    invoke-virtual {p2, v2, v0, v3}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->setEffectFilter(Ljava/lang/String;Ljava/lang/String;I)V

    .line 438
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    iget-object p2, p2, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->INPUTPORT_PICTURE:Lcom/samsung/android/camera/core2/node/Node$InputPort;

    new-instance v0, Lcom/samsung/android/camera/core2/ExtraBundle;

    invoke-direct {v0}, Lcom/samsung/android/camera/core2/ExtraBundle;-><init>()V

    invoke-static {p2, p1, v0}, Lcom/samsung/android/camera/core2/node/Node;->set(Lcom/samsung/android/camera/core2/node/Node$InputPort;Ljava/lang/Object;Lcom/samsung/android/camera/core2/ExtraBundle;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/util/ImageBuffer;

    .line 439
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "MultiPictureCallback onThumbnailTaken filterEffectProcessorNode X"

    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    :cond_e7
    if-eqz v1, :cond_f3

    .line 443
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailCallback:Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p2, v0, p1, p0}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$ThumbnailCallbackHelper;->onDraftThumbnailTaken(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/CamDevice;)V

    goto :goto_fc

    .line 445
    :cond_f3
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailCallback:Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p2, v0, p1, p0}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$ThumbnailCallbackHelper;->onThumbnailTaken(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/CamDevice;)V

    :goto_fc
    return-void
.end method

.method protected onCamDeviceClosed()V
    .registers 7

    .line 933
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PRIVATE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "onCamDeviceClosed"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 935
    iput-boolean v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mIsIPPCapturing:Z

    .line 937
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_44

    .line 939
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessLock:Ljava/lang/Object;

    monitor-enter v1

    .line 940
    :try_start_1d
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCurrentPictureProcessSequence:Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;

    .line 941
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_41

    if-eqz v2, :cond_44

    .line 944
    sget-object v1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const-string v3, "%s : getting onCamDeviceClosed while process sequence is on going"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    .line 945
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;

    move-result-object p0

    aput-object p0, v5, v0

    invoke-static {v1, v3, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 944
    invoke-interface {v2, v4, p0}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->errorRequest(ILjava/lang/String;)Lcom/samsung/android/camera/core2/processor/ProcessRequest;

    move-result-object p0

    if-eqz p0, :cond_44

    .line 947
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->process(Lcom/samsung/android/camera/core2/processor/ProcessRequest;)V

    goto :goto_44

    :catchall_41
    move-exception p0

    .line 941
    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    throw p0

    :cond_44
    :goto_44
    return-void
.end method

.method protected onCamDeviceConnected()V
    .registers 2

    .line 928
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDeviceMultiPictureCallback:Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;

    invoke-virtual {v0, p0}, Lcom/samsung/android/camera/core2/CamDevice;->setPictureDepthCallback(Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;)V

    return-void
.end method

.method protected processWithBasketCollector(Lcom/samsung/android/camera/core2/util/BasketCollector;Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/CamCapability;)Z
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "basketCollector",
            "sequence",
            "imageBuffer",
            "camCapability"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/camera/core2/util/BasketCollector;",
            "Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence<",
            "Lcom/samsung/android/camera/core2/util/ImageBuffer;",
            ">;",
            "Lcom/samsung/android/camera/core2/util/ImageBuffer;",
            "Lcom/samsung/android/camera/core2/CamCapability;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 513
    :cond_4
    invoke-virtual {p1, p3}, Lcom/samsung/android/camera/core2/util/BasketCollector;->collect(Lcom/samsung/android/camera/core2/util/ImageBuffer;)Ljava/util/Map;

    move-result-object p3

    const/4 v1, 0x1

    if-nez p3, :cond_13

    .line 515
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p1, "processWithBasketCollector - bufferMap is null"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return v1

    .line 519
    :cond_13
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1b
    :goto_1b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 520
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/camera/core2/util/ImageBuffer;

    .line 521
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_70

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/camera/core2/util/BasketCollector$Item;

    .line 522
    sget-object v5, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase$6;->$SwitchMap$com$samsung$android$camera$core2$util$ImgFormat:[I

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/util/BasketCollector$Item;->getFormat()Lcom/samsung/android/camera/core2/util/ImgFormat;

    move-result-object v6

    invoke-virtual {v6}, Lcom/samsung/android/camera/core2/util/ImgFormat;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x2

    if-eq v5, v6, :cond_66

    const/4 v6, 0x5

    if-eq v5, v6, :cond_5c

    goto :goto_3d

    .line 524
    :cond_5c
    sget-object v5, Lcom/samsung/android/camera/core2/ExtraBundle;->MULTI_PICTURE_DATA_TOF_DEPTH:Lcom/samsung/android/camera/core2/ExtraBundle$Key;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/util/BasketCollector$Item;->getData()Lcom/samsung/android/camera/core2/util/ImageBuffer;

    move-result-object v4

    invoke-interface {p2, v5, v4}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->set(Lcom/samsung/android/camera/core2/ExtraBundle$Key;Ljava/lang/Object;)V

    goto :goto_3d

    .line 527
    :cond_66
    sget-object v5, Lcom/samsung/android/camera/core2/ExtraBundle;->MULTI_PICTURE_DATA_CONFIDENCE:Lcom/samsung/android/camera/core2/ExtraBundle$Key;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/util/BasketCollector$Item;->getData()Lcom/samsung/android/camera/core2/util/ImageBuffer;

    move-result-object v4

    invoke-interface {p2, v5, v4}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->set(Lcom/samsung/android/camera/core2/ExtraBundle$Key;Ljava/lang/Object;)V

    goto :goto_3d

    .line 531
    :cond_70
    sget-object v2, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Usage;->RESOURCE_IMAGE:Lcom/samsung/android/camera/core2/processor/ProcessRequest$Usage;

    invoke-interface {p2, v2, v3, p4}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->nextRequest(Lcom/samsung/android/camera/core2/processor/ProcessRequest$Usage;Ljava/lang/Object;Lcom/samsung/android/camera/core2/CamCapability;)Lcom/samsung/android/camera/core2/processor/ProcessRequest;

    move-result-object v2

    if-nez v2, :cond_8f

    .line 533
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v3, "MultiPictureCallback onPictureTaken - nextRequest is null"

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 534
    invoke-interface {p2}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->isError()Z

    move-result v2

    if-nez v2, :cond_96

    .line 535
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureCallback:Lcom/samsung/android/camera/core2/callback/PictureCallback;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {v2, v3, v0, v4}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PictureCallbackHelper;->onError(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;ILcom/samsung/android/camera/core2/CamDevice;)V

    goto :goto_96

    .line 538
    :cond_8f
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->process(Lcom/samsung/android/camera/core2/processor/ProcessRequest;)V

    .line 541
    :cond_96
    :goto_96
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mBasketCollectorMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/camera/core2/util/BasketCollector;

    if-eqz v2, :cond_1b

    .line 542
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/util/BasketCollector;->isDone()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 543
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/BasketCollector;->release()V

    .line 544
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mBasketCollectorMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Lcom/samsung/android/camera/core2/processor/ProcessRequest$Sequence;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1b

    :cond_c0
    return v1
.end method

.method protected releaseMaker()V
    .registers 4

    .line 992
    sget-object v0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PRIVATE_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 993
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 995
    :try_start_c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeys:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_13

    .line 996
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 999
    :cond_13
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_32

    .line 1000
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v1

    invoke-interface {v1, v2}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->setImmediateProcessCallback(Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface$ImmediateProcessCallback;)V

    .line 1001
    invoke-static {}, Lcom/samsung/android/camera/core2/processor/manager/PictureProcessorManager;->getInstance()Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;

    move-result-object v1

    invoke-interface {v1}, Lcom/samsung/android/camera/core2/processor/manager/ProcessorManagerInterface;->deinitialize()V

    .line 1004
    :cond_32
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    if-eqz v1, :cond_3b

    .line 1005
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;->release()V

    .line 1006
    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mThumbnailFilterEffectNode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode;

    :cond_3b
    const/4 v1, 0x0

    .line 1009
    iput-boolean v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mIsIPPCapturing:Z

    .line 1010
    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterID:Landroid/util/Pair;

    .line 1011
    sget-object v1, Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;->NONE:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mFilterMode:Lcom/samsung/android/camera/core2/node/SecEffectProcessorNode$EffectMode;
    :try_end_44
    .catchall {:try_start_c .. :try_end_44} :catchall_52

    .line 1013
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1015
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->releaseMaker()V

    const-string p0, "releaseMaker X"

    .line 1016
    invoke-static {v0, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_52
    move-exception v0

    .line 1013
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mPictureProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 1014
    throw v0
.end method

.method public bridge synthetic restartPreviewRepeating()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->restartPreviewRepeating()I

    move-result p0

    return p0
.end method

.method protected sendPictureData(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "TAG",
            "pictureCallback",
            "data",
            "extraBundle"
        }
    .end annotation

    .line 798
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungFeatureDynamicShotInfoAvailable()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_56

    .line 800
    :try_start_11
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->getImageInfo()Lcom/samsung/android/camera/core2/util/ImageInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getCaptureResult()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v0

    sget-object v2, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->CONTROL_DYNAMIC_SHOT_HINT:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {v0}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsMode(Ljava/lang/Integer;)I

    move-result v0
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_25} :catch_4c

    .line 803
    :try_start_25
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/util/ImageBuffer;->getImageInfo()Lcom/samsung/android/camera/core2/util/ImageInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/util/ImageInfo;->getCaptureResult()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v2

    sget-object v3, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->CONTROL_DYNAMIC_SHOT_EXTRA_INFO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureResult;->get(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    .line 804
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 802
    invoke-static {v2}, Lcom/samsung/android/camera/core2/PublicMetadata;->getDsExtraInfoProcessingMode(I)I

    move-result v1
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_4b} :catch_4d

    goto :goto_52

    :catch_4c
    move v0, v1

    :catch_4d
    const-string v2, "CONTROL_DYNAMIC_SHOT_HINT is unsupported"

    .line 806
    invoke-static {p1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->w(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    :goto_52
    move v4, v1

    move v1, v0

    move v0, v4

    goto :goto_57

    :cond_56
    move v0, v1

    :goto_57
    if-nez v1, :cond_62

    if-eqz v0, :cond_5c

    goto :goto_62

    .line 812
    :cond_5c
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p1, p2, p3, p4, p0}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PictureCallbackHelper;->onPictureTaken(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;Lcom/samsung/android/camera/core2/CamDevice;)V

    goto :goto_67

    .line 810
    :cond_62
    :goto_62
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-static {p1, p2, p3, p4, p0}, Lcom/samsung/android/camera/core2/callbackutil/CallbackHelper$PictureCallbackHelper;->onProcessingPictureTaken(Lcom/samsung/android/camera/core2/util/CLog$Tag;Lcom/samsung/android/camera/core2/callback/PictureCallback;Lcom/samsung/android/camera/core2/util/ImageBuffer;Lcom/samsung/android/camera/core2/ExtraBundle;Lcom/samsung/android/camera/core2/CamDevice;)V

    :goto_67
    return-void
.end method

.method public bridge synthetic setAePreCaptureTrigger(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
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

    .line 96
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setAePreCaptureTrigger(I)V

    return-void
.end method

.method public bridge synthetic setAfAndAePreCaptureTrigger(II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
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

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setAfAndAePreCaptureTrigger(II)V

    return-void
.end method

.method public bridge synthetic setMainPreviewCallback(Lcom/samsung/android/camera/core2/callback/PreviewCallback;Landroid/os/Handler;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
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

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setMainPreviewCallback(Lcom/samsung/android/camera/core2/callback/PreviewCallback;Landroid/os/Handler;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic setPictureCallback(Lcom/samsung/android/camera/core2/callback/PictureCallback;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setPictureCallback(Lcom/samsung/android/camera/core2/callback/PictureCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public bridge synthetic setPrivateCommand(Lcom/samsung/android/camera/core2/MakerPrivateCommand;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "privateCommand"
        }
    .end annotation

    .line 96
    invoke-super {p0, p1}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setPrivateCommand(Lcom/samsung/android/camera/core2/MakerPrivateCommand;)I

    move-result p0

    return p0
.end method

.method protected setPrivateSettingInternal(Lcom/samsung/android/camera/core2/MakerPrivateKey;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "privateKey",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/samsung/android/camera/core2/MakerPrivateKey<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 909
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mMakerPrivateKeys:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 910
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setPrivateSettingInternal(Lcom/samsung/android/camera/core2/MakerPrivateKey;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic setRawPictureCallback(Lcom/samsung/android/camera/core2/callback/RawPictureCallback;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setRawPictureCallback(Lcom/samsung/android/camera/core2/callback/RawPictureCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public bridge synthetic setSubPreviewCallback(Lcom/samsung/android/camera/core2/callback/PreviewCallback;Landroid/os/Handler;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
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

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setSubPreviewCallback(Lcom/samsung/android/camera/core2/callback/PreviewCallback;Landroid/os/Handler;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic setThumbnailCallback(Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "callback",
            "handler"
        }
    .end annotation

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setThumbnailCallback(Lcom/samsung/android/camera/core2/callback/ThumbnailCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public bridge synthetic setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "key",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 96
    invoke-super {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic startPreviewRepeating()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->startPreviewRepeating()I

    move-result p0

    return p0
.end method

.method public bridge synthetic stopRepeating()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 96
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/PhotoMakerBase;->stopRepeating()V

    return-void
.end method

.method public declared-synchronized takePostProcessingPicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dynamicShotInfo",
            "resultFile"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    monitor-enter p0

    .line 588
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takePostProcessingPicture - dynamicShotInfo %s runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mRunningPhysicalId:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_39

    :try_start_19
    const-string v0, "resultFile"

    .line 591
    invoke-static {p2, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 592
    invoke-static {p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->checkDynamicShotInfoForProcessingPicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_21} :catch_32
    .catchall {:try_start_19 .. :try_end_21} :catchall_39

    .line 596
    :try_start_21
    invoke-static {}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->checkPostProcessorState()V

    .line 598
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    .line 600
    # aosp-port: vendor keeps overriding dsMode to LLHDR_MERGE_LZT and the
    # merge node never produces the main picture.  AutoBeautyPhotoMaker takes
    # the plain single capture path instead; other makers keep the original.
    instance-of v0, p0, Lcom/samsung/android/camera/core2/maker/AutoBeautyPhotoMaker;

    if-eqz v0, :aosp_pp_original

    move-object v1, p0

    check-cast v1, Lcom/samsung/android/camera/core2/maker/AutoBeautyPhotoMaker;

    invoke-virtual {v1, p1}, Lcom/samsung/android/camera/core2/maker/AutoBeautyPhotoMaker;->takePicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V

    goto :aosp_pp_exit

    :aosp_pp_original
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->takeProcessingPictureInternal(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;Ljava/io/File;)V

    :aosp_pp_exit
    :try_end_30
    .catchall {:try_start_21 .. :try_end_30} :catchall_39

    .line 601
    monitor-exit p0

    return-void

    :catch_32
    move-exception p1

    .line 594
    :try_start_33
    new-instance p2, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    invoke-direct {p2, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_39
    .catchall {:try_start_33 .. :try_end_39} :catchall_39

    :catchall_39
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized takeProcessingPicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V
    .registers 8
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

    .line 562
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->PROCESSING_PHOTO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takeProcessingPicture - dynamicShotInfo %s runningPhysicalId %s DFovStreamType %s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mRunningPhysicalId:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mDFovStreamType:Ljava/lang/Integer;

    aput-object v5, v2, v3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_34

    .line 565
    :try_start_19
    invoke-static {p1}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->checkDynamicShotInfoForProcessingPicture(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;)V
    :try_end_1c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_1c} :catch_2d
    .catchall {:try_start_19 .. :try_end_1c} :catchall_34

    .line 570
    :try_start_1c
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->getCamDeviceSessionState()Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->CONNECTED:Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    invoke-virtual {v0, v1}, Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;->checkState(Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;)Lcom/samsung/android/camera/core2/maker/MakerUtils$CamDeviceSessionState;

    const/4 v0, 0x0

    .line 572
    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->takeProcessingPictureInternal(Lcom/samsung/android/camera/core2/container/DynamicShotInfo;Ljava/io/File;)V

    .line 573
    iput-boolean v4, p0, Lcom/samsung/android/camera/core2/maker/ProcessingPhotoMakerBase;->mIsIPPCapturing:Z
    :try_end_2b
    .catchall {:try_start_1c .. :try_end_2b} :catchall_34

    .line 574
    monitor-exit p0

    return-void

    :catch_2d
    move-exception p1

    .line 567
    :try_start_2e
    new-instance v0, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;

    invoke-direct {v0, p1}, Lcom/samsung/android/camera/core2/exception/InvalidOperationException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_34
    .catchall {:try_start_2e .. :try_end_34} :catchall_34

    :catchall_34
    move-exception p1

    monitor-exit p0

    throw p1
.end method
