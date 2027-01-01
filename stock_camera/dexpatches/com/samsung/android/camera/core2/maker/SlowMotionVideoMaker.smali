.class Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;
.super Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMakerBase;
.source "SlowMotionVideoMaker.java"


# static fields
.field private static final SLOW_MOTION_VIDEO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;


# instance fields
.field private mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

.field private mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

.field private final mEventDetectNodeCallback:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase$NodeCallback;

.field private final mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

.field private mSlowMotionBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 81
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-class v1, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->SLOW_MOTION_VIDEO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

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

    .line 143
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMakerBase;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 98
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker$1;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker$1;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNodeCallback:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase$NodeCallback;

    .line 120
    new-instance p1, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker$2;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker$2;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    const/16 p1, 0x23

    .line 146
    iput p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMainPreviewCbImageFormat:I

    .line 148
    new-instance p1, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$oeKFtaxgPRc_CZQMSqKPI6NLHas;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$oeKFtaxgPRc_CZQMSqKPI6NLHas;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    iput-object p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mCamDeviceMainPreviewCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;

    return-void
.end method

.method static synthetic access$000()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 79
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->SLOW_MOTION_VIDEO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V
    .registers 1

    .line 79
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->onEventDetectionCompleted()V

    return-void
.end method

.method private onEventDetectionCompleted()V
    .registers 2

    .line 220
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lockIfFlagEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 222
    :try_start_8
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;->releaseEventDetection()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_13

    .line 224
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    goto :goto_1a

    :catchall_13
    move-exception v0

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 225
    throw v0

    :cond_1a
    :goto_1a
    return-void
.end method


# virtual methods
.method protected calculateSlowMotionRecordRepeatingCnt(I)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxAeTargetFps"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamCapability;->getSamsungControlAvailableSMPreviewCallbackStreamFps()Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    const/16 v1, 0x3c

    .line 177
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 179
    new-instance v3, Ljava/util/HashSet;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Integer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const/4 v5, 0x2

    aput-object v2, v4, v5

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v3}, Lcom/samsung/android/camera/core2/util/CalculationUtils;->gcd(Ljava/util/Collection;)I

    move-result v2

    .line 180
    div-int/2addr p1, v2

    .line 181
    div-int/2addr v0, v2

    .line 182
    div-int/2addr v1, v2

    .line 184
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionRecordRepeatingCntMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 185
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionRecordRepeatingCntMap:Ljava/util/Map;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->FIRST_RECORD_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 186
    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v5, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->FIRST_RECORD_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    invoke-virtual {v4, v5}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->isRepeatingModeEnabled(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)Z

    move-result v4

    if-eqz v4, :cond_56

    goto :goto_57

    :cond_56
    move p1, v6

    :goto_57
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 185
    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionRecordRepeatingCntMap:Ljava/util/Map;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 189
    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v4, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->MAIN_PREVIEW_CALLBACK:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 188
    invoke-virtual {v3, v4}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->isRepeatingModeEnabled(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)Z

    move-result v3

    if-nez v3, :cond_78

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    if-eqz v3, :cond_77

    .line 189
    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;->isActivated()Z

    move-result v3

    if-eqz v3, :cond_77

    goto :goto_78

    :cond_77
    move v0, v6

    .line 188
    :cond_78
    :goto_78
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 187
    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionRecordRepeatingCntMap:Ljava/util/Map;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 191
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v3, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->isRepeatingModeEnabled(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)Z

    move-result v2

    if-eqz v2, :cond_8f

    move v2, v1

    goto :goto_90

    :cond_8f
    move v2, v6

    :goto_90
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 190
    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object p1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionRecordRepeatingCntMap:Ljava/util/Map;

    sget-object v0, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    .line 193
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mRepeatingModeManager:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;

    sget-object v2, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;->PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;

    invoke-virtual {p0, v2}, Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager;->isRepeatingModeEnabled(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingMode;)Z

    move-result p0

    if-eqz p0, :cond_a6

    move v6, v1

    :cond_a6
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 192
    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected createPreviewCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;
    .registers 2

    # aosp-port: CHI's high-speed usecase rejects the previewCb 0x23 stream;
    # drop it so the session is preview + recorder only.
    const/4 v0, 0x0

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

    .line 307
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_22

    .line 308
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMakerBase;->getApplyRepeatingKeyExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    .line 309
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$R3r5rKfKyzJDUgYu1_kpYWC5sQw;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$R3r5rKfKyzJDUgYu1_kpYWC5sQw;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$e6nXE-1eI9NPJyTRqggtAfXlSHU;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$e6nXE-1eI9NPJyTRqggtAfXlSHU;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    :cond_22
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mApplyRepeatingKeyExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method protected final getAvailableMakerPrivateCommandsInternal()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/camera/core2/MakerPrivateCommand;",
            ">;"
        }
    .end annotation

    .line 235
    new-instance p0, Ljava/util/ArrayList;

    sget-object v0, Lcom/samsung/android/camera/core2/MakerPrivateCommand;->REQUEST_SLOW_MOTION_EVENT_RESULT:Lcom/samsung/android/camera/core2/MakerPrivateCommand;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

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

    .line 274
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_5f

    .line 275
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMakerBase;->getMakerPrivateKeyGetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    .line 276
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$OFclfTC20GMicUfROw2fFfZv7jY;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SLOWMOTION_EVENT_DETECT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$LFrmQk69YGPL5Mqxr1z6ESX7ADQ;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$LFrmQk69YGPL5Mqxr1z6ESX7ADQ;-><init>(Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$WqdjKC9SloESbEL-ySZ1YOAWFvE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$WqdjKC9SloESbEL-ySZ1YOAWFvE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$x89_jTVUuO8uJJ4wgEFfbw8b6rE;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_MODE:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;

    invoke-direct {v3, v2}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$zJeZ7-BvShJiCtO1xwgMhIbmcU8;-><init>(Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :cond_5f
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeyGetterExecutionMap:Ljava/util/HashMap;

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

    .line 291
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    if-nez v0, :cond_3a

    .line 292
    invoke-super {p0}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMakerBase;->getMakerPrivateKeySetterExecutionMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    .line 293
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_PALM_DETECTION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$Cy_OvA9jcF7L5WTxtnphkRU4oEU;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$Cy_OvA9jcF7L5WTxtnphkRU4oEU;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->ENABLE_SLOWMOTION_EVENT_DETECT:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$yL9kqz8p5VkU-Jp7Ge4nFcyKd4Q;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$yL9kqz8p5VkU-Jp7Ge4nFcyKd4Q;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->DEVICE_ORIENTATION:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$P-Ebhtb32sPmzlVp-iCsmruy6iY;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$P-Ebhtb32sPmzlVp-iCsmruy6iY;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateKey;->PALM_DETECTION_INTERVAL:Lcom/samsung/android/camera/core2/MakerPrivateKey;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$eZC5kcHM4fIYmaX8IEnZq6FfO_M;

    invoke-direct {v2, p0}, Lcom/samsung/android/camera/core2/maker/-$$Lambda$SlowMotionVideoMaker$eZC5kcHM4fIYmaX8IEnZq6FfO_M;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    :cond_3a
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMakerPrivateKeySetterExecutionMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public getMakerShootingMode()I
    .registers 1

    const/16 p0, 0xd

    return p0
.end method

.method protected getMakerTag()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 387
    sget-object p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->SLOW_MOTION_VIDEO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method protected initializeMaker()V
    .registers 9

    .line 327
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->SLOW_MOTION_VIDEO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "initializeMaker E"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 329
    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mCamDevice:Lcom/samsung/android/camera/core2/CamDevice;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDevice;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v1

    .line 330
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 332
    :try_start_12
    const-class v2, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    new-instance v6, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase$EventDetectionInitParam;

    iget-object v7, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v6, v7, v1}, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase$EventDetectionInitParam;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;)V

    aput-object v6, v4, v5

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNodeCallback:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase$NodeCallback;

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Lcom/samsung/android/camera/core2/node/NodeFactory;->create(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    .line 334
    new-instance v2, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    iget-object v4, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    iget-object v5, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPalmNodeCallback:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;

    invoke-direct {v2, v4, v1, v5}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;-><init>(Landroid/util/Size;Lcom/samsung/android/camera/core2/CamCapability;Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode$NodeCallback;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    .line 336
    new-instance v1, Lcom/samsung/android/camera/core2/node/NodeChain;

    new-instance v2, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker$3;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-direct {v2, p0, v3, v4}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker$3;-><init>(Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;ILcom/samsung/android/camera/core2/node/Node$PortType;)V

    invoke-direct {v1, v2}, Lcom/samsung/android/camera/core2/node/NodeChain;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain$Key;)V

    .line 337
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    const-class v3, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 338
    iget-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    const-class v3, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    sget-object v4, Lcom/samsung/android/camera/core2/node/Node;->PORT_TYPE_BACKGROUND_PREVIEW:Lcom/samsung/android/camera/core2/node/Node$PortType;

    invoke-virtual {v1, v2, v3, v4}, Lcom/samsung/android/camera/core2/node/NodeChain;->addNode(Lcom/samsung/android/camera/core2/node/Node;Ljava/lang/Class;Lcom/samsung/android/camera/core2/node/Node$PortType;)V

    .line 340
    new-instance v2, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mMainPreviewCbSize:Landroid/util/Size;

    invoke-direct {v2, v1, v3}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;-><init>(Lcom/samsung/android/camera/core2/node/NodeChain;Landroid/util/Size;)V

    iput-object v2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;
    :try_end_60
    .catchall {:try_start_12 .. :try_end_60} :catchall_6b

    .line 342
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    const-string p0, "initializeMaker X"

    .line 345
    invoke-static {v0, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_6b
    move-exception v0

    .line 342
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 343
    throw v0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$5$SlowMotionVideoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 309
    sget-object v0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$VideoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getApplyRepeatingKeyExecutionMap$6$SlowMotionVideoMaker(Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 310
    sget-object v0, Lcom/samsung/android/camera/core2/maker/VideoMakerBase$VideoMakerRepeatingModeManager;->REPEATING_KEY_PALM_DETECTION:Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setMode(I)Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->applyRepeatingKey(Lcom/samsung/android/camera/core2/maker/MakerRepeatingModeManager$RepeatingKey;Z)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$1$SlowMotionVideoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 293
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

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

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$2$SlowMotionVideoMaker(Ljava/lang/Object;)V
    .registers 3

    .line 294
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;->initializeNode(ZZ)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$3$SlowMotionVideoMaker(Ljava/lang/Object;)V
    .registers 2

    .line 295
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setDeviceOrientation(I)V

    return-void
.end method

.method public synthetic lambda$getMakerPrivateKeySetterExecutionMap$4$SlowMotionVideoMaker(Ljava/lang/Object;)V
    .registers 4

    .line 296
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;->setInterval(J)V

    return-void
.end method

.method public synthetic lambda$new$0$SlowMotionVideoMaker(Landroid/media/Image;Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 4

    .line 150
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/util/FlagLock;->lockIfFlagEnabled()Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 152
    :try_start_8
    iget-object p2, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    new-instance v0, Lcom/samsung/android/camera/core2/ExtraBundle;

    invoke-direct {v0}, Lcom/samsung/android/camera/core2/ExtraBundle;-><init>()V

    invoke-virtual {p2, p1, v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->execute(Landroid/media/Image;Lcom/samsung/android/camera/core2/ExtraBundle;)Ljava/lang/Void;
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_18

    .line 154
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    goto :goto_1f

    :catchall_18
    move-exception p1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 155
    throw p1

    :cond_1f
    :goto_1f
    return-void
.end method

.method protected prepareStartRecordRepeating()V
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lockIfFlagEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 203
    :try_start_8
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;->initEventDetection()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_13

    .line 205
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    goto :goto_1a

    :catchall_13
    move-exception v0

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 206
    throw v0

    :cond_1a
    :goto_1a
    return-void
.end method

.method protected releaseMaker()V
    .registers 3

    .line 359
    sget-object v0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->SLOW_MOTION_VIDEO_TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "releaseMaker"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 361
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/FlagLock;->lock()V

    .line 364
    :try_start_c
    iget-object v0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 365
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;->release()V

    .line 366
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mSlowMotionBgNodeChainExecutor:Lcom/samsung/android/camera/core2/maker/MakerUtils$BgNodeChainExecutor;

    .line 369
    :cond_16
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    .line 370
    iput-object v1, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mArcPalmNode:Lcom/samsung/android/camera/core2/node/palm/ArcPalmNode;
    :try_end_1a
    .catchall {:try_start_c .. :try_end_1a} :catchall_20

    .line 372
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    return-void

    :catchall_20
    move-exception v0

    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mPreviewProcessLock:Lcom/samsung/android/camera/core2/util/FlagLock;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/util/FlagLock;->unlock()V

    .line 373
    throw v0
.end method

.method protected setPrivateCommandInternal(Lcom/samsung/android/camera/core2/MakerPrivateCommand;)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "privateCommand"
        }
    .end annotation

    .line 258
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/MakerPrivateCommand;->getID()Lcom/samsung/android/camera/core2/MakerPrivateCommand$ID;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/MakerPrivateCommand$ID;->REQUEST_SLOW_MOTION_EVENT_RESULT:Lcom/samsung/android/camera/core2/MakerPrivateCommand$ID;

    if-ne v0, v1, :cond_f

    .line 259
    iget-object p0, p0, Lcom/samsung/android/camera/core2/maker/SlowMotionVideoMaker;->mEventDetectNode:Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/node/eventDetection/EventDetectNodeBase;->requestEventDetectionResult()V

    const/4 p0, -0x1

    return p0

    .line 261
    :cond_f
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    sget-object v1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 262
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/MakerPrivateCommand;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    const/4 p1, 0x1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, p1

    const-string p0, "privateCommand: %s is not supported in %s"

    .line 261
    invoke-static {v1, p0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
