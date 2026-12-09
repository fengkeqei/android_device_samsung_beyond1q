.class public Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;
.super Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;
.source "VideoPresenter.java"

# interfaces
.implements Lcom/sec/android/app/camera/shootingmode/video/VideoContract$Presenter;
.implements Lcom/sec/android/app/camera/interfaces/CameraSettings$CameraSettingChangedListener;
.implements Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$VisibilityChangeListener;
.implements Lcom/sec/android/app/camera/interfaces/Engine$PreviewEventListener;
.implements Lcom/sec/android/app/camera/interfaces/CallbackManager$FaceDetectionListener;
.implements Lcom/sec/android/app/camera/interfaces/AeAfManager$AeAfUiStateChangeListener;
.implements Lcom/sec/android/app/camera/interfaces/CallbackManager$AdaptiveLensModeInfoListener;
.implements Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonTouchPositionChangeListener;
.implements Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager$PreviewLayoutChangedListener;
.implements Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewBlackAreaBottomPositionChangeListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter<",
        "Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;",
        ">;",
        "Lcom/sec/android/app/camera/shootingmode/video/VideoContract$Presenter;",
        "Lcom/sec/android/app/camera/interfaces/CameraSettings$CameraSettingChangedListener;",
        "Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$VisibilityChangeListener;",
        "Lcom/sec/android/app/camera/interfaces/Engine$PreviewEventListener;",
        "Lcom/sec/android/app/camera/interfaces/CallbackManager$FaceDetectionListener;",
        "Lcom/sec/android/app/camera/interfaces/AeAfManager$AeAfUiStateChangeListener;",
        "Lcom/sec/android/app/camera/interfaces/CallbackManager$AdaptiveLensModeInfoListener;",
        "Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonTouchPositionChangeListener;",
        "Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager$PreviewLayoutChangedListener;",
        "Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewBlackAreaBottomPositionChangeListener;"
    }
.end annotation


# static fields
.field private static final DEFAULT_SCALE_RATIO:F = 1.0f

.field private static final INVALID_PROGRESS_STEP:I = -0x1

.field private static final KEEP_SHOWING_LENS_ADAPTER_FIRST_USE_POPUP_MIN_TIME:I = 0x1b58

.field private static final KEEP_SHOWING_LENS_ADAPTER_SETTING_TOAST_MIN_TIME:I = 0x7d0

.field private static final KEEP_SHOWING_LENS_ADAPTER_SUGGESTION_POPUP_MIN_TIME:I = 0x1b58

.field private static final PROGRESS_SCALE_RATIO:F = 0.75f

.field private static final SUPER_RESOLUTION_TEMPERATURE_WARNING_CHECK_TIME:I = 0x10e

.field private static final SUPER_RESOLUTION_TEMPERATURE_WARNING_TIMEOUT:I = 0x1770

.field private static TAG:Ljava/lang/String; = "VideoPresenter"

.field private static final ZOOM_IN_MIC_LAYOUT_TIMEOUT:I = 0x514


# instance fields
.field private currentRecordingTime:J

.field private mAutoFramingManager:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingManager;

.field private mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

.field private mCurrentAdaptiveLensModeCondition:I

.field private mCurrentAdaptiveLensState:I

.field private final mHandler:Landroid/os/Handler;

.field private final mHideAdaptiveLensFirstUsePopupRunnable:Ljava/lang/Runnable;

.field private final mHideAdaptiveLensPopupRunnable:Ljava/lang/Runnable;

.field private final mHideAdaptiveLensSettingToastRunnable:Ljava/lang/Runnable;

.field private mIsHideAdaptiveLensButtonRequested:Z

.field private mIsReconnectRequiredOnStop:Z

.field private mIsShownTemperatureWarning:Z

.field private mPreviousBackZoomValue:I

.field private mPreviousFrontZoomValue:I

.field private mPreviousTorchForSwitchCamera:I

.field private final mSuperResolutionHighTemperatureWarningHideRunnable:Ljava/lang/Runnable;

.field private mTrackingAfCount:I

.field private final mZoomInMicHideRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lcom/sec/android/app/camera/interfaces/CameraContext;Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "cameraContext",
            "view",
            "shootingModeId"
        }
    .end annotation

    .line 128
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;-><init>(Lcom/sec/android/app/camera/interfaces/CameraContext;Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModeContract$View;I)V

    .line 105
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 106
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsShownTemperatureWarning:Z

    .line 107
    new-instance p2, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$K3MgyYRXuVa4OFnKWl5rI8vE5b8;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$K3MgyYRXuVa4OFnKWl5rI8vE5b8;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mZoomInMicHideRunnable:Ljava/lang/Runnable;

    .line 108
    new-instance p2, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$ptplghY9k6-yb2IhGyY40kuJWVA;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$ptplghY9k6-yb2IhGyY40kuJWVA;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSuperResolutionHighTemperatureWarningHideRunnable:Ljava/lang/Runnable;

    const/4 p2, -0x1

    .line 109
    iput p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousBackZoomValue:I

    .line 110
    iput p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousFrontZoomValue:I

    .line 111
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mTrackingAfCount:I

    .line 112
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    .line 113
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousTorchForSwitchCamera:I

    const-wide/16 p2, 0x0

    .line 114
    iput-wide p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->currentRecordingTime:J

    .line 116
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    .line 117
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    .line 118
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsHideAdaptiveLensButtonRequested:Z

    .line 123
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$DkE3YpRvFeybiQRakJH3-QrMH2g;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$DkE3YpRvFeybiQRakJH3-QrMH2g;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensFirstUsePopupRunnable:Ljava/lang/Runnable;

    .line 124
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$kW1a1BimFhl2R6PUfcoqL7kkAHU;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$kW1a1BimFhl2R6PUfcoqL7kkAHU;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensPopupRunnable:Ljava/lang/Runnable;

    .line 125
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$b12-t68dygsTZTwyqk8E3FrHoEE;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$b12-t68dygsTZTwyqk8E3FrHoEE;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensSettingToastRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Lcom/sec/android/app/camera/interfaces/Engine;Lcom/sec/android/app/camera/interfaces/CameraContext;Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "engine",
            "cameraContext",
            "view",
            "shootingModeId"
        }
    .end annotation

    .line 133
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;-><init>(Lcom/sec/android/app/camera/interfaces/Engine;Lcom/sec/android/app/camera/interfaces/CameraContext;Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModeContract$View;I)V

    .line 105
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 106
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsShownTemperatureWarning:Z

    .line 107
    new-instance p2, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$K3MgyYRXuVa4OFnKWl5rI8vE5b8;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$K3MgyYRXuVa4OFnKWl5rI8vE5b8;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mZoomInMicHideRunnable:Ljava/lang/Runnable;

    .line 108
    new-instance p2, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$ptplghY9k6-yb2IhGyY40kuJWVA;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$ptplghY9k6-yb2IhGyY40kuJWVA;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSuperResolutionHighTemperatureWarningHideRunnable:Ljava/lang/Runnable;

    const/4 p2, -0x1

    .line 109
    iput p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousBackZoomValue:I

    .line 110
    iput p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousFrontZoomValue:I

    .line 111
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mTrackingAfCount:I

    .line 112
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    .line 113
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousTorchForSwitchCamera:I

    const-wide/16 p2, 0x0

    .line 114
    iput-wide p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->currentRecordingTime:J

    .line 116
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    .line 117
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    .line 118
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsHideAdaptiveLensButtonRequested:Z

    .line 123
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$DkE3YpRvFeybiQRakJH3-QrMH2g;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$DkE3YpRvFeybiQRakJH3-QrMH2g;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensFirstUsePopupRunnable:Ljava/lang/Runnable;

    .line 124
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$kW1a1BimFhl2R6PUfcoqL7kkAHU;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$kW1a1BimFhl2R6PUfcoqL7kkAHU;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensPopupRunnable:Ljava/lang/Runnable;

    .line 125
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$b12-t68dygsTZTwyqk8E3FrHoEE;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$b12-t68dygsTZTwyqk8E3FrHoEE;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensSettingToastRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private calcZoomInMicProgress()I
    .registers 4

    .line 975
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getMaxZoomLevel()I

    move-result v0

    .line 976
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getMinZoomLevel()I

    move-result v1

    .line 977
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-gt p0, v0, :cond_2b

    if-lt p0, v1, :cond_2b

    if-ne v0, v1, :cond_1b

    goto :goto_2b

    :cond_1b
    sub-int/2addr p0, v1

    const/16 v2, 0x168

    mul-int/2addr p0, v2

    sub-int/2addr v0, v1

    .line 983
    div-int/2addr p0, v0

    const/4 v0, 0x1

    .line 984
    invoke-static {p0, v2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_2b
    :goto_2b
    const/4 p0, -0x1

    return p0
.end method

.method private enableAutoFraming(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 994
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-eqz p1, :cond_25

    .line 998
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingManager:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingManager;

    if-nez p1, :cond_1f

    .line 999
    new-instance p1, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingManager;

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-direct {p1, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingManager;-><init>(Lcom/sec/android/app/camera/interfaces/CameraContext;Lcom/sec/android/app/camera/interfaces/Engine;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingManager:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingManager;

    .line 1000
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

    invoke-interface {v0, p1}, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;->onManagerCreated(Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingManager;)V

    .line 1002
    :cond_1f
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;->start()V

    goto :goto_2a

    .line 1004
    :cond_25
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;->stop()V

    :goto_2a
    return-void
.end method

.method private enableEngineCallbacks(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 1015
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1016
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Engine;->getCallbackManager()Lcom/sec/android/app/camera/interfaces/CallbackManager;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/CallbackManager;->enableAdaptiveLensModeInfoCallback(Z)V

    :cond_f
    return-void
.end method

.method private enableEngineEventListeners(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    if-eqz p1, :cond_11

    .line 1027
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/Engine;->registerPreviewEventListener(Lcom/sec/android/app/camera/interfaces/Engine$PreviewEventListener;)V

    .line 1028
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getAeAfManager()Lcom/sec/android/app/camera/interfaces/AeAfManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/AeAfManager;->registerAeAfUiStateChangeListener(Lcom/sec/android/app/camera/interfaces/AeAfManager$AeAfUiStateChangeListener;)V

    goto :goto_1f

    .line 1030
    :cond_11
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/Engine;->unregisterPreviewEventListener(Lcom/sec/android/app/camera/interfaces/Engine$PreviewEventListener;)V

    .line 1031
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getAeAfManager()Lcom/sec/android/app/camera/interfaces/AeAfManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/AeAfManager;->unregisterAeAfUiStateChangeListener(Lcom/sec/android/app/camera/interfaces/AeAfManager$AeAfUiStateChangeListener;)V

    .line 1033
    :goto_1f
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getCallbackManager()Lcom/sec/android/app/camera/interfaces/CallbackManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_2a

    move-object v2, p0

    goto :goto_2b

    :cond_2a
    move-object v2, v1

    :goto_2b
    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CallbackManager;->setFaceDetectionListener(Lcom/sec/android/app/camera/interfaces/CallbackManager$FaceDetectionListener;)V

    .line 1034
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getShutterTimerManager()Lcom/sec/android/app/camera/interfaces/Engine$ShutterTimerManager;

    move-result-object v0

    if-eqz p1, :cond_38

    move-object v2, p0

    goto :goto_39

    :cond_38
    move-object v2, v1

    :goto_39
    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/Engine$ShutterTimerManager;->setShutterTimerCaptureTriggerListener(Lcom/sec/android/app/camera/interfaces/Engine$ShutterTimerManager$ShutterTimerCaptureTriggerListener;)V

    .line 1035
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 1036
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getCallbackManager()Lcom/sec/android/app/camera/interfaces/CallbackManager;

    move-result-object v0

    if-eqz p1, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object p0, v1

    :goto_4c
    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/CallbackManager;->setAdaptiveLensModeInfoListener(Lcom/sec/android/app/camera/interfaces/CallbackManager$AdaptiveLensModeInfoListener;)V

    :cond_4f
    return-void
.end method

.method private enableListeners(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    if-eqz p1, :cond_2e

    .line 1047
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->registerPreviewLayoutChangedListener(Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager$PreviewLayoutChangedListener;)V

    .line 1048
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getViewVisibilityEventManager()Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;->KEY_SCREEN_ZOOM_GROUP:Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;->MENU_EFFECT:Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;

    invoke-static {v0, v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-interface {p1, v0, p0}, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager;->registerListener(Ljava/util/Set;Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$VisibilityChangeListener;)V

    .line 1049
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewAnimationLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;->registerPreviewBlackAreaAnimationUpdateListener(Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewBlackAreaBottomPositionChangeListener;)V

    goto :goto_59

    .line 1051
    :cond_2e
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->unregisterPreviewLayoutChangedListener(Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager$PreviewLayoutChangedListener;)V

    .line 1052
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getViewVisibilityEventManager()Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;->KEY_SCREEN_ZOOM_GROUP:Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;->MENU_EFFECT:Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;

    invoke-static {v0, v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-interface {p1, v0, p0}, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager;->unregisterListener(Ljava/util/Set;Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$VisibilityChangeListener;)V

    .line 1053
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewAnimationLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;->unregisterPreviewBlackAreaAnimationUpdateListener(Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewBlackAreaBottomPositionChangeListener;)V

    :goto_59
    return-void
.end method

.method private getAdaptiveLensGuidePopupId(Z)Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isQuickTakeRecording"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 1064
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->ADAPTIVE_LENS_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    goto :goto_7

    :cond_5
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    :goto_7
    return-object p0
.end method

.method private getAdaptiveLensSettingToastBoldString(Z)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isEnabled"
        }
    .end annotation

    if-eqz p1, :cond_14

    .line 1075
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f120585

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_25

    .line 1076
    :cond_14
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f120584

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_25
    return-object p0
.end method

.method private getAdaptiveLensSettingToastString(Z)Ljava/lang/CharSequence;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isEnabled"
        }
    .end annotation

    const/4 v0, 0x0

    const v1, 0x7f1201be

    const/4 v2, 0x1

    if-eqz p1, :cond_23

    .line 1088
    iget-object v3, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v3}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v5}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f120585

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v3, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3e

    .line 1090
    :cond_23
    iget-object v3, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v3}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v5}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f120584

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v3, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1093
    :goto_3e
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getAdaptiveLensSettingToastBoldString(Z)Ljava/lang/String;

    move-result-object p0

    .line 1094
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1095
    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 1096
    new-instance v1, Landroid/text/style/StyleSpan;

    invoke-direct {v1, v2}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr p0, v0

    const/16 v2, 0x12

    invoke-virtual {p1, v1, v0, p0, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object p1
.end method

.method private getInitialBackZoomValue(F)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minDigitalZoom"
        }
    .end annotation

    .line 1108
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousBackZoomValue:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    return v0

    .line 1111
    :cond_6
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_STEADY_ZOOM_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-eq v0, v1, :cond_25

    :cond_1b
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 1112
    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-ne v0, v1, :cond_2a

    :cond_25
    const/high16 p0, 0x447a0000    # 1000.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    .line 1115
    :cond_2a
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p1, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p1

    if-ne p1, v1, :cond_3d

    .line 1116
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getDefaultValue(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0

    .line 1118
    :cond_3d
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0
.end method

.method private getInitialFrontZoomValue()I
    .registers 3

    .line 1127
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_11

    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousFrontZoomValue:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_11

    return v0

    .line 1130
    :cond_11
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result v0

    if-nez v0, :cond_1a

    const/16 p0, 0x3e8

    return p0

    .line 1134
    :cond_1a
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0
.end method

.method private getVideoAdaptiveLensMode()I
    .registers 2

    .line 1143
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1144
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ADAPTIVE_LENS_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0

    .line 1146
    :cond_11
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_ADAPTIVE_LENS_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0
.end method

.method private getVideoTorch()I
    .registers 2

    .line 1155
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1156
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0

    .line 1158
    :cond_11
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0
.end method

.method private handleBackTorchSettingChanged()V
    .registers 3

    .line 1165
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isTorchHighTemperatureWarningRequired()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1166
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showTorchHighTemperatureWarning()V

    goto :goto_19

    .line 1168
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->TORCH_HIGH_TEMPERATURE_WARNING_DURING_RECORDING_TIPS:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hidePopup(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    .line 1170
    :goto_19
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_FLASH_IN_WIDE_LENS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PREPARED:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v0, v1, :cond_40

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v0, v1, :cond_40

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-nez v0, :cond_40

    .line 1171
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    .line 1173
    :cond_40
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRestoreAutoTorchRequired()Z

    move-result v0

    if-eqz v0, :cond_56

    .line 1174
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->setRestoreAutoTorchRequired(Z)V

    .line 1176
    :cond_56
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 1177
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    iget v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensButton(II)V

    .line 1178
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getVideoAdaptiveLensMode()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/Engine;->setAdaptiveLensMode(I)V

    :cond_6c
    return-void
.end method

.method private handleQuickTakeRecordingTorchSettingChanged()V
    .registers 3

    .line 1186
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1189
    :cond_9
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isTorchHighTemperatureWarningRequired()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1190
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showTorchHighTemperatureWarning()V

    goto :goto_22

    .line 1192
    :cond_13
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->TORCH_HIGH_TEMPERATURE_WARNING_DURING_RECORDING_TIPS:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hidePopup(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    .line 1194
    :goto_22
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_FLASH_IN_WIDE_LENS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-nez v0, :cond_47

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PREPARED:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v0, v1, :cond_47

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v0, v1, :cond_47

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result v0

    if-nez v0, :cond_47

    .line 1195
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    .line 1197
    :cond_47
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 1198
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    iget v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensButton(II)V

    .line 1199
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ADAPTIVE_LENS_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/Engine;->setAdaptiveLensMode(I)V

    :cond_61
    return-void
.end method

.method private handleRecordingStopped()V
    .registers 7

    .line 1207
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1c

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1c

    move v1, v2

    goto :goto_1d

    :cond_1c
    move v1, v3

    :goto_1d
    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updateStopRecordingLayout(Z)V

    .line 1208
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideZoomInMic()V

    .line 1209
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewOverlayLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;->resetBottomBackground(Z)V

    .line 1210
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getQuickSettingItemList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->refreshQuickSetting(Ljava/util/List;)V

    .line 1211
    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;->IDLE:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setCenterButtonStateForRecording(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;)V

    .line 1212
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    new-array v1, v2, [Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    sget-object v4, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->TORCH_HIGH_TEMPERATURE_WARNING_DURING_RECORDING_TIPS:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    aput-object v4, v1, v3

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideVisiblePopup([Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    .line 1213
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v4, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CALL_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v4}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-eq v1, v2, :cond_6f

    move v1, v2

    goto :goto_70

    :cond_6f
    move v1, v3

    :goto_70
    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setCenterButtonEnabled(Z)V

    .line 1214
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->showView(I)V

    .line 1215
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isVideoAutoFramingButtonAvailable()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 1216
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAutoFramingRecordingGuide()V

    .line 1217
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->sendSALogRecordingStopped()V

    .line 1218
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 1219
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->showView(I)V

    .line 1220
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_d0

    .line 1221
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->onQuickTakeRecordingFinished()V

    goto :goto_d0

    .line 1224
    :cond_b3
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    iget-object v4, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v4}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result v4

    iget-object v5, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v5}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v5

    invoke-static {v0, v4, v3, v5}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getScreenIdByRecordingEvent(IZZZ)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    .line 1226
    :cond_d0
    :goto_d0
    iput v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousBackZoomValue:I

    .line 1227
    iput v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousFrontZoomValue:I

    .line 1229
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-ne v0, v2, :cond_eb

    .line 1230
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_STEADY_ZOOM_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_STEADY_ZOOM_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getDefaultValue(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    invoke-interface {v0, v1, p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    :cond_eb
    return-void
.end method

.method private handleZoomValueChanged(II)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "prevValue",
            "nextValue"
        }
    .end annotation

    .line 1241
    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveZoomAvailable(I)Z

    move-result v0

    if-nez v0, :cond_d

    .line 1242
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->cancelAdaptiveLensButtonAnimation()V

    .line 1244
    :cond_d
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isZoomInMicEnabled()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1245
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraAudioManager()Lcom/sec/android/app/camera/interfaces/CameraAudioManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraAudioManager;->setMultiMicZoomValue(F)V

    .line 1246
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showZoomInMic()V

    .line 1247
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateZoomInMic()V

    .line 1248
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mZoomInMicHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1249
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mZoomInMicHideRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x514

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1251
    :cond_3e
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_FLASH_IN_WIDE_LENS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-nez v0, :cond_66

    if-ge p2, v1, :cond_66

    .line 1252
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->setRestoreAutoTorchRequired(Z)V

    .line 1253
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-nez v0, :cond_5f

    .line 1254
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v3, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 1256
    :cond_5f
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v3, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 1258
    :cond_66
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_82

    if-ge p2, v1, :cond_7b

    .line 1260
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_STEADY_ZOOM_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    goto :goto_82

    .line 1262
    :cond_7b
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_STEADY_ZOOM_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    :cond_82
    :goto_82
    if-eq p1, p2, :cond_8e

    .line 1266
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result p1

    if-eqz p1, :cond_8e

    .line 1267
    iput p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousBackZoomValue:I

    :cond_8e
    return-void
.end method

.method private hideAdaptiveLensButton()V
    .registers 1

    .line 1275
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->hideAdaptiveLensButton()V

    return-void
.end method

.method private hideAdaptiveLensFirstUseGuidePopup()V
    .registers 4

    .line 1282
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideVisiblePopup([Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    return-void
.end method

.method private hideAdaptiveLensGuidePopup()V
    .registers 4

    .line 1289
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getAdaptiveLensGuidePopupId(Z)Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    move-result-object v0

    .line 1290
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-interface {p0, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideVisiblePopup([Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    return-void
.end method

.method private hideAdaptiveLensSettingToast()V
    .registers 4

    .line 1297
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->ADAPTIVE_LENS_SETTING:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideVisiblePopup([Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    return-void
.end method

.method private hideAutoFramingRecordingGuide()V
    .registers 2

    .line 1304
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAutoFramingEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1305
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->hideAutoFramingRecordingGuide()V

    :cond_d
    return-void
.end method

.method private hideQuickTakeLockImage()V
    .registers 1

    .line 1313
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->hideQuickTakeLockImage()V

    return-void
.end method

.method private hideSuperResolutionTemperatureWarning()V
    .registers 1

    .line 1320
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->hideSuperResolutionTemperatureWarning()V

    return-void
.end method

.method private hideZoomInMic()V
    .registers 1

    .line 1327
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->hideZoomInMic()V

    return-void
.end method

.method private isAdaptiveLensAvailable()Z
    .registers 3

    .line 1336
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1339
    :cond_a
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    return v1

    :cond_14
    return v0
.end method

.method private isAdaptiveLensButtonDisplayAvailable()Z
    .registers 4

    .line 1351
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraDialogManager()Lcom/sec/android/app/camera/interfaces/CameraDialogManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraDialogManager;->isCameraDialogVisible()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    return v1

    .line 1354
    :cond_e
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object v0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->CREATE_MY_FILTER:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->isActive(Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;)Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    .line 1355
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object v0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->BACK_VIDEO_EFFECTS:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->isActive(Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;)Z

    move-result v0

    if-eqz v0, :cond_33

    goto :goto_63

    .line 1358
    :cond_33
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->isExtend()Z

    move-result v0

    if-eqz v0, :cond_48

    return v1

    .line 1361
    :cond_48
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result v0

    if-eqz v0, :cond_59

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ADAPTIVE_LENS_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-nez v0, :cond_59

    return v1

    .line 1364
    :cond_59
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getVideoTorch()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_61

    return v1

    :cond_61
    const/4 p0, 0x1

    return p0

    :cond_63
    :goto_63
    return v1
.end method

.method private isAdaptiveZoomAvailable(I)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomValue"
        }
    .end annotation

    const/16 p0, 0x3e8

    if-lt p1, p0, :cond_a

    const/16 p0, 0x7d0

    if-ge p1, p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isAutoFramingEnabled()Z
    .registers 3

    .line 1386
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 1390
    :cond_a
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_16

    move v1, v0

    :cond_16
    return v1
.end method

.method private isProgressBarRequired()Z
    .registers 5

    .line 1399
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachVideoMode()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getAttachModeManager()Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;->getRequestedRecordingSizeLimit()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method private isQuickTakeRecordingLockAvailable()Z
    .registers 5

    .line 1408
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    .line 1409
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getCapability()Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/Capability;->getScalerAvailableMaxDigitalZoom(I)F

    move-result v1

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 1410
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Engine;->getCapability()Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object p0

    invoke-interface {p0, v2}, Lcom/sec/android/app/camera/interfaces/Capability;->getScalerAvailableMinDigitalZoom(I)F

    move-result p0

    mul-float/2addr p0, v3

    float-to-int p0, p0

    if-gt p0, v0, :cond_28

    if-lt v1, v0, :cond_28

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    :goto_29
    return v2
.end method

.method private isQuickTakeRecordingUnlocking()Z
    .registers 2

    .line 1415
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private isRecordingAvailableResolution(II)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resolutionId",
            "cameraId"
        }
    .end annotation

    .line 1426
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p0, p2}, Lcom/sec/android/app/camera/interfaces/Engine;->getCapability(I)Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object p0

    invoke-static {p1}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/Capability;->isVideoResolutionSupported(Lcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result p0

    return p0
.end method

.method private isTorchHighTemperatureWarningRequired()Z
    .registers 4

    .line 1435
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1439
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-nez v0, :cond_15

    return v1

    .line 1443
    :cond_15
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    if-eqz v0, :cond_1e

    return v1

    .line 1447
    :cond_1e
    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->isLDUModel()Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/Util;->isShopDemo(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4a

    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->IS_UNPACK_BINARY:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_39

    goto :goto_4a

    .line 1451
    :cond_39
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    invoke-static {p0}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object p0

    invoke-static {p0}, Lcom/sec/android/app/camera/util/CameraResolution;->isTorchHighTemperatureWarningResolution(Lcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result p0

    return p0

    :cond_4a
    :goto_4a
    return v1
.end method

.method private isVideoAutoFramingButtonAvailable()Z
    .registers 3

    .line 1460
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    .line 1461
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    .line 1462
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    .line 1463
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachVideoMode()Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    .line 1464
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->CREATE_MY_FILTER:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->isActive(Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;)Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    .line 1465
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->BACK_VIDEO_EFFECTS:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->isActive(Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;)Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 1466
    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_63

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    .line 1467
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result v0

    if-eqz v0, :cond_62

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-nez p0, :cond_62

    goto :goto_63

    :cond_62
    return v1

    :cond_63
    :goto_63
    const/4 p0, 0x0

    return p0
.end method

.method private isZoomInMicDisplayAvailable()Z
    .registers 4

    .line 1479
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1482
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_16

    return v1

    .line 1485
    :cond_16
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    if-ne p0, v2, :cond_1f

    return v1

    :cond_1f
    return v2
.end method

.method private isZoomInMicEnabled()Z
    .registers 4

    .line 1497
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_RECORDING_MULTI_MIC_ZOOM_FOCUS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 1500
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_IN_MIC:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_16

    return v1

    .line 1503
    :cond_16
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraAudioManager()Lcom/sec/android/app/camera/interfaces/CameraAudioManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraAudioManager;->isMultiMicZoomFocusEnabled()Z

    move-result v0

    if-nez v0, :cond_23

    return v1

    .line 1506
    :cond_23
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne p0, v0, :cond_2e

    return v1

    :cond_2e
    return v2
.end method

.method public static synthetic lambda$DkE3YpRvFeybiQRakJH3-QrMH2g(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V
    .registers 1

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensFirstUseGuidePopup()V

    return-void
.end method

.method public static synthetic lambda$K3MgyYRXuVa4OFnKWl5rI8vE5b8(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V
    .registers 1

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideZoomInMic()V

    return-void
.end method

.method public static synthetic lambda$b12-t68dygsTZTwyqk8E3FrHoEE(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V
    .registers 1

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensSettingToast()V

    return-void
.end method

.method public static synthetic lambda$kW1a1BimFhl2R6PUfcoqL7kkAHU(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V
    .registers 1

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensGuidePopup()V

    return-void
.end method

.method public static synthetic lambda$ptplghY9k6-yb2IhGyY40kuJWVA(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V
    .registers 1

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideSuperResolutionTemperatureWarning()V

    return-void
.end method

.method private onQuickTakeRecordingFinished()V
    .registers 4

    .line 1516
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideQuickTakeLockImage()V

    .line 1517
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 1518
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setQuickTakeButtonTouchPositionUpdateListener(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonTouchPositionChangeListener;)V

    .line 1519
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewAnimationLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewAnimationType;->PREVIEW_CHANGE:Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewAnimationType;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;->requestPreviewAnimation(Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewAnimationType;)V

    .line 1520
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0, v2, v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->changeShootingMode(IZ)Z

    return-void
.end method

.method private resetAdaptiveLensValues()V
    .registers 4

    .line 1527
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    if-eqz v0, :cond_10

    .line 1528
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_ADAPTIVE_LENS_STATE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 1529
    iput v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    .line 1530
    iput v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    :cond_10
    return-void
.end method

.method private sendSALogForRecording()V
    .registers 11

    .line 1538
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1539
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v1

    const-string v2, "0228"

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v5, :cond_b7

    .line 1540
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getRecordingInputType()Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getDetailByRecordingInputType(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "0256"

    invoke-virtual {v0, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1541
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v6, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v6, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v6

    iget-object v7, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v7}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPlugInFilterManager()Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;

    move-result-object v7

    sget-object v8, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-interface {v7, v8}, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;->isFilterLoaded(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Z

    move-result v7

    invoke-static {v1, v6, v7}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->getFilterNameByFilterId(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    const-string v6, "0251"

    invoke-virtual {v0, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1542
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0253"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1543
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_BEAUTY_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0254"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1544
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getBrightnessValueForCapture()I

    move-result v1

    invoke-static {v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->getBrightnessValue(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0252"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1545
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_FILTERS_TAB:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-ne v1, v3, :cond_95

    .line 1546
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-nez v1, :cond_8d

    move v1, v4

    goto :goto_8e

    :cond_8d
    move v1, v5

    :goto_8e
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1548
    :cond_95
    sget-object v1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v1

    if-eqz v1, :cond_b2

    .line 1549
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-ne p0, v5, :cond_a8

    goto :goto_a9

    :cond_a8
    move v4, v5

    :goto_a9
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "0255"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1551
    :cond_b2
    invoke-static {v6, v0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_24d

    .line 1553
    :cond_b7
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getRecordingInputType()Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getDetailByRecordingInputType(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "0234"

    invoke-virtual {v0, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1554
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v6, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v6}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v6, "0220"

    invoke-virtual {v0, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1555
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v7, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v8, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v7, v8}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v7

    iget-object v8, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v8}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPlugInFilterManager()Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;

    move-result-object v8

    sget-object v9, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-interface {v8, v9}, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;->isFilterLoaded(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Z

    move-result v8

    invoke-static {v1, v7, v8}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->getFilterNameByFilterId(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0221"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1556
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getSeamlessZoomValueArray()[I

    move-result-object v1

    iget-object v7, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v8, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v7, v8}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v7

    invoke-static {v1, v7}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getLensType([II)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0222"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1557
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0223"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1558
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0224"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1559
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_BEAUTY_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0225"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1560
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_IN_MIC:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0227"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1561
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getBrightnessValueForCapture()I

    move-result v1

    invoke-static {v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->getBrightnessValue(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v7, "0226"

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1562
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_FILTERS_TAB:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-ne v1, v3, :cond_184

    .line 1563
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-nez v1, :cond_17c

    move v1, v4

    goto :goto_17d

    :cond_17c
    move v1, v5

    :goto_17d
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1565
    :cond_184
    sget-object v1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v1

    if-eqz v1, :cond_1a1

    .line 1566
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-ne v1, v5, :cond_197

    goto :goto_198

    :cond_197
    move v4, v5

    :goto_198
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0238"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1568
    :cond_1a1
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/Engine;->getMinZoomLevel()I

    move-result v2

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getDetailByZoomValue(III)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0017"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1569
    sget-object v1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BODY_BEAUTY:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v1

    if-eqz v1, :cond_24a

    .line 1570
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_BEAUTY_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8040"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1571
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_WHOLE_BODY_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8022"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1572
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_HEAD_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8023"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1573
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_SHOULDERS_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8024"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1574
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_WAIST_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8025"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1575
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_HIPS_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8026"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1576
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_LEGS_THICKNESS_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "8027"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1577
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_LEGS_LENGTH_LEVEL:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "8028"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1579
    :cond_24a
    invoke-static {v6, v0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/util/Map;)V

    :goto_24d
    return-void
.end method

.method private setAdaptiveLensFirstUseGuidePopupCountToDone()V
    .registers 3

    .line 1587
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->getPopupCount(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_24

    .line 1589
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object p0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    add-int/lit8 v0, v0, 0x1

    invoke-interface {p0, v1, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->setPopupCount(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;I)V

    :cond_24
    return-void
.end method

.method private showAdaptiveLensButton(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p1, v0, :cond_10

    .line 1598
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;->WIDE_AUTO:Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;

    invoke-interface {p1, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->setAdaptiveLensButtonState(Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;)V

    .line 1599
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showAdaptiveLensGuidePopup()V

    goto :goto_1f

    .line 1601
    :cond_10
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;->NONE:Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;

    invoke-interface {p1, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->setAdaptiveLensButtonState(Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;)V

    .line 1602
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensGuidePopup()V

    .line 1603
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showAdaptiveLensFirstUseGuidePopup()V

    .line 1605
    :goto_1f
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->showAdaptiveLensButton()V

    return-void
.end method

.method private showAdaptiveLensFirstUseGuidePopup()V
    .registers 5

    .line 1612
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->isPopupEnabled(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1615
    :cond_13
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_1c

    return-void

    :cond_1c
    const/4 v0, 0x0

    .line 1619
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getAdaptiveLensSettingToastString(Z)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1620
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v2, v3, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->showPopup(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;Ljava/lang/CharSequence;)Z

    .line 1622
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->getPopupCount(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 1623
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v2, v3, v1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->setPopupCount(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;I)V

    .line 1624
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v1, v2, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->setAllowToShowAgain(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;Z)V

    .line 1626
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensFirstUsePopupRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1627
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensFirstUsePopupRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1b58

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showAdaptiveLensGuidePopup()V
    .registers 5

    .line 1634
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getAdaptiveLensGuidePopupId(Z)Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    move-result-object v0

    .line 1635
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->isPopupEnabled(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)Z

    move-result v1

    if-nez v1, :cond_1b

    return-void

    :cond_1b
    const/4 v1, 0x1

    .line 1639
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getAdaptiveLensSettingToastString(Z)Ljava/lang/CharSequence;

    move-result-object v2

    .line 1640
    iget-object v3, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v3}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v3

    invoke-interface {v3, v0, v2}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->showPopup(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;Ljava/lang/CharSequence;)Z

    .line 1642
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->getPopupCount(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)I

    move-result v2

    add-int/2addr v2, v1

    .line 1643
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v1

    invoke-interface {v1, v0, v2}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->setPopupCount(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;I)V

    .line 1644
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->setAllowToShowAgain(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;Z)V

    .line 1646
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensPopupRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1647
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensPopupRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1b58

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showAdaptiveLensSettingToast()V
    .registers 6

    .line 1654
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->BACK_NIGHT_MODE_SUGGESTION_TIPS:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideVisiblePopup([Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    .line 1655
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    new-array v2, v1, [Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->VIDEO_ADAPTIVE_LENS_FIRST_USE_GUIDE:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    aput-object v3, v2, v4

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideVisiblePopup([Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;)V

    .line 1657
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getVideoAdaptiveLensMode()I

    move-result v0

    if-ne v0, v1, :cond_2f

    goto :goto_30

    :cond_2f
    move v1, v4

    :goto_30
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getAdaptiveLensSettingToastString(Z)Ljava/lang/CharSequence;

    move-result-object v0

    .line 1658
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->ADAPTIVE_LENS_SETTING:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {v1, v2, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->showPopup(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;Ljava/lang/CharSequence;)Z

    .line 1660
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensSettingToastRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1661
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHideAdaptiveLensSettingToastRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showAutoFramingRecordingGuide()V
    .registers 2

    .line 1668
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAutoFramingEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1669
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->showAutoFramingRecordingGuide()V

    :cond_d
    return-void
.end method

.method private showMyFilterMenu()V
    .registers 4

    .line 1677
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "CREATE_MY_FILTER_SELECTED_IMAGE_URI"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1678
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 1679
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3b

    sget-object p0, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->FRONT_VIDEO_EFFECTS:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    goto :goto_3d

    :cond_3b
    sget-object p0, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->BACK_VIDEO_EFFECTS:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    :goto_3d
    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->showMenu(Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;)V

    goto :goto_50

    .line 1681
    :cond_41
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;->CREATE_MY_FILTER:Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->showMenu(Lcom/sec/android/app/camera/interfaces/MenuLayerManager$MenuId;)V

    :goto_50
    return-void
.end method

.method private showQuickTakeLockImage()V
    .registers 2

    .line 1689
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object v0

    .line 1690
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->showQuickTakeLockImage(Landroid/graphics/Rect;)V

    return-void
.end method

.method private showSuperResolutionTemperatureWarning()V
    .registers 4

    .line 1697
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1700
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/CameraResolution;->isSuperResolution(Lcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 1704
    :cond_1c
    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->isLDUModel()Z

    move-result v0

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/Util;->isShopDemo(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4e

    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->IS_UNPACK_BINARY:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_4e

    .line 1708
    :cond_37
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->showSuperResolutionTemperatureWarning()V

    .line 1709
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSuperResolutionHighTemperatureWarningHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1710
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSuperResolutionHighTemperatureWarningHideRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1770

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4e
    :goto_4e
    return-void
.end method

.method private showTorchHighTemperatureWarning()V
    .registers 9

    .line 1717
    iget-boolean v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsShownTemperatureWarning:Z

    if-eqz v0, :cond_5

    return-void

    .line 1720
    :cond_5
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isTorchHighTemperatureWarningRequired()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 1723
    :cond_c
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    :cond_15
    const/4 v0, 0x1

    .line 1726
    iput-boolean v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsShownTemperatureWarning:Z

    .line 1727
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f120113

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1728
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f100005

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v6, 0xa

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v4, v5

    aput-object v1, v4, v0

    invoke-virtual {v2, v3, v6, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1729
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object p0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;->TORCH_HIGH_TEMPERATURE_WARNING_DURING_RECORDING_TIPS:Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;

    invoke-interface {p0, v1, v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->showPopup(Lcom/sec/android/app/camera/interfaces/PopupLayerManager$PopupId;Ljava/lang/CharSequence;)Z

    return-void
.end method

.method private showZoomInMic()V
    .registers 2

    .line 1736
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isZoomInMicDisplayAvailable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1739
    :cond_7
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->showZoomInMic(I)V

    return-void
.end method

.method private startQuickTakeLock()Z
    .registers 4

    .line 1746
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 1750
    :cond_c
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "startQuickTakeLock"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1751
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideQuickTakeLockImage()V

    .line 1752
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 1753
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setQuickTakeButtonTouchPositionUpdateListener(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonTouchPositionChangeListener;)V

    .line 1754
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;->IDLE:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setQuickTakeButtonState(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;)V

    .line 1755
    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;->IDLE:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setCenterButtonStateForRecording(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;)V

    const/16 v0, 0x20

    .line 1758
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isSnapshotAvailable()Z

    move-result v1

    if-nez v1, :cond_4b

    const/16 v0, 0x24

    .line 1761
    :cond_4b
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getRecordingManager()Lcom/sec/android/app/camera/interfaces/RecordingManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isSwitchFacingWhileRecordingSupported()Z

    move-result v1

    if-nez v1, :cond_59

    or-int/lit8 v0, v0, 0x2

    .line 1764
    :cond_59
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    .line 1765
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v1

    not-int v0, v0

    invoke-interface {v1, v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->showView(I)V

    .line 1766
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getQuickSettingItemList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->refreshQuickSetting(Ljava/util/List;)V

    .line 1767
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getCenterButtonProperty()Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setCenterButtonProperty(Landroid/util/Pair;)V

    .line 1768
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    iget v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mShootingModeId:I

    invoke-static {v1}, Lcom/sec/android/app/camera/util/CameraShootingMode;->getCommandId(I)Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->refreshCenterButton(Lcom/sec/android/app/camera/interfaces/CommandId;)V

    .line 1769
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getCenterButtonAction()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setCenterButtonAction(Ljava/util/List;)V

    .line 1770
    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;->CAPTURING:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setCenterButtonStateForRecording(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;)V

    .line 1771
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    iget v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensButton(II)V

    .line 1773
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    if-nez p0, :cond_cb

    const-string p0, "010"

    goto :goto_cd

    :cond_cb
    const-string p0, "210"

    :goto_cd
    invoke-static {p0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    return v2
.end method

.method private updateAdaptiveLensButton(II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "condition",
            "state"
        }
    .end annotation

    .line 1782
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensButtonDisplayAvailable()Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    iget-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsHideAdaptiveLensButtonRequested:Z

    if-nez p1, :cond_17

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result p1

    if-eqz p1, :cond_13

    goto :goto_17

    .line 1787
    :cond_13
    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showAdaptiveLensButton(I)V

    return-void

    .line 1783
    :cond_17
    :goto_17
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensButton()V

    .line 1784
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensGuidePopup()V

    return-void
.end method

.method private updateAdaptiveLensState()V
    .registers 4

    .line 1794
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getVideoTorch()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_10

    .line 1795
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_ADAPTIVE_LENS_STATE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    iget v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 1797
    :cond_10
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    iget v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensButton(II)V

    return-void
.end method

.method private updateAutoFramingButton(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isShown"
        }
    .end annotation

    .line 1806
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-eqz p1, :cond_13

    .line 1810
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->showAutoFramingButton()V

    goto :goto_1a

    .line 1812
    :cond_13
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->hideAutoFramingButton()V

    :goto_1a
    return-void
.end method

.method private updateHDR10Indicator(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p1, v0, :cond_15

    .line 1823
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getIndicatorManager()Lcom/sec/android/app/camera/interfaces/IndicatorManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/IndicatorManager;->showHdr10PlusIndicator()V

    goto :goto_26

    .line 1825
    :cond_15
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getIndicatorManager()Lcom/sec/android/app/camera/interfaces/IndicatorManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/IndicatorManager;->hideHdr10PlusIndicator()V

    :goto_26
    return-void
.end method

.method private updateZoomInMic()V
    .registers 3

    .line 1833
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isZoomInMicDisplayAvailable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1836
    :cond_7
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->calcZoomInMicProgress()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1f

    .line 1838
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->updateZoomInMicProgress(I)V

    :cond_1f
    return-void
.end method


# virtual methods
.method checkReconnectCondition(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "key",
            "prevValue",
            "nextValue"
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p2, p3, :cond_4

    return v0

    .line 875
    :cond_4
    iget-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p2}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result p2

    if-eqz p2, :cond_d

    return v0

    .line 878
    :cond_d
    iget-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p2

    .line 879
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getInitialRecordingFacing()I

    move-result p0

    if-ne p0, p2, :cond_1c

    return v0

    .line 882
    :cond_1c
    sget-object p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$CameraSettings$Key:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    packed-switch p0, :pswitch_data_30

    goto :goto_2f

    :pswitch_29
    if-ne p2, p1, :cond_2f

    return p1

    :pswitch_2c
    if-nez p2, :cond_2f

    return p1

    :cond_2f
    :goto_2f
    return v0

    :pswitch_data_30
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
        :pswitch_29
        :pswitch_2c
        :pswitch_29
        :pswitch_29
        :pswitch_2c
        :pswitch_2c
        :pswitch_2c
    .end packed-switch
.end method

.method public createAutoFramingPresenter(Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

    if-nez v0, :cond_d

    .line 139
    new-instance v0, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingPresenter;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-direct {v0, v1, p1}, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingPresenter;-><init>(Lcom/sec/android/app/camera/interfaces/CameraContext;Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$View;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

    .line 141
    :cond_d
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mAutoFramingPresenter:Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$Presenter;

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/autoframing/AutoFramingContract$View;->setPresenter(Lcom/sec/android/app/camera/interfaces/BaseContract$Presenter;)V

    return-void
.end method

.method public getCenterButtonProperty()Landroid/util/Pair;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    const v1, 0x7f080598

    .line 153
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v0, :cond_29

    .line 147
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-nez p0, :cond_21

    .line 148
    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;->QUICK_TAKE:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 150
    :cond_21
    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;->QUICK_TAKE_PAUSE_STOP:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 153
    :cond_29
    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;->PAUSE_STOP:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonCapturingResourceType;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method protected getQuickSettingItemList()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/interfaces/CommandId;",
            ">;"
        }
    .end annotation

    .line 699
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2b

    .line 700
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_26

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-ne p0, v1, :cond_26

    .line 701
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_QUICK_TAKE_RECORDING_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 703
    :cond_26
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 706
    :cond_2b
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 707
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_80

    .line 708
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_FLASH_IN_WIDE_LENS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-nez v0, :cond_6e

    .line 709
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-eq v0, v1, :cond_69

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraId()I

    move-result v0

    const/16 v2, 0x65

    if-eq v0, v2, :cond_69

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 710
    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-ne v0, v1, :cond_6e

    .line 711
    :cond_69
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 714
    :cond_6e
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result p0

    if-eqz p0, :cond_79

    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->RESIZABLE_BACK_MANUAL_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    goto :goto_7b

    :cond_79
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_MANUAL_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    :goto_7b
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 716
    :cond_80
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 720
    :cond_85
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result v0

    if-eqz v0, :cond_bc

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getAttachModeManager()Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;->isVideoResolutionRequested()Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 721
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_b7

    .line 722
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result p0

    if-eqz p0, :cond_b0

    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->RESIZABLE_BACK_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    goto :goto_b2

    :cond_b0
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    :goto_b2
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 724
    :cond_b7
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 728
    :cond_bc
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-nez v0, :cond_149

    .line 729
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    if-eqz v0, :cond_db

    .line 730
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->RESIZABLE_BACK_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 732
    :cond_db
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-static {v0}, Lcom/sec/android/app/camera/command/CommandIdMap;->isSubCommandIdExist(Lcom/sec/android/app/camera/interfaces/CommandId;)Z

    move-result v0

    if-eqz v0, :cond_e6

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    goto :goto_e8

    .line 733
    :cond_e6
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_RATIO_TOGGLE_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 734
    :goto_e8
    sget-object v6, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_RESOLUTION_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 735
    invoke-static {}, Lcom/sec/android/app/camera/util/CameraResolution;->isSuperSteadyMultiRatioSupported()Z

    move-result v7

    if-eqz v7, :cond_103

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-ne p0, v1, :cond_103

    .line 736
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_SUPER_STEADY_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 737
    sget-object v6, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_SUPER_STEADY_RESOLUTION_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    goto :goto_10d

    .line 738
    :cond_103
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-static {p0}, Lcom/sec/android/app/camera/command/CommandIdMap;->isSubCommandIdExist(Lcom/sec/android/app/camera/interfaces/CommandId;)Z

    move-result p0

    if-eqz p0, :cond_10d

    .line 739
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMCORDER_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 742
    :cond_10d
    :goto_10d
    sget-object p0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_WIDE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {p0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result p0

    const/4 v7, 0x5

    if-eqz p0, :cond_132

    const/4 p0, 0x6

    new-array p0, p0, [Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 743
    sget-object v8, Lcom/sec/android/app/camera/interfaces/CommandId;->LAUNCH_SETTING_ACTIVITY:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v8, p0, v4

    sget-object v4, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v4, p0, v1

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CommandId;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v1, p0, v3

    aput-object v0, p0, v2

    aput-object v6, p0, v5

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_VIDEO_EFFECTS_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v0, p0, v7

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_132
    new-array p0, v7, [Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 745
    sget-object v7, Lcom/sec/android/app/camera/interfaces/CommandId;->LAUNCH_SETTING_ACTIVITY:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v7, p0, v4

    sget-object v4, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_TORCH_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v4, p0, v1

    aput-object v0, p0, v3

    aput-object v6, p0, v2

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_VIDEO_EFFECTS_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v0, p0, v5

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 748
    :cond_149
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result p0

    if-eqz p0, :cond_156

    .line 749
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 751
    :cond_156
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->FRONT_CAMCORDER_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-static {p0}, Lcom/sec/android/app/camera/command/CommandIdMap;->isSubCommandIdExist(Lcom/sec/android/app/camera/interfaces/CommandId;)Z

    move-result p0

    if-eqz p0, :cond_161

    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->FRONT_CAMCORDER_RATIO_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    goto :goto_163

    :cond_161
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->FRONT_CAMCORDER_RATIO_TOGGLE_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    :goto_163
    new-array v0, v5, [Lcom/sec/android/app/camera/interfaces/CommandId;

    .line 752
    sget-object v5, Lcom/sec/android/app/camera/interfaces/CommandId;->LAUNCH_SETTING_ACTIVITY:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object v5, v0, v4

    aput-object p0, v0, v1

    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->FRONT_CAMCORDER_RESOLUTION_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object p0, v0, v3

    sget-object p0, Lcom/sec/android/app/camera/interfaces/CommandId;->FRONT_VIDEO_EFFECTS_MENU:Lcom/sec/android/app/camera/interfaces/CommandId;

    aput-object p0, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method handleAutoFramingChanged(II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "prevValue",
            "nextValue"
        }
    .end annotation

    if-ne p1, p2, :cond_3

    return-void

    .line 917
    :cond_3
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    return-void
.end method

.method handleOverriddenVideoSettingTypeChanged(II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "prevValue",
            "nextValue"
        }
    .end annotation

    if-ne p1, p2, :cond_3

    return-void

    :cond_3
    if-nez p2, :cond_4a

    .line 931
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_4a

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachVideoMode()Z

    move-result p1

    if-nez p1, :cond_4a

    .line 932
    iget-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    if-eqz p1, :cond_45

    const/4 p1, 0x0

    .line 933
    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    .line 934
    iget-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p2

    invoke-interface {p2}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewAnimationLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;

    move-result-object p2

    sget-object v0, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewAnimationType;->PREVIEW_CHANGE:Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewAnimationType;

    invoke-interface {p2, v0}, Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager;->requestPreviewAnimation(Lcom/sec/android/app/camera/interfaces/PreviewAnimationLayerManager$PreviewAnimationType;)V

    .line 935
    iget-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p2, p1}, Lcom/sec/android/app/camera/interfaces/Engine;->getNextCameraId(Z)I

    move-result p1

    .line 936
    iget-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraId()I

    move-result p2

    if-eq p1, p2, :cond_3f

    .line 937
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/Engine;->switchCamera(I)V

    goto :goto_4a

    .line 939
    :cond_3f
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Engine;->reconnectMaker()V

    goto :goto_4a

    .line 942
    :cond_45
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->prepareVideoRecording()V

    :cond_4a
    :goto_4a
    return-void
.end method

.method protected handleShutterButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputType"
        }
    .end annotation

    .line 758
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result p1

    if-nez p1, :cond_20

    .line 759
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/Engine;->takeVideoSnapshot()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 760
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_1a

    const-string p0, "0243"

    goto :goto_1c

    :cond_1a
    const-string p0, "0204"

    :goto_1c
    invoke-static {p0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;)V

    return p1

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method public initializeSettingChangedListenerKey()V
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_50

    .line 160
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BODY_BEAUTY:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 165
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_BODY_BEAUTY_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    :cond_33
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_CAMCORDER_SUPER_STEADY_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->HDR10_RECORDING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 172
    :cond_50
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    :goto_65
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->OVERRIDDEN_VIDEO_SETTING_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_VIDEO_AUTO_FRAMING:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_82

    .line 180
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mSettingChangedListenerKeys:Ljava/util/ArrayList;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_82
    return-void
.end method

.method isTorchOnDuringRecording()Z
    .registers 5

    .line 954
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_FLASH_IN_WIDE_LENS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 957
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result v0

    if-nez v0, :cond_13

    return v1

    .line 960
    :cond_13
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-eq v0, v2, :cond_27

    return v1

    .line 963
    :cond_27
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-eq p0, v2, :cond_3a

    return v1

    :cond_3a
    const/4 p0, 0x1

    return p0
.end method

.method public isZoomAvailable()Z
    .registers 5

    .line 187
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingControlAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 188
    sget-object p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v0, "isZoomAvailable: return recording control is not available"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 191
    :cond_11
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->isQuickTakeLockAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 192
    sget-object p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v0, "isZoomAvailable : return isQuickTakeLockAnimationRunning"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 195
    :cond_23
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_43

    .line 196
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p0

    const v0, 0x7f12057a

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->showZoomNotSupportedToast(I)V

    return v1

    .line 199
    :cond_43
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-ne v0, v2, :cond_62

    .line 200
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p0

    const v0, 0x7f1203d7

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->showZoomNotSupportedToast(I)V

    return v1

    :cond_62
    return v2
.end method

.method public synthetic lambda$onQuickTakeButtonTouchPositionChanged$0$VideoPresenter()V
    .registers 1

    .line 441
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->startQuickTakeLock()Z

    return-void
.end method

.method public onActivate()V
    .registers 4

    const/4 v0, 0x1

    .line 208
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableEngineEventListeners(Z)V

    .line 209
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableAutoFraming(Z)V

    .line 210
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableListeners(Z)V

    .line 211
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableEngineCallbacks(Z)V

    .line 213
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isFilterSupported()Z

    move-result v0

    const-string v1, "CREATE_MY_FILTER_SELECTED_IMAGE_URI"

    if-nez v0, :cond_24

    .line 214
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 216
    :cond_24
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 217
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showMyFilterMenu()V

    goto/16 :goto_101

    .line 219
    :cond_39
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne v0, v1, :cond_7e

    .line 220
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_5c

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRestoreAutoTorchRequired()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 221
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    iget v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousTorchForSwitchCamera:I

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 223
    :cond_5c
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->startMultiMicZoomFocus()V

    .line 224
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 225
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_78

    const-string v0, "010"

    goto :goto_7a

    :cond_78
    const-string v0, "210"

    :goto_7a
    invoke-static {v0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    goto :goto_c0

    .line 228
    :cond_7e
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 229
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingLockAvailable()Z

    move-result v0

    if-eqz v0, :cond_ac

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getQuickTakeButtonState()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;->STOPPING:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    if-eq v0, v1, :cond_ac

    .line 230
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setQuickTakeButtonTouchPositionUpdateListener(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonTouchPositionChangeListener;)V

    .line 231
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showQuickTakeLockImage()V

    .line 233
    :cond_ac
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->setPreviewRect(Landroid/graphics/Rect;)V

    .line 234
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->startRecording()Z

    .line 236
    :cond_c0
    :goto_c0
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 237
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_d7

    const-string v0, "609"

    goto :goto_d9

    :cond_d7
    const-string v0, "613"

    :goto_d9
    invoke-static {v0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    .line 239
    :cond_dc
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->HDR10_RECORDING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateHDR10Indicator(I)V

    .line 240
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isVideoAutoFramingButtonAvailable()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 241
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updateButtonBackground(I)V

    :goto_101
    return-void
.end method

.method public onAdaptiveLensButtonClick()V
    .registers 5

    .line 247
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->getAdaptiveLensButtonState()Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;->NONE:Lcom/sec/android/app/camera/shootingmode/video/VideoContract$AdaptiveLensButtonState;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_f

    move v0, v2

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    .line 248
    :goto_10
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-ne v1, v2, :cond_22

    .line 249
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ADAPTIVE_LENS_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    goto :goto_29

    .line 251
    :cond_22
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_ADAPTIVE_LENS_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 253
    :goto_29
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setAdaptiveLensFirstUseGuidePopupCountToDone()V

    .line 254
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1, v0}, Lcom/sec/android/app/camera/interfaces/Engine;->setAdaptiveLensMode(I)V

    .line 256
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showAdaptiveLensSettingToast()V

    .line 257
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "0231"

    invoke-static {v0, p0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onAdaptiveLensModeInfoChanged(II)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "condition",
            "state"
        }
    .end annotation

    .line 262
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAdaptiveLensModeInfoChanged : condition="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iget v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    if-eq p1, v0, :cond_2f

    .line 264
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0230"

    invoke-static {v1, v0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    :cond_2f
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    const/4 p1, 0x1

    if-ne p2, p1, :cond_45

    .line 267
    iget-object p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p2, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p2

    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveZoomAvailable(I)Z

    move-result p2

    if-eqz p2, :cond_45

    .line 268
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    goto :goto_48

    :cond_45
    const/4 p1, 0x0

    .line 270
    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    .line 272
    :goto_48
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensState()V

    return-void
.end method

.method public onAeAfUiStateChanged(Lcom/sec/android/app/camera/interfaces/AeAfManager$AeAfUiState;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .line 277
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$AeAfManager$AeAfUiState:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/AeAfManager$AeAfUiState;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_c

    goto :goto_2b

    .line 279
    :cond_c
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object p1

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->RECORDING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq p1, v1, :cond_20

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object p1

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PAUSED:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne p1, v1, :cond_2b

    .line 280
    :cond_20
    iget p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mTrackingAfCount:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mTrackingAfCount:I

    int-to-long p0, p1

    const-string v0, "0211"

    invoke-static {v0, p0, p1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;J)V

    :cond_2b
    :goto_2b
    return-void
.end method

.method public onBlackAreaBottomPositionChanged(IZ)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "blackAreaBottomPosition",
            "isExtend"
        }
    .end annotation

    .line 290
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updateButtonBackground(I)V

    return-void
.end method

.method public onCameraSettingChanged(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "key",
            "prevValue",
            "nextValue"
        }
    .end annotation

    .line 295
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCameraSettingChanged : key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", prevValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", nextValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isShootingModeActivated()Z

    move-result v0

    if-nez v0, :cond_40

    .line 298
    sget-object p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string p1, "onCameraSettingChanged : Returned because shooting mode is not activated"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 302
    :cond_40
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$CameraSettings$Key:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_e0

    goto/16 :goto_de

    .line 353
    :pswitch_4d
    invoke-virtual {p0, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleAutoFramingChanged(II)V

    goto/16 :goto_de

    .line 350
    :pswitch_52
    invoke-virtual {p0, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleOverriddenVideoSettingTypeChanged(II)V

    goto/16 :goto_de

    .line 347
    :pswitch_57
    invoke-direct {p0, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleZoomValueChanged(II)V

    goto/16 :goto_de

    .line 344
    :pswitch_5c
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleBackTorchSettingChanged()V

    goto/16 :goto_de

    .line 341
    :pswitch_61
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleQuickTakeRecordingTorchSettingChanged()V

    goto/16 :goto_de

    .line 333
    :pswitch_66
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->checkReconnectCondition(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    .line 334
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object p1

    sget-object p2, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PREPARED:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq p1, p2, :cond_80

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object p1

    sget-object p2, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->IDLE:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne p1, p2, :cond_88

    .line 335
    :cond_80
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object p2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_STEADY_ZOOM_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    const/4 p3, 0x1

    invoke-interface {p1, p2, p3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 337
    :cond_88
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isVideoAutoFramingButtonAvailable()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 338
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getQuickSettingItemList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->refreshQuickSetting(Ljava/util/List;)V

    goto :goto_de

    .line 325
    :pswitch_a1
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->checkReconnectCondition(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    .line 326
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result p1

    if-eqz p1, :cond_de

    .line 327
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensButton()V

    .line 328
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensGuidePopup()V

    .line 329
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->resetAdaptiveLensValues()V

    goto :goto_de

    .line 322
    :pswitch_b7
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->checkReconnectCondition(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    goto :goto_de

    :pswitch_be
    if-eqz p3, :cond_cf

    .line 311
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    const/16 v2, 0x3e8

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 312
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->checkReconnectCondition(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    .line 314
    :cond_cf
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    goto :goto_de

    .line 304
    :pswitch_d3
    invoke-direct {p0, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateHDR10Indicator(I)V

    if-eqz p3, :cond_de

    .line 306
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->checkReconnectCondition(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    :cond_de
    :goto_de
    return-void

    nop

    :pswitch_data_e0
    .packed-switch 0x1
        :pswitch_d3
        :pswitch_be
        :pswitch_b7
        :pswitch_b7
        :pswitch_b7
        :pswitch_b7
        :pswitch_b7
        :pswitch_b7
        :pswitch_a1
        :pswitch_66
        :pswitch_61
        :pswitch_5c
        :pswitch_57
        :pswitch_52
        :pswitch_4d
    .end packed-switch
.end method

.method public onConnectMakerPrepared(ILcom/sec/android/app/camera/interfaces/Capability;Lcom/sec/android/app/camera/interfaces/Engine$ConnectionInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "cameraId",
            "capability",
            "connectionInfo"
        }
    .end annotation

    .line 362
    sget-object p1, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v0, "onConnectMakerPrepared"

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPlugInFilterManager()Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;->getEffectProcessorMode()I

    move-result p1

    invoke-interface {p3, p1}, Lcom/sec/android/app/camera/interfaces/Engine$ConnectionInfo;->setEffectProcessorMode(I)V

    .line 365
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p1

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sec/android/app/camera/util/CameraResolution;->getCamcorderSnapshotWidthFeature(ILcom/sec/android/app/camera/interfaces/Resolution;)I

    move-result p1

    .line 366
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v1}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/android/app/camera/util/CameraResolution;->getCamcorderSnapshotHeightFeature(ILcom/sec/android/app/camera/interfaces/Resolution;)I

    move-result v0

    .line 367
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result p0

    if-eqz p0, :cond_4d

    const/4 p0, 0x0

    .line 368
    invoke-interface {p3, p0}, Lcom/sec/android/app/camera/interfaces/Engine$ConnectionInfo;->setPictureSize(Landroid/util/Size;)V

    goto :goto_6c

    .line 370
    :cond_4d
    new-instance p0, Landroid/util/Size;

    invoke-direct {p0, p1, v0}, Landroid/util/Size;-><init>(II)V

    const/4 p1, 0x0

    .line 371
    invoke-interface {p2, p1}, Lcom/sec/android/app/camera/interfaces/Capability;->getAvailableJpegPictureSizes(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 372
    invoke-interface {p3, p0}, Lcom/sec/android/app/camera/interfaces/Engine$ConnectionInfo;->setPictureSize(Landroid/util/Size;)V

    goto :goto_6c

    .line 374
    :cond_61
    invoke-interface {p2, p1}, Lcom/sec/android/app/camera/interfaces/Capability;->getAvailableJpegPictureSizes(Z)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sec/android/app/camera/util/RecordingUtil;->getOptimalSnapshotSize(Landroid/util/Size;Ljava/util/List;)Landroid/util/Size;

    move-result-object p0

    invoke-interface {p3, p0}, Lcom/sec/android/app/camera/interfaces/Engine$ConnectionInfo;->setPictureSize(Landroid/util/Size;)V

    :goto_6c
    return-void
.end method

.method public onFaceDetection([Landroid/graphics/Rect;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "faces"
        }
    .end annotation

    const/4 p0, 0x1

    return p0
.end method

.method public onInactivate()V
    .registers 4

    .line 386
    invoke-super {p0}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onInactivate()V

    .line 387
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x2711

    if-ne v0, v2, :cond_1a

    .line 388
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->setKeyScreenLayerVisibility(Z)V

    goto :goto_24

    .line 390
    :cond_1a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/LayerManager;->setKeyScreenLayerVisibility(Z)V

    .line 392
    :goto_24
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideZoomInMic()V

    .line 393
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideSuperResolutionTemperatureWarning()V

    .line 395
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 396
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensButton()V

    .line 397
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideAdaptiveLensGuidePopup()V

    .line 398
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->resetAdaptiveLensValues()V

    .line 401
    :cond_39
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableEngineEventListeners(Z)V

    .line 402
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableListeners(Z)V

    .line 403
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableEngineCallbacks(Z)V

    .line 404
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getIndicatorManager()Lcom/sec/android/app/camera/interfaces/IndicatorManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/IndicatorManager;->hideHdr10PlusIndicator()V

    .line 406
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 407
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRunning()Z

    move-result v0

    if-nez v0, :cond_6c

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 408
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->onQuickTakeRecordingFinished()V

    .line 410
    :cond_6c
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne v0, v2, :cond_90

    .line 411
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    if-nez v0, :cond_90

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRestoreAutoTorchRequired()Z

    move-result v0

    if-eqz v0, :cond_90

    .line 412
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    iput v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousTorchForSwitchCamera:I

    .line 415
    :cond_90
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableAutoFraming(Z)V

    .line 416
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 417
    iput-boolean v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsReconnectRequiredOnStop:Z

    return-void
.end method

.method public onPreviewLayoutChanged()V
    .registers 3

    .line 422
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PAUSED:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v0, v1, :cond_13

    goto :goto_39

    .line 426
    :cond_13
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->isContainTimeIndicatorInPreview(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 429
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->getPauseTimeIndicatorBgColor(Z)I

    move-result p0

    const/4 v0, 0x0

    invoke-interface {v1, p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updatePauseRecordingLayout(IZ)V

    :cond_39
    :goto_39
    return-void
.end method

.method public onQuickTakeButtonTouchPositionChanged(FFF)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "touchX",
            "touchY",
            "ratio"
        }
    .end annotation

    .line 434
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    return-void

    .line 437
    :cond_c
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0, p3}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->changeQuickTakeLockBackgroundSize(F)V

    .line 438
    iget-object p3, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p3, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p3, p1, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->isContainQuickTakeLockArea(FF)Z

    move-result p1

    if-eqz p1, :cond_57

    .line 439
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object p2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->QUICK_TAKE_RECORDING_STATUS:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p1, p2, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    .line 440
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    sget-object p2, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;->IDLE:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    invoke-interface {p1, p2}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setQuickTakeButtonState(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;)V

    .line 441
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    new-instance p2, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$TuBG9GU6eemvSdknHXy1Qp1Gqyc;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/shootingmode/video/-$$Lambda$VideoPresenter$TuBG9GU6eemvSdknHXy1Qp1Gqyc;-><init>(Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;)V

    invoke-interface {p1, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->startQuickTakeLockAnimation(Lcom/sec/android/app/camera/shootingmode/video/VideoView$QuickTakeLockAnimationListener;)V

    .line 442
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->hideQuickTakePressEffect()V

    .line 443
    iget-wide p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->currentRecordingTime:J

    invoke-static {p0, p1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getDetailByRecordingTime(J)Ljava/lang/String;

    move-result-object p0

    const-string p1, "0281"

    invoke-static {p1, p0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_57
    return-void
.end method

.method public onQuickTakeButtonTouchUp()V
    .registers 1

    return-void
.end method

.method public onRecordPauseButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputType"
        }
    .end annotation

    .line 453
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v1, "onRecordPauseButtonClick"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    invoke-super {p0, p1}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onRecordPauseButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 455
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_19

    const-string p1, "0241"

    goto :goto_1b

    :cond_19
    const-string p1, "0202"

    :goto_1b
    const-string v1, "1"

    .line 456
    invoke-static {p1, v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 458
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    if-nez p0, :cond_37

    const-string p0, "011"

    goto :goto_39

    :cond_37
    const-string p0, "211"

    :goto_39
    invoke-static {p0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    :cond_3c
    return v0

    :cond_3d
    const/4 p0, 0x0

    return p0
.end method

.method public onRecordResumeButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputType"
        }
    .end annotation

    .line 468
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v1, "onResumeButtonClick"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-super {p0, p1}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onRecordResumeButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 470
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_19

    const-string p1, "0241"

    goto :goto_1b

    :cond_19
    const-string p1, "0202"

    :goto_1b
    const-string v1, "0"

    .line 471
    invoke-static {p1, v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 473
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    if-nez p0, :cond_37

    const-string p0, "010"

    goto :goto_39

    :cond_37
    const-string p0, "210"

    :goto_39
    invoke-static {p0}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    :cond_3c
    return v0

    :cond_3d
    const/4 p0, 0x0

    return p0
.end method

.method public onRecordStopButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputType"
        }
    .end annotation

    .line 483
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne v0, v1, :cond_13

    .line 484
    sget-object p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string p1, "onRecordStopButtonClick : Returned because switching facing"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 487
    :cond_13
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->isQuickTakeLockAnimationRunning()Z

    move-result v0

    if-nez v0, :cond_39

    .line 488
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getTotalRecordingTimeInMs()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getDetailByRecordingTime(J)Ljava/lang/String;

    move-result-object p1

    const-string v0, "0009"

    invoke-static {v0, p1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->sendSALog(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->terminateRecording()Z

    move-result p0

    return p0

    .line 491
    :cond_39
    invoke-super {p0, p1}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onRecordStopButtonClick(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z

    move-result p0

    return p0
.end method

.method public onRecordingEvent(Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingEvent;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 496
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRecordingEvent : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$RecordingManager$RecordingEvent:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingEvent;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4b

    if-eq p1, v0, :cond_30

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2b

    goto/16 :goto_193

    .line 542
    :cond_2b
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleRecordingStopped()V

    goto/16 :goto_193

    .line 533
    :cond_30
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->handleRecordingStopped()V

    .line 534
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result p1

    if-eqz p1, :cond_40

    .line 535
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->prepareVideoRecording()V

    .line 537
    :cond_40
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result p1

    if-nez p1, :cond_193

    .line 538
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    goto/16 :goto_193

    .line 499
    :cond_4b
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/sec/android/app/camera/util/AudioUtil;->isUsbMicPlugged(Landroid/content/Context;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_75

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/Engine;->getRecordingManager()Lcom/sec/android/app/camera/interfaces/RecordingManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isAudioRecordingDisabled()Z

    move-result p1

    if-nez p1, :cond_75

    .line 500
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getContext()Landroid/content/Context;

    move-result-object p1

    const v3, 0x7f120487

    invoke-static {p1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_9d

    .line 501
    :cond_75
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/sec/android/app/camera/util/AudioUtil;->isWiredMicPlugged(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_9d

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/Engine;->getRecordingManager()Lcom/sec/android/app/camera/interfaces/RecordingManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isAudioRecordingDisabled()Z

    move-result p1

    if-nez p1, :cond_9d

    .line 502
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getContext()Landroid/content/Context;

    move-result-object p1

    const v3, 0x7f120486

    invoke-static {p1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 504
    :cond_9d
    :goto_9d
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isSnapshotAvailable()Z

    move-result p1

    if-nez p1, :cond_b1

    .line 505
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    const/4 v3, 0x4

    invoke-interface {p1, v3}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->hideView(I)V

    .line 507
    :cond_b1
    sget-object p1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_FLASH_IN_WIDE_LENS:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {p1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result p1

    if-nez p1, :cond_c3

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_TORCH:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p1, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p1

    if-eq p1, v0, :cond_db

    :cond_c3
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    .line 508
    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p1

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sec/android/app/camera/util/CameraResolution;->getCamcorderPhysicalZoomRecordingAvailableFeature(ILcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result p1

    if-eqz p1, :cond_de

    .line 509
    :cond_db
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    .line 511
    :cond_de
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewOverlayLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-interface {p1, v0, v2}, Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;->setBottomBackgroundPosition(II)V

    .line 512
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getMenuLayerManager()Lcom/sec/android/app/camera/interfaces/MenuLayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/MenuLayerManager;->collapseMenu()V

    .line 513
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getQuickSettingItemList()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->refreshQuickSetting(Ljava/util/List;)V

    .line 514
    sget-object p1, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;->CAPTURING:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setCenterButtonStateForRecording(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$CenterButtonState;)V

    .line 515
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showTorchHighTemperatureWarning()V

    .line 516
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showRecordingTime()V

    .line 517
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isVideoAutoFramingButtonAvailable()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 518
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showAutoFramingRecordingGuide()V

    .line 520
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result p1

    if-eqz p1, :cond_156

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p1, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->isQuickTakeLockAnimationRunning()Z

    move-result p1

    if-nez p1, :cond_156

    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getQuickTakeButtonState()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    move-result-object p1

    sget-object v0, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;->STOPPING:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    if-ne p1, v0, :cond_156

    .line 521
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->cancelRecording()Z

    goto :goto_176

    .line 523
    :cond_156
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->sendSALogForRecording()V

    .line 524
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p1

    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result v0

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v2

    invoke-static {p1, v0, v1, v2}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogIdMap;->getScreenIdByRecordingEvent(IZZZ)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sec/android/app/camera/logging/SamsungAnalyticsLogUtil;->setSAScreenId(Ljava/lang/String;)V

    .line 526
    :goto_176
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p1

    if-nez p1, :cond_189

    .line 527
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p1, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p1

    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousBackZoomValue:I

    goto :goto_193

    .line 529
    :cond_189
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->ZOOM_VALUE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p1, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p1

    iput p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mPreviousFrontZoomValue:I

    :cond_193
    :goto_193
    return-void
.end method

.method public onRecordingMaxFileSizeReached()V
    .registers 4

    .line 551
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isProgressBarRequired()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 552
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getAttachModeManager()Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;->getRequestedRecordingSizeLimit()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updateRecordingProgressBar(J)Z

    .line 553
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1201d3

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 555
    :cond_28
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->terminateRecording()Z

    return-void
.end method

.method public onRecordingTick(JJ)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "elapsedTime",
            "fileSize"
        }
    .end annotation

    .line 560
    invoke-super {p0, p1, p2, p3, p4}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onRecordingTick(JJ)V

    .line 561
    iput-wide p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->currentRecordingTime:J

    .line 562
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isProgressBarRequired()Z

    move-result v0

    if-eqz v0, :cond_30

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_23

    .line 564
    iget-object p3, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p3, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object p4, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p4}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getAttachModeManager()Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;

    move-result-object p4

    invoke-interface {p4}, Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;->getRequestedRecordingSizeLimit()J

    move-result-wide v0

    invoke-interface {p3, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->startRecordingProgressBar(J)V

    goto :goto_30

    .line 566
    :cond_23
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {v0, p3, p4}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updateRecordingProgressBar(J)Z

    move-result p3

    if-eqz p3, :cond_30

    .line 567
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->stopRecording()Z

    :cond_30
    :goto_30
    const-wide/16 p3, 0x3e8

    .line 571
    div-long/2addr p1, p3

    const-wide/16 p3, 0x10e

    cmp-long p1, p1, p3

    if-nez p1, :cond_3c

    .line 572
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->showSuperResolutionTemperatureWarning()V

    :cond_3c
    return-void
.end method

.method protected onShutterTimerEvent(Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModePresenter$TimerEvent;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "timerEvent"
        }
    .end annotation

    .line 769
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter$1;->$SwitchMap$com$sec$android$app$camera$shootingmode$abstraction$AbstractShootingModePresenter$TimerEvent:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModePresenter$TimerEvent;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_c

    goto :goto_1a

    .line 771
    :cond_c
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    const/4 p1, -0x2

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->showView(I)V

    :goto_1a
    return-void
.end method

.method public onStartPreviewCompleted()V
    .registers 3

    .line 578
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v1, "onStartPreviewCompleted"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->setPreviewRect(Landroid/graphics/Rect;)V

    .line 580
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAutoFramingEnabled()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 581
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast p0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    invoke-interface {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->updateAutoFramingDrawingArea()V

    :cond_25
    return-void
.end method

.method public onStartPreviewPrepared(ILcom/sec/android/app/camera/interfaces/Capability;Lcom/sec/android/app/camera/interfaces/Engine$MakerSettings;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "cameraId",
            "capability",
            "makerSettings"
        }
    .end annotation

    .line 587
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v1, "onStartPreviewPrepared"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraId()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_1b

    .line 589
    sget-object v0, Lcom/samsung/android/camera/core2/MakerPublicKey;->SEM_REQUEST_CONTROL_DUAL_CAMERA_DISABLE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p3, v0, v1}, Lcom/sec/android/app/camera/interfaces/Engine$MakerSettings;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 591
    :cond_1b
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachVideoMode()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 592
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getAttachModeManager()Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext$AttachMode;->getRequestedMediaRecorderProfile()Lcom/sec/android/app/camera/interfaces/CameraContext$RequestedMediaRecorderProfile;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 593
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext$RequestedMediaRecorderProfile;->getVideoFrameRate()I

    move-result v1

    if-lez v1, :cond_4f

    .line 594
    sget-object v1, Lcom/samsung/android/camera/core2/MakerPublicKey;->REQUEST_CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v2, Landroid/util/Range;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext$RequestedMediaRecorderProfile;->getVideoFrameRate()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext$RequestedMediaRecorderProfile;->getVideoFrameRate()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-interface {p3, v1, v2}, Lcom/sec/android/app/camera/interfaces/Engine$MakerSettings;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 597
    :cond_4f
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 598
    sget-object v0, Lcom/samsung/android/camera/core2/MakerPublicKey;->SEM_REQUEST_CONTROL_ADAPTIVE_LENS_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getVideoAdaptiveLensMode()I

    move-result v1

    invoke-static {v1}, Lcom/sec/android/app/camera/util/MakerParameter;->getAdaptiveLensMode(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v0, v1}, Lcom/sec/android/app/camera/interfaces/Engine$MakerSettings;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 600
    :cond_66
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0, p1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_77

    .line 601
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getInitialFrontZoomValue()I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setInitialZoomOnStartPreview(ILcom/sec/android/app/camera/interfaces/Capability;Lcom/sec/android/app/camera/interfaces/Engine$MakerSettings;I)V

    goto :goto_82

    .line 603
    :cond_77
    invoke-interface {p2, v1}, Lcom/sec/android/app/camera/interfaces/Capability;->getScalerAvailableMinDigitalZoom(I)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getInitialBackZoomValue(F)I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->setInitialZoomOnStartPreview(ILcom/sec/android/app/camera/interfaces/Capability;Lcom/sec/android/app/camera/interfaces/Engine$MakerSettings;I)V

    :goto_82
    return-void
.end method

.method public onStartPreviewRequested()V
    .registers 3

    .line 609
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->TAG:Ljava/lang/String;

    const-string v1, "onStartPreviewRequested:[] "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isQuickTakeRecordingUnlocking()Z

    move-result v0

    if-nez v0, :cond_10

    .line 611
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->refreshZoomProperty()V

    :cond_10
    const/4 v0, 0x1

    .line 613
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->enableEngineCallbacks(Z)V

    return-void
.end method

.method public onVisibilityChanged(Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewId",
            "isVisible"
        }
    .end annotation

    .line 618
    sget-object v0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$ViewVisibilityEventManager$ViewId:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/ViewVisibilityEventManager$ViewId;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_6f

    const/4 v2, 0x2

    if-eq p1, v2, :cond_11

    goto/16 :goto_95

    :cond_11
    if-eqz p2, :cond_21

    .line 632
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideAllPopup()V

    goto :goto_53

    .line 634
    :cond_21
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRecording()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 635
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewOverlayLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;

    move-result-object p1

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getPreviewManager()Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/PreviewLayoutManager;->getPreviewLayoutRect()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-interface {p1, v2, v0}, Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;->setBottomBackgroundPosition(II)V

    goto :goto_50

    .line 637
    :cond_43
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPreviewOverlayLayerManager()Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;

    move-result-object p1

    invoke-interface {p1, v1}, Lcom/sec/android/app/camera/interfaces/PreviewOverlayLayerManager;->resetBottomBackground(Z)V

    .line 639
    :goto_50
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->hideZoomInMic()V

    :goto_53
    if-nez p2, :cond_5c

    .line 641
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isVideoAutoFramingButtonAvailable()Z

    move-result p1

    if-eqz p1, :cond_5c

    move v0, v1

    :cond_5c
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 643
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result p1

    if-eqz p1, :cond_95

    .line 644
    iput-boolean p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsHideAdaptiveLensButtonRequested:Z

    .line 645
    iget p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    iget p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensButton(II)V

    goto :goto_95

    :cond_6f
    if-eqz p2, :cond_7a

    .line 621
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1, v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->setKeyScreenLayerVisibility(Z)V

    :cond_7a
    if-nez p2, :cond_83

    .line 623
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isVideoAutoFramingButtonAvailable()Z

    move-result p1

    if-eqz p1, :cond_83

    move v0, v1

    :cond_83
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAutoFramingButton(Z)V

    .line 625
    invoke-direct {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isAdaptiveLensAvailable()Z

    move-result p1

    if-eqz p1, :cond_95

    .line 626
    iput-boolean p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsHideAdaptiveLensButtonRequested:Z

    .line 627
    iget p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensModeCondition:I

    iget p2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCurrentAdaptiveLensState:I

    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->updateAdaptiveLensButton(II)V

    :cond_95
    :goto_95
    return-void
.end method

.method public onVolumeKeyDown(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    .line 655
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VOLUME_KEY_TO:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6c

    .line 656
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-ne v0, v1, :cond_2e

    .line 657
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p0

    const p1, 0x7f12057a

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->showZoomNotSupportedToast(I)V

    return v1

    .line 659
    :cond_2e
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isZoomSupported()Z

    move-result v0

    if-nez v0, :cond_63

    .line 660
    iget-object p1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->getButtonAreaVisibleRect()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_62

    .line 661
    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object p0

    const p1, 0x7f1203d7

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->showZoomNotSupportedToast(I)V

    :cond_62
    return v1

    .line 664
    :cond_63
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isZoomAvailable()Z

    move-result v0

    if-nez v0, :cond_6c

    return v1

    .line 668
    :cond_6c
    invoke-super {p0, p1}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onVolumeKeyDown(I)Z

    move-result p0

    return p0
.end method

.method public onVolumeKeyUp(I)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    .line 673
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VOLUME_KEY_TO:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    .line 674
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-ne v0, v1, :cond_1a

    return v1

    .line 676
    :cond_1a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isZoomAvailable()Z

    move-result v0

    if-nez v0, :cond_23

    return v1

    .line 680
    :cond_23
    invoke-super {p0, p1}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->onVolumeKeyUp(I)Z

    move-result p0

    return p0
.end method

.method protected refreshKeyScreenView()V
    .registers 4

    .line 780
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->SWITCHING_FACING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne v0, v1, :cond_3a

    .line 781
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/16 v1, 0x30

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->hideView(I)V

    .line 782
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/16 v1, 0x40

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->showView(I)V

    .line 783
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getQuickSettingItemList()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->refreshQuickSetting(Ljava/util/List;)V

    goto :goto_95

    .line 784
    :cond_3a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_90

    .line 785
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getQuickTakeButtonState()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    move-result-object v0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;->PREPARING:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    if-ne v0, v2, :cond_64

    .line 786
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;->STARTING:Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->setQuickTakeButtonState(Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager$QuickTakeButtonState;)V

    .line 788
    :cond_64
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/4 v2, -0x2

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->hideView(I)V

    .line 789
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getOverlayLayerManager()Lcom/sec/android/app/camera/interfaces/OverlayLayerManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FLOATING_CAMERA_BUTTON:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    const/4 v2, 0x1

    if-ne p0, v2, :cond_8c

    move v1, v2

    :cond_8c
    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/OverlayLayerManager;->hideFloatingShutterButton(Z)V

    goto :goto_95

    .line 791
    :cond_90
    invoke-super {p0}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->refreshKeyScreenView()V

    .line 792
    iput-boolean v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mIsShownTemperatureWarning:Z

    :goto_95
    return-void
.end method

.method protected refreshZoomProperty()V
    .registers 11

    .line 798
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    .line 799
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isRecordingInProgress()Z

    move-result v1

    if-nez v1, :cond_14

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->STARTING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne v1, v2, :cond_16

    .line 800
    :cond_14
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    :cond_16
    move-object v3, v0

    .line 802
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    .line 803
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v1

    .line 804
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isZoomSupported()Z

    move-result v2

    if-eqz v2, :cond_2e8

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v4, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->VIDEO_AUTO_FRAMING:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 805
    invoke-interface {v2, v4}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v2

    const/4 v6, 0x1

    if-ne v2, v6, :cond_3a

    goto/16 :goto_2e8

    .line 807
    :cond_3a
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v2

    if-eqz v2, :cond_63

    .line 808
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-interface {v0, v1, v2, v3, p0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    goto/16 :goto_2eb

    .line 809
    :cond_63
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result v2

    if-eqz v2, :cond_9e

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    iget-object v4, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v4}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraId()I

    move-result v4

    invoke-interface {v2, v4}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isSeamlessZoomAvailable(I)Z

    move-result v2

    if-nez v2, :cond_9e

    .line 810
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v4, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2, v3, v4}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-interface {v0, v1, v2, v3, p0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    goto/16 :goto_2eb

    .line 811
    :cond_9e
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraId()I

    move-result v2

    const/16 v4, 0x14

    const-string v5, "0229"

    const-string v7, "0214"

    const-string v8, "0212"

    const-string v9, "0213"

    if-ne v2, v4, :cond_1ea

    invoke-static {v0}, Lcom/sec/android/app/camera/util/CameraResolution;->isSuperResolution(I)Z

    move-result v2

    if-nez v2, :cond_1ea

    .line 812
    invoke-static {v0}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/CameraResolution;->getCamcorderSeamlessZoomRecordingAvailableFeature(ILcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result v2

    if-nez v2, :cond_c2

    goto/16 :goto_1ea

    .line 831
    :cond_c2
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SUPER_VIDEO_STABILIZATION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v6, :cond_11b

    .line 832
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;

    move-result-object v4

    .line 833
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_ZOOM_WIDE:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getWideZoomShortcutLevel()I

    move-result v2

    invoke-interface {v4, v0, v2, v8}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 834
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_ZOOM_NORMAL:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-interface {v4, v0, v1, v9}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 835
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->SUPER_STEADY:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    move-object v5, p0

    invoke-interface/range {v0 .. v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    .line 836
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    invoke-interface {v0, v6}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->disableZoomLevelChangeAnimation(Z)V

    goto/16 :goto_2eb

    .line 837
    :cond_11b
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isTorchOnDuringRecording()Z

    move-result v0

    if-eqz v0, :cond_17e

    .line 838
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;

    move-result-object v4

    .line 839
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_ZOOM_NORMAL:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-interface {v4, v0, v1, v9}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 840
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_TELE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_149

    .line 841
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_TELE:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getTeleZoomShortcutLevel()I

    move-result v1

    invoke-interface {v4, v0, v1, v7}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 843
    :cond_149
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_SECOND_TELE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_15a

    .line 844
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_SECOND_TELE:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getSecondTeleZoomShortcutLevel()I

    move-result v1

    invoke-interface {v4, v0, v1, v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 846
    :cond_15a
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v5, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v6, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2, v3, v5, v6}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    move-object v5, p0

    invoke-interface/range {v0 .. v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    goto/16 :goto_2eb

    .line 848
    :cond_17e
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;

    move-result-object v4

    .line 849
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_WIDE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_1a1

    .line 850
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_ZOOM_WIDE:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getWideZoomShortcutLevel()I

    move-result v2

    invoke-interface {v4, v0, v2, v8}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 852
    :cond_1a1
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_ZOOM_NORMAL:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-interface {v4, v0, v1, v9}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 853
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_TELE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_1b7

    .line 854
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_TELE:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getTeleZoomShortcutLevel()I

    move-result v1

    invoke-interface {v4, v0, v1, v7}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 856
    :cond_1b7
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_SECOND_TELE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_1c8

    .line 857
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_SECOND_TELE:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->getSecondTeleZoomShortcutLevel()I

    move-result v1

    invoke-interface {v4, v0, v1, v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 859
    :cond_1c8
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v5, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v6, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2, v5, v6, v7}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    move-object v5, p0

    invoke-interface/range {v0 .. v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    goto/16 :goto_2eb

    .line 813
    :cond_1ea
    :goto_1ea
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v2

    sget-object v4, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->IDLE:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v2, v4, :cond_208

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v2

    sget-object v4, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PREPARED:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-eq v2, v4, :cond_208

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mRecordingManager:Lcom/sec/android/app/camera/interfaces/RecordingManager;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->getRecordingState()Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    move-result-object v2

    sget-object v4, Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;->PREPARING:Lcom/sec/android/app/camera/interfaces/RecordingManager$RecordingState;

    if-ne v2, v4, :cond_29e

    :cond_208
    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v4, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 814
    invoke-interface {v2, v4}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v2

    invoke-static {v2}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/CameraResolution;->getCamcorderPhysicalZoomRecordingAvailableFeature(ILcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result v1

    if-eqz v1, :cond_29e

    .line 815
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;

    move-result-object v4

    .line 816
    sget-object v1, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_WIDE:Lcom/sec/android/app/camera/interfaces/CommandId;

    # aosp-port: getMinZoomLevel(101) falls back to the primary camera's
    # capability table and returns 1000, so the 0.5x button was labelled 1x
    # and the wide dispatch below never triggered.  Fix it at 0.5x.
    const/16 v2, 0x1f4

    invoke-interface {v4, v1, v2, v8}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 817
    sget-object v1, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_NORMAL:Lcom/sec/android/app/camera/interfaces/CommandId;

    iget-object v2, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/sec/android/app/camera/interfaces/Engine;->getMinZoomLevel(I)I

    move-result v2

    invoke-interface {v4, v1, v2, v9}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 818
    sget-object v1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_TELE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v1

    if-eqz v1, :cond_260

    const/16 v1, 0x64

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isRecordingAvailableResolution(II)Z

    move-result v2

    if-eqz v2, :cond_260

    .line 819
    sget-object v2, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_TELE:Lcom/sec/android/app/camera/interfaces/CommandId;

    # aosp-port: getMinZoomLevel(100) resolves through the primary camera's
    # capability table on this provider, so the tele button was labelled 1x and
    # did nothing.  Use the shortcut level (2x, BACK_TELE_CAMERA_ZOOM_LEVEL) the
    # photo mode uses.
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModePresenter;->getTeleZoomShortcutLevel()I

    move-result v1

    invoke-interface {v4, v2, v1, v7}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 821
    :cond_260
    sget-object v1, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_BACK_SECOND_TELE_CAMERA:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v1

    if-eqz v1, :cond_27b

    const/16 v1, 0x68

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->isRecordingAvailableResolution(II)Z

    move-result v0

    if-eqz v0, :cond_27b

    .line 822
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_VIDEO_LENS_TYPE_SECOND_TELE:Lcom/sec/android/app/camera/interfaces/CommandId;

    # aosp-port: same as the tele button - use the 10x shortcut level instead of
    # the virtual camera id's min zoom.
    invoke-virtual {p0}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModePresenter;->getSecondTeleZoomShortcutLevel()I

    move-result v1

    invoke-interface {v4, v0, v1, v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 824
    :cond_27b
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v5, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v6, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2, v3, v5, v6}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    move-object v5, p0

    invoke-interface/range {v0 .. v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    goto :goto_2eb

    .line 826
    :cond_29e
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;

    move-result-object v4

    .line 827
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_CAMERA_LENS_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_CAMERA_LENS_TYPE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/android/app/camera/command/CommandIdMap;->getCommandId(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v0

    .line 828
    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/Engine;->getMinZoomLevel()I

    move-result v1

    invoke-interface {v4, v0, v1, v9}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;->add(Lcom/sec/android/app/camera/interfaces/CommandId;ILjava/lang/String;)V

    .line 829
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->getZoomManager()Lcom/sec/android/app/camera/interfaces/ZoomManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v5, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v6, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {v2, v5, v6, v7}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    move-object v5, p0

    invoke-interface/range {v0 .. v5}, Lcom/sec/android/app/camera/interfaces/ZoomManager;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    goto :goto_2eb

    .line 806
    :cond_2e8
    :goto_2e8
    invoke-super {p0}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->refreshZoomProperty()V

    :goto_2eb
    return-void
.end method

.method public startRecording()Z
    .registers 3

    const/4 v0, 0x0

    .line 685
    iput v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mTrackingAfCount:I

    const-wide/16 v0, 0x0

    .line 686
    iput-wide v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->currentRecordingTime:J

    .line 687
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getPopupLayerManager()Lcom/sec/android/app/camera/interfaces/PopupLayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/PopupLayerManager;->hideAllPopup()V

    .line 688
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mEngine:Lcom/sec/android/app/camera/interfaces/Engine;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Engine;->getRecordingManager()Lcom/sec/android/app/camera/interfaces/RecordingManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/RecordingManager;->isSwitchFacingWhileRecordingSupported()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 689
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/16 v1, 0x30

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->hideView(I)V

    goto :goto_3f

    .line 691
    :cond_30
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getLayerManager()Lcom/sec/android/app/camera/interfaces/LayerManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/LayerManager;->getKeyScreenLayerManager()Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;

    move-result-object v0

    const/16 v1, 0x32

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/KeyScreenLayerManager;->hideView(I)V

    .line 693
    :goto_3f
    iget-object v0, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mView:Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractShootingModeContract$View;

    check-cast v0, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;

    iget-object v1, p0, Lcom/sec/android/app/camera/shootingmode/video/VideoPresenter;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isResizableMode()Z

    move-result v1

    if-eqz v1, :cond_4e

    const/high16 v1, 0x3f400000    # 0.75f

    goto :goto_50

    :cond_4e
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_50
    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/shootingmode/video/VideoContract$View;->setRecordingProgressScale(F)V

    .line 694
    invoke-super {p0}, Lcom/sec/android/app/camera/shootingmode/abstraction/AbstractRecordingModePresenter;->startRecording()Z

    move-result p0

    return p0
.end method
