.class public Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "ZoomView.java"

# interfaces
.implements Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$View;
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter$ZoomShortcutClickListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnScrollChangeListener;
.implements Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView$AccessibilityActionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$ContentsItemDecoration;,
        Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$GestureListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ZoomView"

.field private static final UNSET_VALUE:I = -0x1


# instance fields
.field private mActiveAnimationId:I

.field private mAdapter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;

.field private mBarCountMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mBeforeGuideLineUpdated:Z

.field private mCenterPosArray:Landroid/util/SparseIntArray;

.field private mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

.field private mDisableLevelChangeAnimation:Z

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mIsAnimationFinished:Z

.field private mIsExtension:Z

.field private mIsScrolling:Z

.field private mOrientation:I

.field private mPositionAnimator:Landroid/animation/ValueAnimator;

.field private mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

.field private mShortcutData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/interfaces/CommandId;",
            ">;"
        }
    .end annotation
.end field

.field private mSupportUiSet:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;",
            ">;"
        }
    .end annotation
.end field

.field private mToast:Landroid/widget/Toast;

.field private mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

.field private final mZoomAreaReductionRunnable:Ljava/lang/Runnable;

.field private mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

.field private mZoomCurveDataHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;

.field private mZoomCurveHandler:Landroid/os/Handler;

.field private mZoomCurveHandlerThread:Landroid/os/HandlerThread;

.field private mZoomLevelAnimationFinishedZoomRunnable:Ljava/lang/Runnable;

.field private mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

.field private mZoomSliderMagneticEffectEnabled:Z

.field private mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

.field private final mZoomTextHideRunnable:Ljava/lang/Runnable;

.field private mZoomValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    .line 127
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 104
    const-class p1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {p1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    .line 107
    sget-object p1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->NOT_SUPPORT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    .line 108
    sget-object p1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    const/4 p1, 0x1

    .line 112
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    .line 113
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBeforeGuideLineUpdated:Z

    .line 121
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$-LRbYKUZ-ZXQ3nsLT_7BcFCirzI;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$-LRbYKUZ-ZXQ3nsLT_7BcFCirzI;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    .line 122
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$e0PXMOdp19SNrzmXQYRBxMed1q4;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$e0PXMOdp19SNrzmXQYRBxMed1q4;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    .line 123
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$VbPvHZEEiyipLvPLE4q4hGITbSU;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$VbPvHZEEiyipLvPLE4q4hGITbSU;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomLevelAnimationFinishedZoomRunnable:Ljava/lang/Runnable;

    .line 124
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticEffectEnabled:Z

    .line 128
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->makeZoomCurveHandler()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    .line 132
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 104
    const-class p1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-static {p1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    .line 107
    sget-object p1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->NOT_SUPPORT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    .line 108
    sget-object p1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    const/4 p1, 0x1

    .line 112
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    .line 113
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBeforeGuideLineUpdated:Z

    .line 121
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$-LRbYKUZ-ZXQ3nsLT_7BcFCirzI;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$-LRbYKUZ-ZXQ3nsLT_7BcFCirzI;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    .line 122
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$e0PXMOdp19SNrzmXQYRBxMed1q4;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$e0PXMOdp19SNrzmXQYRBxMed1q4;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    .line 123
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$VbPvHZEEiyipLvPLE4q4hGITbSU;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$VbPvHZEEiyipLvPLE4q4hGITbSU;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomLevelAnimationFinishedZoomRunnable:Ljava/lang/Runnable;

    .line 124
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticEffectEnabled:Z

    .line 133
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->makeZoomCurveHandler()V

    return-void
.end method

.method static synthetic access$000(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V
    .registers 1

    .line 93
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeAreaReductionMessage()V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;Landroid/view/MotionEvent;)V
    .registers 2

    .line 93
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleSingleTapUpEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static synthetic access$202(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;Z)Z
    .registers 2

    .line 93
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsScrolling:Z

    return p1
.end method

.method static synthetic access$300(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    return-object p0
.end method

.method static synthetic access$400(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)Z
    .registers 1

    .line 93
    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    return p0
.end method

.method static synthetic access$500(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V
    .registers 1

    .line 93
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->showLensButton()V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V
    .registers 2

    .line 93
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setZoomInMicBackground(I)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    return-object p0
.end method

.method static synthetic access$800(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V
    .registers 1

    .line 93
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->zoomLevelChangeAnimationFinished()V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V
    .registers 1

    .line 93
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->zoomLevelChangeAnimationStarted()V

    return-void
.end method

.method private cancelValueAnimator(Landroid/animation/ValueAnimator;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "valueAnimator",
            "needRunListener"
        }
    .end annotation

    .line 1121
    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$cKiE6iaDNlZRaIuvtIZz2Y1Tjg0;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$cKiE6iaDNlZRaIuvtIZz2Y1Tjg0;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$o8LAzAe7sl3Pvre0p1qSqu-XvnY;

    invoke-direct {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$o8LAzAe7sl3Pvre0p1qSqu-XvnY;-><init>(Z)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private changeZoomLevel(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1136
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    .line 1138
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    iget-boolean v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mDisableLevelChangeAnimation:Z

    invoke-interface {v0, p1, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onLevelButtonClick(ILcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Z)V

    .line 1139
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2a

    .line 1140
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setButtonSelectionStatus(I)V

    .line 1141
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2a

    .line 1142
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomText(I)V

    .line 1145
    :cond_2a
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_37

    .line 1146
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateShortcutButton(I)V

    :cond_37
    return-void
.end method

.method private changeZoomTextLensType()Z
    .registers 7

    .line 1156
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 1159
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getTextType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_16

    return v1

    .line 1162
    :cond_16
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setTextType(I)V

    .line 1163
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1164
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 1165
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07037c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    iput v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomMargin:I

    .line 1166
    iget-object v3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v3, v3, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v3, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1167
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setStroke(Z)V

    .line 1168
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f060052

    invoke-virtual {v4, v5, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setTextColor(I)V

    .line 1169
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f07037d

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    invoke-virtual {v0, v1, v4}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setTextSize(IF)V

    .line 1170
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->getRobotoRegular()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1171
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomButtonX:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0806c3

    invoke-virtual {p0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return v3
.end method

.method private changeZoomTextSliderType()Z
    .registers 7

    .line 1181
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 1184
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getTextType()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_16

    return v1

    .line 1187
    :cond_16
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setTextType(I)V

    .line 1188
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0804e0

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1189
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 1190
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07039c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    iput v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomMargin:I

    .line 1191
    iget-object v3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v3, v3, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v3, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1192
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setStroke(Z)V

    .line 1193
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0602ea

    invoke-virtual {v3, v4, v5}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setTextColor(I)V

    .line 1194
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07039e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setTextSize(IF)V

    .line 1195
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-static {}, Lcom/sec/android/app/camera/util/Util;->getRobotoBold()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1196
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomButtonX:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f08058e

    invoke-virtual {p0, v1, v5}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return v2
.end method

.method private changeZoomTextType()Z
    .registers 2

    .line 1206
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isZoomTextSliderTypeAvailable()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1207
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomTextSliderType()Z

    move-result p0

    return p0

    .line 1209
    :cond_b
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomTextLensType()Z

    move-result p0

    return p0
.end method

.method private checkSliderShowing()Z
    .registers 2

    .line 1214
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private convertZoomLevelToZoomRatio(I)F
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 1224
    div-int/lit8 p1, p1, 0x64

    mul-int/lit8 p1, p1, 0x64

    int-to-float p0, p1

    const/high16 p1, 0x447a0000    # 1000.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private extendArea(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomPositionType"
        }
    .end annotation

    .line 1233
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeZoomTextHideRunnable()V

    .line 1234
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    if-eqz v0, :cond_28

    .line 1235
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->checkSliderShowing()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1236
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onLensButtonToSliderChangeRequested()V

    .line 1238
    :cond_12
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isShortcutShowing()Z

    move-result v0

    if-nez v0, :cond_21

    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-eq p1, v0, :cond_21

    .line 1239
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onShortcutShowRequested()V

    .line 1241
    :cond_21
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshBackground()V

    .line 1242
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->resetZoomInMicTranslationY()V

    return-void

    :cond_28
    const/4 v0, 0x1

    .line 1245
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    .line 1246
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->resetZoomInMicTranslationY()V

    .line 1247
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomAreaExtendRequested(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V

    .line 1248
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f120609

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private findNextButtonIndexUsingZoomValue(II)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "direction",
            "zoomValue"
        }
    .end annotation

    .line 1259
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->findNextButtonIndexUsingZoomValue(II)I

    move-result p0

    return p0
.end method

.method private getBaseLineByType()F
    .registers 2

    .line 1270
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)F

    move-result p0

    return p0
.end method

.method private getBaseLineByType(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)F
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomPositionType"
        }
    .end annotation

    .line 1281
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-ne p1, v0, :cond_b

    .line 1282
    sget-object p0, Lcom/samsung/android/camera/feature/FloatTag;->SHUTTER_AREA_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {p0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result p0

    return p0

    .line 1283
    :cond_b
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->PRO:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-ne p1, v0, :cond_28

    .line 1284
    sget-object p1, Lcom/samsung/android/camera/feature/FloatTag;->BOTTOM_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {p1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07041e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    sub-float/2addr p1, v0

    return p1

    .line 1286
    :cond_28
    sget-object p0, Lcom/samsung/android/camera/feature/FloatTag;->BOTTOM_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {p0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result p0

    return p0
.end method

.method private getMaxZoomLevel(Landroid/util/SparseIntArray;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "centerArray"
        }
    .end annotation

    .line 1296
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p1, p0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p0

    return p0
.end method

.method private getScrollCorrectionValue(I)I
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scroll"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1306
    :goto_1
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_32

    .line 1307
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    .line 1309
    new-instance v2, Landroid/util/Range;

    add-int/lit8 v3, v1, -0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    add-int/lit8 v4, v1, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    .line 1310
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v2

    if-eqz v2, :cond_2f

    return v1

    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_32
    return p1
.end method

.method private getScrollValueByMotionEvent(Landroid/view/MotionEvent;)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1324
    iget v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    const/high16 v1, 0x40000000    # 2.0f

    const/16 v2, 0x5a

    if-ne v0, v2, :cond_15

    .line 1325
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    sub-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_15
    const/16 v2, -0x5a

    if-ne v0, v2, :cond_26

    .line 1327
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    sub-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    .line 1329
    :cond_26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    sub-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private getScrollValueByZoomLevel(I)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 1340
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    if-eq v0, v1, :cond_a

    return v0

    :cond_a
    const/4 v0, 0x1

    move v2, v0

    .line 1344
    :goto_c
    iget-object v3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_3a

    .line 1345
    iget-object v3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    if-le v3, p1, :cond_37

    sub-int/2addr v2, v0

    .line 1348
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    .line 1349
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    sub-int v2, v3, v0

    .line 1351
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    sub-int/2addr p0, v1

    sub-int/2addr p1, v0

    mul-int/2addr p1, p0

    .line 1352
    div-int/2addr p1, v2

    add-int/2addr v1, p1

    return v1

    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_3a
    return v1
.end method

.method private getSliderTopPosition()I
    .registers 4

    .line 1364
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1365
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1366
    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    const/16 v2, 0x5a

    if-ne v1, v2, :cond_15

    .line 1367
    iget p0, v0, Landroid/graphics/Rect;->left:I

    return p0

    :cond_15
    const/16 v2, -0x5a

    if-ne v1, v2, :cond_29

    .line 1369
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sec/android/app/camera/util/Util;->getScreenPixels(Landroid/content/Context;)Landroid/util/Size;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result p0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr p0, v0

    return p0

    .line 1371
    :cond_29
    iget p0, v0, Landroid/graphics/Rect;->top:I

    return p0
.end method

.method private getZoomLevelByScrollValue(I)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scroll"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1383
    :goto_1
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 1384
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    .line 1385
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    if-ne v2, v3, :cond_19

    return v3

    .line 1389
    :cond_19
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getScrollCorrectionValue(I)I

    move-result p1

    if-ne v2, p1, :cond_20

    return v1

    :cond_20
    if-le v2, p1, :cond_39

    if-lez v0, :cond_39

    add-int/lit8 v0, v0, -0x1

    .line 1394
    iget-object v3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    .line 1395
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    sub-int/2addr v1, v0

    sub-int/2addr v2, p0

    sub-int/2addr p1, p0

    mul-int/2addr p1, v1

    .line 1398
    div-int/2addr p1, v2

    add-int/2addr v0, p1

    return v0

    :cond_39
    sub-int/2addr v2, p1

    .line 1399
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gez v1, :cond_57

    .line 1400
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1403
    :cond_5a
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getMaxZoomLevel(Landroid/util/SparseIntArray;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    return p0
.end method

.method private getZoomValueTtsString(I)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 1413
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string p0, ""

    return-object p0

    :cond_b
    mul-int/lit8 p1, p1, 0xa

    .line 1416
    div-int/lit16 p1, p1, 0x3e8

    .line 1417
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120608

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1419
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120607

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    div-int/lit8 v5, p1, 0xa

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    rem-int/lit8 p1, p1, 0xa

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1420
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->isScrollLeftEnd()Z

    move-result v1

    const-string v2, " "

    if-eqz v1, :cond_67

    .line 1421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f1202f7

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1422
    :cond_67
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->isScrollRightEnd()Z

    move-result v1

    if-eqz v1, :cond_92

    .line 1423
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f1202f6

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1425
    :cond_92
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleButtonTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1435
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isAnimationRunning()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 1438
    :cond_8
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onTouchEventRequested()Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 1441
    :cond_11
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz v0, :cond_1c

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1c

    return v1

    .line 1444
    :cond_1c
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_35

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleSliderTransferTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v1

    :cond_35
    const/4 p0, 0x0

    return p0
.end method

.method private handleLensButtonClickEvent(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "button",
            "inputType"
        }
    .end annotation

    .line 1457
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1458
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->startBounceAnimation()V

    .line 1460
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildMenuCommand(Landroid/view/View;)Lcom/sec/android/app/camera/command/MenuCommand;

    move-result-object v0

    # aosp-port: the AOSP provider leaves the lens command table empty, so the
    # stock null check swallowed every 0.5x tap.  Force the click through; the
    # zoom presenter's level switch runs before it touches the command object.
    if-nez v0, :aosp_force_lens_click

    return-void

    :aosp_force_lens_click
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->onLensButtonClick(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;Lcom/sec/android/app/camera/interfaces/CommandId;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    return-void

    .line 1464
    :cond_14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/camera/command/EmptyCommand;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1465
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v0

    .line 1466
    invoke-direct {p0, p1, v0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->onLensButtonClick(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;Lcom/sec/android/app/camera/interfaces/CommandId;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    .line 1467
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->isSoundEffectsEnabled()Z

    move-result p1

    if-eqz p1, :cond_5a

    .line 1468
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onSALogRequested(Lcom/sec/android/app/camera/interfaces/CommandId;)V

    goto :goto_5a

    .line 1471
    :cond_33
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->isSelected()Z

    move-result p2

    .line 1472
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v0

    .line 1473
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onSALogLensTypeRequested(I)V

    .line 1474
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomLevel(I)V

    if-nez p2, :cond_5a

    .line 1475
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_5a

    .line 1476
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object p1

    int-to-float p2, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p2, v0

    invoke-static {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTtsHelper;->getTtsString(Landroid/content/Context;F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_5a
    :goto_5a
    return-void
.end method

.method private handleSingleTapUpEvent(Landroid/view/MotionEvent;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1482
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1485
    :cond_b
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->getScrollX()I

    move-result v0

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getScrollValueByMotionEvent(Landroid/view/MotionEvent;)I

    move-result p1

    add-int/2addr v0, p1

    if-gez v0, :cond_25

    .line 1487
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomLevel(I)V

    goto :goto_42

    .line 1488
    :cond_25
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getMaxZoomLevel(Landroid/util/SparseIntArray;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    if-le v0, p1, :cond_3b

    .line 1489
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getMaxZoomLevel(Landroid/util/SparseIntArray;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomLevel(I)V

    goto :goto_42

    .line 1491
    :cond_3b
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getZoomLevelByScrollValue(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomLevel(I)V

    :goto_42
    return-void
.end method

.method private handleSliderTouch(Landroid/view/MotionEvent;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1501
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_42

    const/4 v1, 0x1

    if-eq v0, v1, :cond_31

    const/4 v1, 0x2

    if-eq v0, v1, :cond_10

    const/4 p1, 0x3

    if-eq v0, p1, :cond_31

    goto :goto_45

    .line 1513
    :cond_10
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;->isScrollValueInitialized()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1514
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getWidth()I

    move-result v2

    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticEffectEnabled:Z

    invoke-virtual {v1, p1, v2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;->getScrollValue(Landroid/view/MotionEvent;IZ)I

    move-result p0

    const/4 p1, 0x0

    invoke-virtual {v0, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->scrollTo(II)V

    goto :goto_45

    .line 1516
    :cond_2d
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleSliderTouchDownEvent(Landroid/view/MotionEvent;)V

    goto :goto_45

    .line 1507
    :cond_31
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshShortcutSelect()V

    .line 1508
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->restartZoomAutoHideMessage()V

    .line 1509
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onScrollEnd()V

    .line 1510
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;->resetScrollValue()V

    goto :goto_45

    .line 1503
    :cond_42
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleSliderTouchDownEvent(Landroid/view/MotionEvent;)V

    :goto_45
    return-void
.end method

.method private handleSliderTouchDownEvent(Landroid/view/MotionEvent;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1530
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomLevelAnimationCanceled()V

    .line 1531
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->stopFling()V

    .line 1532
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getWidth()I

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;->initialize(Landroid/view/MotionEvent;II)V

    .line 1533
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onScrollStart()V

    .line 1534
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSliderShowing()Z

    move-result p1

    if-eqz p1, :cond_35

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSliderScrolling()Z

    move-result p1

    if-nez p1, :cond_35

    .line 1535
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;->SCREEN_TOUCH:Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onSALogControlZoomRequested(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    :cond_35
    return-void
.end method

.method private handleSliderTransferTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1546
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onTouchEventRequested()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_a

    return v1

    .line 1549
    :cond_a
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1550
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1551
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-gt v2, v1, :cond_27

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    cmpg-float v0, v2, v0

    if-gez v0, :cond_2f

    :cond_27
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v1, :cond_2f

    const/4 p0, 0x0

    return p0

    .line 1554
    :cond_2f
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isAnimationFinished()Z

    move-result v0

    if-nez v0, :cond_38

    .line 1555
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->cancelZoomLevelAnimation()V

    .line 1557
    :cond_38
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleSliderTouch(Landroid/view/MotionEvent;)V

    .line 1558
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_57

    .line 1559
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-ne p1, v0, :cond_4e

    .line 1560
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->showZoomShortcut()V

    .line 1561
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshBackground()V

    goto :goto_57

    .line 1562
    :cond_4e
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->PRO:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-ne p1, v0, :cond_57

    .line 1563
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshExtendPosition()V

    :cond_57
    :goto_57
    return v1
.end method

.method private handleZoomLevelChangeAnimation(II)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "zoomValue",
            "targetZoomValue"
        }
    .end annotation

    .line 1570
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->cancelValueAnimator(Landroid/animation/ValueAnimator;Z)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v2, 0x0

    aput p1, v0, v2

    aput p2, v0, v1

    .line 1572
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    .line 1573
    new-instance v1, Lcom/sec/android/app/camera/util/interpolator/SineInOut33;

    invoke-direct {v1}, Lcom/sec/android/app/camera/util/interpolator/SineInOut33;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1574
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v1, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAnimationDuration(II)I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1575
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$8U_MvcjoHaZras8P74Qvo6STOwg;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$8U_MvcjoHaZras8P74Qvo6STOwg;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1581
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$7;

    invoke-direct {v0, p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$7;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1595
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private hideViewWithAlphaAnimation(Landroid/view/View;ILjava/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "duration",
            "endAction"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I",
            "Ljava/util/function/Consumer<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1606
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 1609
    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    int-to-long v0, p2

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$zibJ6s8WIqDm7hpMLNzyeO9OCnc;

    invoke-direct {p2, p3, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$zibJ6s8WIqDm7hpMLNzyeO9OCnc;-><init>(Ljava/util/function/Consumer;Landroid/view/View;)V

    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private hideZoomShortcut(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "duration"
        }
    .end annotation

    .line 1618
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1621
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$sCwePfztaBXYwooZrxC9P8yDjVo;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$sCwePfztaBXYwooZrxC9P8yDjVo;

    invoke-direct {p0, v0, p1, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideViewWithAlphaAnimation(Landroid/view/View;ILjava/util/function/Consumer;)V

    return-void
.end method

.method private hideZoomSlider(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "duration"
        }
    .end annotation

    .line 1630
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1633
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 1636
    :cond_14
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$itRvpO_kcpqoXvxc-ybf4sirOZo;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$itRvpO_kcpqoXvxc-ybf4sirOZo;

    invoke-direct {p0, v0, p1, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideViewWithAlphaAnimation(Landroid/view/View;ILjava/util/function/Consumer;)V

    .line 1637
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-interface {p1, v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomSliderHide(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V

    return-void
.end method

.method private isAnimationRunning()Z
    .registers 2

    .line 1646
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getAlpha()F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private isShortcutShowing()Z
    .registers 2

    .line 1655
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ui"
        }
    .end annotation

    .line 1665
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    invoke-virtual {p0, p1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private isZoomTextSliderTypeAvailable()Z
    .registers 3

    .line 1674
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_NAME_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isExtend()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return p0

    .line 1677
    :cond_e
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$cKiE6iaDNlZRaIuvtIZz2Y1Tjg0(Landroid/animation/ValueAnimator;)Z
    .registers 1

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$cancelValueAnimator$13(ZLandroid/animation/ValueAnimator;)V
    .registers 2

    if-nez p0, :cond_8

    .line 1123
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 1124
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 1126
    :cond_8
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    return-void
.end method

.method static synthetic lambda$hideLensButton$3(Landroid/view/View;)V
    .registers 2

    const/4 v0, 0x4

    .line 274
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$hideViewWithAlphaAnimation$15(Ljava/util/function/Consumer;Landroid/view/View;)V
    .registers 2

    .line 1609
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$hideZoomShortcut$16(Landroid/view/View;)V
    .registers 2

    const/4 v0, 0x4

    .line 1621
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$hideZoomSlider$17(Landroid/view/View;)V
    .registers 2

    const/4 v0, 0x4

    .line 1636
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static synthetic lambda$lLyRaMCfil66Y_u4ZaM16C9fTnI(Landroid/util/SparseIntArray;)V
    .registers 1

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method private makeZoomCurveHandler()V
    .registers 3

    .line 1684
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_1d

    .line 1685
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ZoomCurveHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandlerThread:Landroid/os/HandlerThread;

    .line 1686
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 1687
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandler:Landroid/os/Handler;

    :cond_1d
    return-void
.end method

.method private needLensButtonBackground()Z
    .registers 3

    .line 1697
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 1700
    :cond_c
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p0

    const/4 v0, 0x2

    if-lt p0, v0, :cond_1c

    const/4 v1, 0x1

    :cond_1c
    return v1
.end method

.method private onLensButtonClick(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;Lcom/sec/android/app/camera/interfaces/CommandId;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "button",
            "commandId",
            "inputType"
        }
    .end annotation

    .line 1711
    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v0

    const/16 v1, 0xc8

    .line 1712
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomText(I)V

    .line 1713
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v2, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getLoggingEventId(Landroid/view/View;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p2, p1, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onLensButtonClick(ILcom/sec/android/app/camera/interfaces/CommandId;Ljava/lang/String;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z

    move-result p1

    if-nez p1, :cond_1a

    return-void

    .line 1716
    :cond_1a
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object p2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_NAME_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne p1, p2, :cond_28

    .line 1717
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setLensNameAndLevelButtonSelectionStatus(I)V

    goto :goto_2f

    .line 1719
    :cond_28
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setButtonSelectionStatus(I)V

    :goto_2f
    return-void
.end method

.method private refreshBackground()V
    .registers 4

    .line 1727
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1728
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$w5jdNZrvima9KZNehV5gt4cOWoM;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$w5jdNZrvima9KZNehV5gt4cOWoM;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_20

    .line 1730
    :cond_15
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getSliderTopPosition()I

    move-result p0

    invoke-interface {v0, v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onRefreshBackgroundRequested(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;I)V

    :goto_20
    return-void
.end method

.method private refreshShortcutSelect()V
    .registers 5

    .line 1739
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1742
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 1745
    :cond_14
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->getScrollX()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getScrollCorrectionValue(I)I

    move-result v0

    const/4 v1, 0x0

    .line 1747
    :goto_21
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_48

    .line 1748
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v2, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    check-cast v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;

    invoke-static {v2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$89jlQgv-eenDlPh5qABDsmnS-Kw;

    invoke-direct {v3, p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$89jlQgv-eenDlPh5qABDsmnS-Kw;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {v2, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    :cond_48
    return-void
.end method

.method private removeAreaReductionMessage()V
    .registers 3

    .line 1761
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1762
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_11
    return-void
.end method

.method private removeZoomTextHideRunnable()V
    .registers 3

    .line 1770
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1771
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_11
    return-void
.end method

.method private resetZoomInMicTranslationY()V
    .registers 2

    .line 1779
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1782
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 1785
    :cond_14
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setTranslationY(F)V

    return-void
.end method

.method private setInitialZoomInMicTranslationY()V
    .registers 5

    .line 1792
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1795
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    return-void

    .line 1798
    :cond_14
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-ne v0, v1, :cond_51

    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    if-nez v0, :cond_51

    .line 1799
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0704e7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070378

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr v0, v1

    .line 1800
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    sget-object v2, Lcom/samsung/android/camera/feature/FloatTag;->SHUTTER_AREA_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {v2}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result v2

    sget-object v3, Lcom/samsung/android/camera/feature/FloatTag;->BOTTOM_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {v3}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr v2, p0

    sub-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setTranslationY(F)V

    goto :goto_59

    .line 1802
    :cond_51
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setTranslationY(F)V

    :goto_59
    return-void
.end method

.method private setZoomInMicBackground(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 1812
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicBg:Landroid/widget/ImageView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    const/4 v1, 0x0

    if-le v0, p1, :cond_24

    .line 1813
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicBg:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f080742

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_36

    .line 1815
    :cond_24
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicBg:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f080743

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_36
    return-void
.end method

.method private showLensButton()V
    .registers 2

    .line 1823
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1826
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->showViewWithAlphaAnimation(Landroid/view/View;)V

    return-void
.end method

.method private showViewWithAlphaAnimation(Landroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 1835
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p0, :cond_13

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p0

    invoke-static {p0, v0}, Lcom/sec/android/app/camera/util/Util;->floatEquals(FF)Z

    move-result p0

    if-eqz p0, :cond_13

    return-void

    :cond_13
    const/4 p0, 0x0

    .line 1838
    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    const/4 p0, 0x0

    .line 1839
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 1840
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private startBaseLineAnimation(FF)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "start",
            "end"
        }
    .end annotation

    const/16 v0, 0xc8

    const/4 v1, 0x0

    .line 1879
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FFILandroid/animation/AnimatorListenerAdapter;)V

    return-void
.end method

.method private startBaseLineAnimation(FFI)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "start",
            "end",
            "duration"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1891
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FFILandroid/animation/AnimatorListenerAdapter;)V

    return-void
.end method

.method private startBaseLineAnimation(FFILandroid/animation/AnimatorListenerAdapter;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "start",
            "end",
            "duration",
            "animatorListener"
        }
    .end annotation

    .line 1852
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->cancelValueAnimator(Landroid/animation/ValueAnimator;Z)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 1854
    fill-array-data v0, :array_38

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    int-to-long v1, p3

    .line 1855
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1856
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sec/android/app/camera/util/interpolator/SineInOut60;

    invoke-direct {v1}, Lcom/sec/android/app/camera/util/interpolator/SineInOut60;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1857
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$3Yp6oQU9Y_VGKh_fjL0Qxt4TNBs;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$3Yp6oQU9Y_VGKh_fjL0Qxt4TNBs;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;FFI)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p4, :cond_31

    .line 1866
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1868
    :cond_31
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_38
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private startHandler(JLjava/util/ArrayList;Lcom/sec/android/app/camera/data/ZoomCurveItem;I)V
    .registers 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "infoList",
            "currentInfo",
            "nextIndex"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/ArrayList<",
            "Lcom/sec/android/app/camera/data/ZoomCurveItem;",
            ">;",
            "Lcom/sec/android/app/camera/data/ZoomCurveItem;",
            "I)V"
        }
    .end annotation

    .line 1895
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandler:Landroid/os/Handler;

    new-instance v7, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$mYh72psQQKnPaora0j1ym2K8Ddw;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$mYh72psQQKnPaora0j1ym2K8Ddw;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;JLjava/util/ArrayList;I)V

    .line 1920
    invoke-virtual {p4}, Lcom/sec/android/app/camera/data/ZoomCurveItem;->getNextStepDuration()I

    move-result p0

    int-to-long p0, p0

    .line 1895
    invoke-virtual {v0, v7, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private stopZoomCurveHandler()V
    .registers 5

    const-string v0, "ZoomView"

    const-string/jumbo v1, "stopZoomCurveHandler - start"

    .line 1927
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1928
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandlerThread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_34

    .line 1929
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 1931
    :try_start_f
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->join()V
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_14} :catch_15

    goto :goto_31

    :catch_15
    move-exception v1

    .line 1933
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "stopZoomCurveHandler : interrupted - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_31
    const/4 v1, 0x0

    .line 1935
    iput-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandlerThread:Landroid/os/HandlerThread;

    :cond_34
    const-string/jumbo p0, "stopZoomCurveHandler - end"

    .line 1937
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private updateLensButtonBackground(III)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "blackAreaBottomPosition",
            "resLightId",
            "resDarkId"
        }
    .end annotation

    .line 1948
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    const/4 v1, 0x0

    if-le v0, p1, :cond_29

    .line 1949
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 1950
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p3, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setChildBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_40

    .line 1952
    :cond_29
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 1953
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p2, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setChildBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_40
    return-void
.end method

.method private updateLensButtonBackground(IZII)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "blackAreaBottomPosition",
            "isExtend",
            "resLightId",
            "resDarkId"
        }
    .end annotation

    .line 1966
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    const/4 v1, 0x0

    if-eqz p2, :cond_35

    .line 1967
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->isDarkMode()Z

    move-result v2

    if-eqz v2, :cond_35

    if-ge v0, p1, :cond_35

    .line 1968
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 1969
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p3, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setChildBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_63

    :cond_35
    if-nez p2, :cond_63

    .line 1970
    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->isDarkMode()Z

    move-result p2

    if-nez p2, :cond_63

    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getHeight()I

    move-result p2

    add-int/2addr v0, p2

    if-le v0, p1, :cond_63

    .line 1971
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 1972
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p4, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setChildBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_63
    :goto_63
    return-void
.end method

.method private updateLensListBackground(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 1982
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    const/4 v1, 0x0

    if-le v0, p1, :cond_2c

    .line 1983
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 1984
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f080916

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_46

    .line 1986
    :cond_2c
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 1987
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f080917

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_46
    return-void
.end method

.method private updateLensListBackground(IZ)V
    .registers 6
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

    .line 1998
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    const/4 v1, 0x0

    if-eqz p2, :cond_38

    .line 1999
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->isDarkMode()Z

    move-result v2

    if-eqz v2, :cond_38

    if-ge v0, p1, :cond_38

    .line 2000
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 2001
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f080917

    invoke-virtual {p0, p2, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_69

    :cond_38
    if-nez p2, :cond_69

    .line 2002
    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->isDarkMode()Z

    move-result p2

    if-nez p2, :cond_69

    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getHeight()I

    move-result p2

    add-int/2addr v0, p2

    if-le v0, p1, :cond_69

    .line 2003
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setDarkMode(Z)V

    .line 2004
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f080916

    invoke-virtual {p0, p2, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_69
    :goto_69
    return-void
.end method

.method private zoomLevelChangeAnimationFinished()V
    .registers 2

    .line 2009
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->restartZoomAutoHideMessage()V

    .line 2010
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomLevelChangeAnimationEnd()V

    const/4 v0, 0x0

    .line 2011
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    .line 2012
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshShortcutSelect()V

    const/4 v0, 0x1

    .line 2013
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    return-void
.end method

.method private zoomLevelChangeAnimationStarted()V
    .registers 2

    const/4 v0, 0x0

    .line 2017
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    const/4 v0, 0x1

    .line 2018
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    .line 2019
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomLevelChangeAnimationStart()V

    return-void
.end method


# virtual methods
.method public cancelZoomLevelAnimation()V
    .registers 2

    const/4 v0, 0x0

    .line 138
    iput v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mActiveAnimationId:I

    .line 139
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->zoomLevelChangeAnimationFinished()V

    .line 140
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomLevelAnimationCanceled()V

    return-void
.end method

.method public changeLensButton(ILcom/sec/android/app/camera/interfaces/CameraContext$InputType;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "direction",
            "inputType",
            "zoomValue"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    if-eq p1, v1, :cond_8

    const/4 v1, 0x4

    if-eq p1, v1, :cond_8

    return v0

    .line 149
    :cond_8
    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;->BIXBY_COMMAND:Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    const/4 v2, -0x1

    if-ne p2, v1, :cond_18

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v3, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v1, v3, :cond_18

    .line 150
    invoke-direct {p0, p1, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->findNextButtonIndexUsingZoomValue(II)I

    move-result p3

    goto :goto_19

    :cond_18
    move p3, v2

    :goto_19
    if-ne p3, v2, :cond_26

    .line 153
    iget-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p3, p3, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p3, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->findNextButtonIndex(I)I

    move-result p3

    if-ne p3, v2, :cond_26

    return v0

    .line 158
    :cond_26
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p1, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    .line 159
    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setSoundEffectsEnabled(Z)V

    .line 160
    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleLensButtonClickEvent(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    const/4 p0, 0x1

    .line 161
    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setSoundEffectsEnabled(Z)V

    return p0
.end method

.method public clear()V
    .registers 3

    .line 167
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 168
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->stopZoomCurveHandler()V

    .line 169
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->cancelValueAnimator(Landroid/animation/ValueAnimator;Z)V

    .line 170
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomValueAnimator:Landroid/animation/ValueAnimator;

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->cancelValueAnimator(Landroid/animation/ValueAnimator;Z)V

    .line 171
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mShortcutData:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$TPffpDn-tWPIjZcxSYqj5EAuhwY;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$TPffpDn-tWPIjZcxSYqj5EAuhwY;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 172
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBarCountMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$G3VO6i5alrg7FiPAMM2r6cR9dDk;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$G3VO6i5alrg7FiPAMM2r6cR9dDk;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 173
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$lLyRaMCfil66Y_u4ZaM16C9fTnI;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$lLyRaMCfil66Y_u4ZaM16C9fTnI;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 174
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveDataHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$SLL8VoOveRt6kOJSsQfi8fNS8BQ;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$SLL8VoOveRt6kOJSsQfi8fNS8BQ;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 175
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$3FmfigNzjSJWKI17GsB5cTYtY4U;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$3FmfigNzjSJWKI17GsB5cTYtY4U;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 176
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->clear()V

    .line 177
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$TdK2UXz7EYpCur_iNzKbNdtm0Zs;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$TdK2UXz7EYpCur_iNzKbNdtm0Zs;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;
    .registers 1

    .line 190
    new-instance p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensDataList;

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensDataList;-><init>()V

    return-object p0
.end method

.method public disableZoomLevelChangeAnimation(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "disable"
        }
    .end annotation

    .line 195
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mDisableLevelChangeAnimation:Z

    return-void
.end method

.method public enableTouchEvent()V
    .registers 4

    .line 200
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$GestureListener;

    invoke-direct {v2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$GestureListener;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mGestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method public extendArea()V
    .registers 2

    .line 205
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->extendArea(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V

    return-void
.end method

.method public extendNormalPositionArea()V
    .registers 3

    .line 210
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-eq v0, v1, :cond_1b

    .line 211
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FF)V

    .line 213
    :cond_1b
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->extendArea(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V

    return-void
.end method

.method public getButtonAreaVisibleRect()Landroid/graphics/Rect;
    .registers 4

    .line 218
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 219
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 220
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->middleArea:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    :cond_16
    return-object v0
.end method

.method public getLensButtonVisibleRect(Lcom/sec/android/app/camera/interfaces/CommandId;)Landroid/graphics/Rect;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lensCommandId"
        }
    .end annotation

    .line 227
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getLensButtonVisibleRect(Lcom/sec/android/app/camera/interfaces/CommandId;)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method public handleGestureEvent(ILcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "direction",
            "inputType"
        }
    .end annotation

    .line 232
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 235
    :cond_8
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;->isAngleAvailable()Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 238
    :cond_11
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onGestureEventRequested(ILcom/sec/android/app/camera/interfaces/CameraContext$InputType;)Z

    move-result p0

    return p0
.end method

.method public handleKeyDownEvent(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->NOT_SUPPORT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v0, v1, :cond_7

    return-void

    .line 246
    :cond_7
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSliderShowing()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 247
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;->VOLUME_KEY:Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onSALogControlZoomRequested(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    goto :goto_1c

    .line 249
    :cond_15
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;->VOLUME_KEY:Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onSALogStartToZoomRequested(Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    .line 251
    :goto_1c
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeAreaReductionMessage()V

    const/4 v0, 0x1

    .line 252
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    .line 253
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    if-nez v0, :cond_2a

    .line 254
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->extendNormalPositionArea()V

    .line 256
    :cond_2a
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomKeyDownRequested(I)V

    return-void
.end method

.method public handleKeyUpEvent(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->NOT_SUPPORT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v0, v1, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x0

    .line 264
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    .line 265
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->restartZoomAutoHideMessage()V

    .line 266
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomKeyUpRequested(I)V

    return-void
.end method

.method public hideLensButton()V
    .registers 4

    .line 271
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 274
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/16 v1, 0x64

    sget-object v2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$iai9Oehrfn26Tzg9ol5YdO5dEeQ;->INSTANCE:Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$iai9Oehrfn26Tzg9ol5YdO5dEeQ;

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideViewWithAlphaAnimation(Landroid/view/View;ILjava/util/function/Consumer;)V

    return-void
.end method

.method public hideZoomInMic()V
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicCircle:Lcom/sec/android/app/camera/widget/ShutterProgressWheel;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/widget/ShutterProgressWheel;->setVisibility(I)V

    .line 280
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public hideZoomText(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "duration"
        }
    .end annotation

    .line 285
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 288
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 291
    :cond_14
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 292
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 293
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-long v1, p1

    .line 294
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$_DnYfbjIPHTkDl_i1OArXT0miZE;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$_DnYfbjIPHTkDl_i1OArXT0miZE;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    .line 295
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method public horizontalScrollSlider(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "amount"
        }
    .end annotation

    .line 303
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->scrollBy(II)V

    return-void
.end method

.method public initialize()V
    .registers 3

    .line 308
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveDataHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;

    if-nez v0, :cond_b

    .line 309
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;

    invoke-direct {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveDataHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;

    .line 311
    :cond_b
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    if-nez v0, :cond_1a

    .line 312
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    :cond_1a
    return-void
.end method

.method public initializeLensBackground(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->isLaidOut()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 319
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setLensBackground(I)V

    goto :goto_1e

    .line 321
    :cond_e
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$1;

    invoke-direct {v1, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$1;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :goto_1e
    return-void
.end method

.method public initializeShortcutBackground(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 333
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->isLaidOut()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 334
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setShortcutBackground(I)V

    goto :goto_1e

    .line 336
    :cond_e
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$2;

    invoke-direct {v1, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$2;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :goto_1e
    return-void
.end method

.method public initializeShortcutList()V
    .registers 5

    .line 348
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 351
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->removeAllViews()V

    .line 352
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setHasFixedSize(Z)V

    .line 353
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 354
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getItemDecorationCount()I

    move-result v0

    if-nez v0, :cond_40

    .line 355
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$ContentsItemDecoration;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$ContentsItemDecoration;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$1;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 357
    :cond_40
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mAdapter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public initializeSlider()V
    .registers 4

    .line 363
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 366
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->clearBarRangeArray()V

    .line 367
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->removeAllViews()V

    .line 368
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 369
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mShortcutData:Ljava/util/List;

    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBarCountMap:Ljava/util/Map;

    invoke-virtual {v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->initialize(Ljava/util/List;Ljava/util/Map;)Landroid/util/SparseIntArray;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    .line 370
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomShortcutDataPrepared(Landroid/util/SparseIntArray;)V

    .line 371
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;->setAreaStartValueArray(Landroid/util/SparseIntArray;)V

    .line 373
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$5CEv3zCrOGdYSqPP1Q12j8X-Fg8;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$5CEv3zCrOGdYSqPP1Q12j8X-Fg8;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 383
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 384
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$3;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$3;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setScrollEventListener(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView$ScrollEventListener;)V

    .line 396
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setAccessibilityScrollActionListener(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView$AccessibilityActionListener;)V

    return-void
.end method

.method public isAnimationFinished()Z
    .registers 1

    .line 401
    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    return p0
.end method

.method public isExtend()Z
    .registers 1

    .line 406
    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    return p0
.end method

.method public isScaleZoomSupported()Z
    .registers 3

    .line 411
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-eq v0, v1, :cond_f

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne p0, v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method public isSliderScrolling()Z
    .registers 1

    .line 416
    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsScrolling:Z

    return p0
.end method

.method public isSliderShowing()Z
    .registers 1

    .line 421
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public isZoomAvailable()Z
    .registers 1

    .line 426
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;->isZoomAvailable()Z

    move-result p0

    return p0
.end method

.method public isZoomSupported()Z
    .registers 1

    .line 431
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;->isZoomSupported()Z

    move-result p0

    return p0
.end method

.method public synthetic lambda$clear$2$ZoomView(Landroid/os/Handler;)V
    .registers 3

    .line 178
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 179
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 181
    :cond_d
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 182
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_1a
    return-void
.end method

.method public synthetic lambda$handleZoomLevelChangeAnimation$14$ZoomView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 1576
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1577
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onAnimationValueChanged(I)V

    .line 1578
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->scrollSlider(I)V

    .line 1579
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomText(I)V

    return-void
.end method

.method public synthetic lambda$hideZoomText$4$ZoomView()V
    .registers 3

    .line 296
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setVisibility(I)V

    .line 297
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomTextType()Z

    return-void
.end method

.method public synthetic lambda$initializeSlider$5$ZoomView(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 374
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onTouchEventRequested()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_a

    return v0

    .line 377
    :cond_a
    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleSliderTouch(Landroid/view/MotionEvent;)V

    .line 378
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz p0, :cond_14

    .line 379
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_14
    return v0
.end method

.method public synthetic lambda$new$0$ZoomView()V
    .registers 2

    const/4 v0, 0x0

    .line 122
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomText(I)V

    return-void
.end method

.method public synthetic lambda$new$1$ZoomView()V
    .registers 1

    .line 123
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->zoomLevelChangeAnimationFinished()V

    return-void
.end method

.method public synthetic lambda$onOrientationChanged$6$ZoomView(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;)V
    .registers 2

    .line 467
    iget p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;->setOrientation(I)V

    return-void
.end method

.method public synthetic lambda$refreshBackground$18$ZoomView()V
    .registers 3

    .line 1728
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getSliderTopPosition()I

    move-result p0

    invoke-interface {v0, v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onRefreshBackgroundRequested(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;I)V

    return-void
.end method

.method public synthetic lambda$refreshLensButton$7$ZoomView(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 622
    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleButtonTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p0, 0x0

    return p0
.end method

.method public synthetic lambda$refreshShortcutSelect$19$ZoomView(ILcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;)V
    .registers 5

    .line 1749
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    iget-object v0, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;->zoomItem:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;->getValue()I

    move-result v0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    if-eq p0, v1, :cond_19

    .line 1751
    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;->zoomItem:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;

    if-ne p1, p0, :cond_15

    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    invoke-virtual {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;->setSelected(Z)V

    :cond_19
    return-void
.end method

.method public synthetic lambda$showZoomText$8$ZoomView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 927
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 928
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setScaleX(F)V

    .line 929
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setScaleY(F)V

    return-void
.end method

.method public synthetic lambda$startBaseLineAnimation$20$ZoomView()V
    .registers 1

    .line 1860
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onBottomGuideLineChanged()V

    return-void
.end method

.method public synthetic lambda$startBaseLineAnimation$21$ZoomView(FFILandroid/animation/ValueAnimator;)V
    .registers 6

    .line 1858
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    sub-float/2addr p2, p1

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Float;

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    mul-float/2addr p2, p4

    add-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroidx/constraintlayout/widget/Guideline;->setGuidelinePercent(F)V

    if-nez p3, :cond_1f

    .line 1860
    new-instance p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$QcahZun6xMqkm5DIJoN7RYJSdzQ;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$QcahZun6xMqkm5DIJoN7RYJSdzQ;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->post(Ljava/lang/Runnable;)Z

    goto :goto_24

    .line 1862
    :cond_1f
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onBottomGuideLineChanged()V

    :goto_24
    return-void
.end method

.method public synthetic lambda$startHandler$22$ZoomView(I)V
    .registers 2

    .line 1907
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->scrollSlider(I)V

    .line 1908
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomText(I)V

    return-void
.end method

.method public synthetic lambda$startHandler$23$ZoomView(I)V
    .registers 4

    .line 1914
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v0, v1, :cond_9

    .line 1915
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomValue(I)V

    .line 1917
    :cond_9
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->zoomLevelChangeAnimationFinished()V

    return-void
.end method

.method public synthetic lambda$startHandler$24$ZoomView(JLjava/util/ArrayList;I)V
    .registers 12

    .line 1896
    iget v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mActiveAnimationId:I

    int-to-long v0, v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_8

    return-void

    .line 1899
    :cond_8
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    if-eqz v0, :cond_12

    .line 1900
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomLevelAnimationFinishedZoomRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1903
    :cond_12
    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/sec/android/app/camera/data/ZoomCurveItem;

    .line 1904
    invoke-virtual {v5}, Lcom/sec/android/app/camera/data/ZoomCurveItem;->getZoomRatio()F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 1905
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onAnimationValueChanged(I)V

    .line 1906
    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$UGL4cQd-YcUG62vSDv3eu-YXDnA;

    invoke-direct {v1, p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$UGL4cQd-YcUG62vSDv3eu-YXDnA;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->post(Ljava/lang/Runnable;)Z

    .line 1910
    invoke-virtual {v5}, Lcom/sec/android/app/camera/data/ZoomCurveItem;->getNextStepDuration()I

    move-result v1

    if-eqz v1, :cond_43

    add-int/lit8 v6, p4, 0x1

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p4

    if-ge v6, p4, :cond_43

    move-object v1, p0

    move-wide v2, p1

    move-object v4, p3

    .line 1911
    invoke-direct/range {v1 .. v6}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startHandler(JLjava/util/ArrayList;Lcom/sec/android/app/camera/data/ZoomCurveItem;I)V

    goto :goto_4b

    .line 1913
    :cond_43
    new-instance p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$HkYweKzbrsAP_wzOGYyF1XFyzC4;

    invoke-direct {p1, p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$HkYweKzbrsAP_wzOGYyF1XFyzC4;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->post(Ljava/lang/Runnable;)Z

    :goto_4b
    return-void
.end method

.method public synthetic lambda$updateShortcutButton$9$ZoomView(FLcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;)V
    .registers 4

    .line 1025
    iget-object v0, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;->zoomItem:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;->zoomItem:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;->getValue()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->convertZoomLevelToZoomRatio(I)F

    move-result p0

    cmpl-float p0, p0, p1

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;->setSelected(Z)V

    return-void
.end method

.method public synthetic lambda$updateZoomInMicBackground$10$ZoomView(I)V
    .registers 2

    .line 1032
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomInMicBackground(I)V

    return-void
.end method

.method public synthetic lambda$updateZoomText$11$ZoomView(I)V
    .registers 9

    .line 1060
    sget-object v0, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    div-int/lit8 v3, p1, 0x64

    mul-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "%.1f"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1061
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getTextType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_87

    .line 1062
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const/4 v3, -0x2

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1063
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v2, v2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v2, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getPrefixName(I)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_7f

    .line 1066
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    new-array v3, v1, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u200e"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, p1, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1067
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1068
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 1069
    new-instance v4, Landroid/text/style/StyleSpan;

    invoke-direct {v4, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v3

    const/16 v1, 0x12

    invoke-virtual {v2, v4, v3, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1070
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {v0, v2}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setText(Ljava/lang/CharSequence;)V

    move-object v0, p1

    goto :goto_b0

    .line 1072
    :cond_7f
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b0

    :cond_87
    const/16 v1, 0x2710

    if-ge p1, v1, :cond_93

    .line 1075
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f07039b

    goto :goto_9a

    :cond_93
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f07036b

    :goto_9a
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    .line 1076
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomText:Lcom/sec/android/app/camera/widget/StrokedTextView;

    invoke-virtual {v1, v0}, Lcom/sec/android/app/camera/widget/StrokedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1077
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    float-to-int p1, p1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1080
    :goto_b0
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$6;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$6;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {p1, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1087
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f120608

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public synthetic lambda$updateZoomTextBackground$12$ZoomView(I)V
    .registers 2

    .line 1097
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomTextBackground(I)V

    return-void
.end method

.method public makeShortcutAdapter()V
    .registers 4

    .line 436
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mShortcutData:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mAdapter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;

    .line 437
    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;->setZoomShortcutButtonClickListener(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter$ZoomShortcutClickListener;)V

    .line 438
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mAdapter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;

    iget p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;->setOrientation(I)V

    return-void
.end method

.method public onAccessibilityFocus()V
    .registers 1

    .line 443
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onAccessibilityFocusRequested()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 448
    check-cast p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;->VIEW_CLICK:Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;

    invoke-direct {p0, p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleLensButtonClickEvent(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;Lcom/sec/android/app/camera/interfaces/CameraContext$InputType;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ev"
        }
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    if-eqz v0, :cond_12

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onTouchEventRequested()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    return v1

    .line 456
    :cond_12
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onOrientationChanged(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "orientation"
        }
    .end annotation

    .line 461
    iput p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    .line 462
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticScrollHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomSliderMagneticScrollHelper;->onOrientationChanged(I)V

    .line 463
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 464
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->onOrientationChanged(I)V

    .line 466
    :cond_16
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 467
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mAdapter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutAdapter;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$L1ZxJu2ZhWg90WyR7ymTfef22Lo;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$L1ZxJu2ZhWg90WyR7ymTfef22Lo;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    const/4 v0, 0x0

    .line 468
    :goto_2d
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_46

    .line 469
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    int-to-float v2, p1

    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/AnimationUtil;->rotationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 472
    :cond_46
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_60

    .line 473
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setRotation(F)V

    .line 475
    :cond_60
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/sec/android/app/camera/util/AnimationUtil;->rotationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;

    return-void
.end method

.method public onScrollBackward()V
    .registers 2

    .line 480
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/VoiceAssistantManager;->isTtsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    const/4 v0, 0x1

    .line 483
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    .line 484
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onScrollBackwardRequested()V

    const/4 v0, 0x0

    .line 485
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    return-void
.end method

.method public onScrollChange(Landroid/view/View;IIII)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "scrollX",
            "scrollY",
            "oldScrollX",
            "oldScrollY"
        }
    .end annotation

    if-gez p2, :cond_3

    return-void

    .line 493
    :cond_3
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_e

    return-void

    .line 496
    :cond_e
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->isIgnoreScrollEvent()Z

    move-result p1

    if-eqz p1, :cond_19

    return-void

    .line 500
    :cond_19
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getWidth()I

    move-result p3

    sub-int/2addr p1, p3

    if-ne p2, p1, :cond_2f

    .line 501
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCenterPosArray:Landroid/util/SparseIntArray;

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getMaxZoomLevel(Landroid/util/SparseIntArray;)I

    move-result p1

    goto :goto_33

    .line 503
    :cond_2f
    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getZoomLevelByScrollValue(I)I

    move-result p1

    :goto_33
    if-gez p1, :cond_36

    return-void

    .line 508
    :cond_36
    iget-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p3, p3, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    invoke-virtual {p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->addBarRangeData()V

    .line 509
    iget-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p3, p2, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onScrollChanged(II)V

    .line 510
    iget-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p3, p3, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    invoke-virtual {p3, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->getHapticPattern(I)Ljava/util/List;

    move-result-object p2

    .line 511
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_5c

    .line 512
    iget-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    const/4 p4, 0x0

    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;

    invoke-interface {p3, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onReachZoomBar(Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;)V

    .line 514
    :cond_5c
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomText(I)V

    return-void
.end method

.method public onScrollForward()V
    .registers 2

    .line 519
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/VoiceAssistantManager;->isTtsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    const/4 v0, 0x1

    .line 522
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    .line 523
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onScrollForwardRequested()V

    const/4 v0, 0x0

    .line 524
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setIgnoreScrollEvent(Z)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "event"
        }
    .end annotation

    .line 529
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onTouchEventRequested()Z

    move-result p1

    if-nez p1, :cond_a

    const/4 p0, 0x1

    return p0

    .line 532
    :cond_a
    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleButtonTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onVisibilityAggregated(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isVisible"
        }
    .end annotation

    .line 537
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onVisibilityAggregated(Z)V

    .line 538
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeAreaReductionMessage()V

    if-eqz p1, :cond_b

    .line 540
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->reduceArea()V

    :cond_b
    return-void
.end method

.method public onZoomShortcutClick(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 546
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 549
    :cond_b
    instance-of v0, p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;

    if-eqz v0, :cond_25

    .line 550
    move-object v0, p1

    check-cast v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutButton;->getValue()I

    move-result v0

    .line 551
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomLevel(I)V

    .line 552
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/sec/android/app/camera/util/ViewPropertyAnimatorHelper;->startDefaultBounceAnimation(Landroid/content/Context;Landroid/view/View;)V

    .line 553
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onSALogShortCutRequested(I)V

    :cond_25
    return-void
.end method

.method public reduceArea()V
    .registers 7

    .line 559
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    const/4 v1, 0x0

    if-nez v0, :cond_9

    .line 560
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomText(I)V

    return-void

    .line 563
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType()F

    move-result v2

    const/16 v3, 0xc8

    new-instance v4, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$4;

    invoke-direct {v4, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$4;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-direct {p0, v0, v2, v3, v4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FFILandroid/animation/AnimatorListenerAdapter;)V

    .line 573
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_31

    const/4 v0, 0x1

    goto :goto_32

    :cond_31
    move v0, v1

    :goto_32
    const/16 v2, 0x64

    if-eqz v0, :cond_38

    move v3, v1

    goto :goto_39

    :cond_38
    move v3, v2

    .line 574
    :goto_39
    invoke-direct {p0, v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomSlider(I)V

    if-eqz v0, :cond_40

    move v3, v1

    goto :goto_41

    :cond_40
    move v3, v2

    .line 575
    :goto_41
    invoke-direct {p0, v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomShortcut(I)V

    if-eqz v0, :cond_47

    move v2, v1

    .line 576
    :cond_47
    invoke-virtual {p0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomText(I)V

    .line 577
    iput-boolean v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    return-void
.end method

.method public refreshChildViewVisibility()V
    .registers 4

    .line 582
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_1b

    .line 583
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setVisibility(I)V

    .line 584
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setAlpha(F)V

    .line 586
    :cond_1b
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 587
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 588
    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mGestureDetector:Landroid/view/GestureDetector;

    .line 590
    :cond_2f
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 591
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setVisibility(I)V

    .line 593
    :cond_40
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    .line 594
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setVisibility(I)V

    :cond_51
    return-void
.end method

.method public refreshExtendPosition()V
    .registers 3

    .line 600
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    sget-object v1, Lcom/samsung/android/camera/feature/FloatTag;->BOTTOM_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FF)V

    .line 601
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshBackground()V

    return-void
.end method

.method public refreshLensButton(Ljava/util/List;Lcom/sec/android/app/camera/data/ZoomDefaultValue;Landroid/util/SparseArray;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "buttonList",
            "defaultValue",
            "commandArray"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;",
            ">;",
            "Lcom/sec/android/app/camera/data/ZoomDefaultValue;",
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/command/MenuCommand;",
            ">;)V"
        }
    .end annotation

    .line 607
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->LENS:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 610
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    const/4 v1, 0x0

    .line 611
    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setVisibility(I)V

    .line 612
    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 613
    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setOrientation(I)V

    .line 614
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {v0, p0, p1, p3, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->updateData(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V

    goto :goto_3d

    .line 616
    :cond_22
    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->initialize()V

    .line 617
    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setOrientation(I)V

    .line 618
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {v0, v1, p1, p3, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->makeAdapter(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V

    .line 619
    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setButtonTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 620
    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setButtonClickListener(Landroid/view/View$OnClickListener;)V

    .line 621
    new-instance p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$jYEeA0QEhDzUUrVsn42yELqtBdU;

    invoke-direct {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$jYEeA0QEhDzUUrVsn42yELqtBdU;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :goto_3d
    return-void
.end method

.method public refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "supportUiSet",
            "zoomPositionType",
            "zoomAvailabilityChecker"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;",
            "Ljava/util/EnumSet<",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;",
            ">;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;",
            ")V"
        }
    .end annotation

    .line 630
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->createLensDataHolder()Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    return-void
.end method

.method public refreshProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "supportUiSet",
            "zoomPositionType",
            "zoomLensDataHolder",
            "zoomAvailabilityChecker"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;",
            "Ljava/util/EnumSet<",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;",
            ">;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomLensDataHolder;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;",
            ")V"
        }
    .end annotation

    .line 635
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBeforeGuideLineUpdated:Z

    if-eqz v0, :cond_12

    .line 636
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-direct {p0, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)F

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/Guideline;->setGuidelinePercent(F)V

    const/4 v0, 0x0

    .line 637
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBeforeGuideLineUpdated:Z

    .line 639
    :cond_12
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

    invoke-virtual {v0, p5}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;->setZoomAvailabilityChecker(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomAvailabilityChecker;)V

    .line 640
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    check-cast p4, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensDataList;

    invoke-virtual {p4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensDataList;->getList()Ljava/util/List;

    move-result-object p4

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onRefreshPropertyRequested(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;Ljava/util/List;)V

    return-void
.end method

.method public removeLensButton()V
    .registers 6

    .line 645
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_23

    .line 646
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    new-instance v3, Lcom/sec/android/app/camera/data/ZoomDefaultValue;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4, v4}, Lcom/sec/android/app/camera/data/ZoomDefaultValue;-><init>(III)V

    invoke-virtual {v0, p0, v1, v2, v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->updateData(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V

    :cond_23
    return-void
.end method

.method public removeZoomAutoHideMessage()V
    .registers 1

    .line 652
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeAreaReductionMessage()V

    return-void
.end method

.method public resetBaseLine(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "duration"
        }
    .end annotation

    .line 657
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType()F

    move-result v1

    invoke-direct {p0, v0, v1, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FFI)V

    return-void
.end method

.method public resetChildView()V
    .registers 2

    .line 662
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 665
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomSlider(I)V

    .line 666
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomShortcut(I)V

    .line 667
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->hideZoomText(I)V

    .line 668
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->showLensButton()V

    .line 669
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    return-void
.end method

.method public resetLocalVariable()V
    .registers 3

    const/4 v0, 0x0

    .line 674
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    .line 675
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsScrolling:Z

    const/4 v1, 0x1

    .line 676
    iput-boolean v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsAnimationFinished:Z

    .line 677
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mDisableLevelChangeAnimation:Z

    return-void
.end method

.method public resetZoomPositionType()V
    .registers 3

    .line 682
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->NORMAL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    .line 683
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FF)V

    return-void
.end method

.method public restartZoomAutoHideMessage()V
    .registers 4

    .line 688
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeZoomTextHideRunnable()V

    .line 689
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 690
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 692
    :cond_14
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/VoiceAssistantManager;->isTtsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1f

    return-void

    .line 695
    :cond_1f
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomAreaReductionRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0194

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public restartZoomTextHideRunnable()V
    .registers 4

    .line 700
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 701
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 703
    :cond_11
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/VoiceAssistantManager;->isTtsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    return-void

    .line 706
    :cond_1c
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomTextHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0194

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public scrollSlider(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 711
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 714
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 717
    :cond_14
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getScrollValueByZoomLevel(I)I

    move-result v0

    if-gez v0, :cond_23

    const-string p0, "ZoomView"

    const-string/jumbo p1, "translateZoomSlider, scroll value is wrong."

    .line 719
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 722
    :cond_23
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setScrollX(I)V

    .line 723
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomText(I)V

    return-void
.end method

.method public setIgnoreScrollEvent(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 728
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setIgnoreScrollEvent(Z)V

    return-void
.end method

.method public setLensBackground(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 733
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->needLensButtonBackground()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 734
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 737
    :cond_f
    sget-object v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$8;->$SwitchMap$com$sec$android$app$camera$interfaces$ZoomManager$ZoomCategory:[I

    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_52

    .line 756
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_50

    .line 751
    :pswitch_24
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f08091b

    const v1, 0x7f08091a

    .line 752
    invoke-direct {p0, p1, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensButtonBackground(III)V

    goto :goto_50

    .line 747
    :pswitch_35
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f08091e

    const v1, 0x7f08091d

    .line 748
    invoke-direct {p0, p1, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensButtonBackground(III)V

    goto :goto_50

    .line 741
    :pswitch_46
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setChildBackground(Landroid/graphics/drawable/Drawable;)V

    .line 742
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensListBackground(I)V

    :goto_50
    return-void

    nop

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_46
        :pswitch_46
        :pswitch_46
        :pswitch_35
        :pswitch_35
        :pswitch_35
        :pswitch_24
    .end packed-switch
.end method

.method public bridge synthetic setPresenter(Lcom/sec/android/app/camera/interfaces/BaseContract$Presenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "presenter"
        }
    .end annotation

    .line 93
    check-cast p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setPresenter(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;)V

    return-void
.end method

.method public setPresenter(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "presenter"
        }
    .end annotation

    .line 763
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    return-void
.end method

.method public setShortcutBackground(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 768
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    .line 769
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    if-le v0, p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    invoke-virtual {v1, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setDarkMode(Z)V

    .line 770
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->updateChildBackground()V

    return-void
.end method

.method public setShortcutData(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shortcutData"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/interfaces/CommandId;",
            ">;)V"
        }
    .end annotation

    .line 775
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mShortcutData:Ljava/util/List;

    return-void
.end method

.method public setSliderContentDescription(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 780
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getZoomValueTtsString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSliderPadding()V
    .registers 4

    .line 785
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07039a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 786
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->slider:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTickSlider;->setPadding(IIII)V

    return-void
.end method

.method public setViewBinding(Landroidx/databinding/ViewDataBinding;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "binding"
        }
    .end annotation

    .line 795
    check-cast p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    return-void
.end method

.method public setVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    const/4 v0, 0x4

    if-ne p1, v0, :cond_6

    .line 801
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->reduceArea()V

    .line 803
    :cond_6
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V

    return-void
.end method

.method public setZoomBarMap(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "barCountMap"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 808
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mBarCountMap:Ljava/util/Map;

    return-void
.end method

.method public setZoomConditionChecker(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomConditionChecker"
        }
    .end annotation

    .line 813
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

    return-void
.end method

.method public setZoomPositionType(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomPositionType"
        }
    .end annotation

    .line 818
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    .line 819
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {p1}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getBaseLineByType()F

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FF)V

    return-void
.end method

.method public setZoomProperty(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/EnumSet;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "supportUiSet",
            "zoomPositionType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;",
            "Ljava/util/EnumSet<",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;",
            ">;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;",
            ")V"
        }
    .end annotation

    .line 824
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    .line 825
    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mSupportUiSet:Ljava/util/EnumSet;

    .line 826
    iput-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    return-void
.end method

.method public setZoomSliderMagneticEffectEnabled(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "magneticEffectEnabled"
        }
    .end annotation

    .line 831
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomSliderMagneticEffectEnabled:Z

    return-void
.end method

.method public showZoomInMic(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 836
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 839
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    return-void

    .line 842
    :cond_14
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setInitialZoomInMicTranslationY()V

    .line 843
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomInMicBackground(I)V

    .line 844
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    iget v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setRotation(F)V

    .line 845
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMic:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 846
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicCircle:Lcom/sec/android/app/camera/widget/ShutterProgressWheel;

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/widget/ShutterProgressWheel;->setVisibility(I)V

    return-void
.end method

.method public showZoomNotSupportedToast(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 851
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mToast:Landroid/widget/Toast;

    if-eqz v0, :cond_7

    .line 852
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 854
    :cond_7
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mToast:Landroid/widget/Toast;

    .line 855
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public showZoomShortcut()V
    .registers 4

    .line 860
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 863
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2e

    .line 864
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 865
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setAlpha(F)V

    .line 866
    iput-boolean v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    .line 867
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->restartZoomAutoHideMessage()V

    return-void

    .line 870
    :cond_2e
    iput-boolean v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mIsExtension:Z

    .line 871
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->showViewWithAlphaAnimation(Landroid/view/View;)V

    .line 872
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomShortcutShow()V

    .line 874
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomPositionType:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;->RECORDING:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomPositionType;

    if-ne v0, v1, :cond_57

    .line 875
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->bottomGuideline:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/Guideline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guidePercent:F

    sget-object v1, Lcom/samsung/android/camera/feature/FloatTag;->BOTTOM_GUIDE_LINE:Lcom/samsung/android/camera/feature/FloatTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/FloatTag;)F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startBaseLineAnimation(FF)V

    :cond_57
    return-void
.end method

.method public showZoomSlider(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 881
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SLIDER:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 884
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/sec/android/app/camera/util/Util;->floatEquals(FF)Z

    move-result v0

    if-eqz v0, :cond_24

    return-void

    .line 887
    :cond_24
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getScrollValueByZoomLevel(I)I

    move-result v0

    if-gez v0, :cond_33

    const-string p0, "ZoomView"

    const-string/jumbo p1, "showZoomSlider, scroll value is wrong."

    .line 889
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 892
    :cond_33
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setScrollX(I)V

    .line 893
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->sliderLayout:Landroid/widget/RelativeLayout;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->showViewWithAlphaAnimation(Landroid/view/View;)V

    .line 894
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateShortcutButton(I)V

    .line 895
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshBackground()V

    .line 896
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/VoiceAssistantManager;->isTtsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 897
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getZoomValueTtsString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 898
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->scrollView:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomHorizontalScrollView;->semRequestAccessibilityFocus()Z

    :cond_63
    return-void
.end method

.method public showZoomText(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 904
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 907
    :cond_9
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->changeZoomTextType()Z

    move-result v0

    .line 908
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomTextBackground(I)V

    .line 909
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getVisibility()I

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez p1, :cond_31

    if-nez v0, :cond_31

    .line 910
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 911
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setAlpha(F)V

    return-void

    .line 915
    :cond_31
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setAlpha(F)V

    .line 916
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setScaleX(F)V

    .line 917
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setScaleY(F)V

    .line 918
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setVisibility(I)V

    .line 919
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0xc8

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 920
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setRotation(F)V

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 922
    fill-array-data p1, :array_c0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 923
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b00e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 924
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b00e8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 925
    new-instance v1, Lcom/sec/android/app/camera/util/interpolator/CustomPath;

    const v2, 0x3ecccccd    # 0.4f

    const v3, 0x3f19999a    # 0.6f

    const v4, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/sec/android/app/camera/util/interpolator/CustomPath;-><init>(FFFF)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 926
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$u1mW_jNUeG0sF2UvfxrewJUkO6s;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$u1mW_jNUeG0sF2UvfxrewJUkO6s;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 931
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_c0
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public speakZoomTts(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomValue"
        }
    .end annotation

    .line 936
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getZoomValueTtsString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public startZoomLevelChangeAnimation(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;II)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "zoomValue",
            "targetZoomValue"
        }
    .end annotation

    if-ne p2, p3, :cond_6

    .line 942
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->restartZoomAutoHideMessage()V

    return-void

    .line 945
    :cond_6
    iget-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mDisableLevelChangeAnimation:Z

    if-eqz v0, :cond_1c

    .line 946
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->restartZoomAutoHideMessage()V

    .line 947
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPresenter:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;

    invoke-interface {p1, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomContract$Presenter;->onZoomLevelChangeRequested(I)V

    .line 948
    invoke-virtual {p0, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->scrollSlider(I)V

    .line 949
    invoke-virtual {p0, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomValue(I)V

    .line 950
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->refreshShortcutSelect()V

    goto :goto_6b

    .line 952
    :cond_1c
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomCurveDataHelper:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;

    invoke-virtual {v0, p2, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomCurveDataHelper;->getZoomCurveDataList(II)Ljava/util/ArrayList;

    move-result-object v4

    .line 953
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->FOV:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-eq p1, v0, :cond_68

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_68

    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomConditionChecker:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomConditionChecker;->isSmoothZoomSupported()Z

    move-result p1

    if-nez p1, :cond_35

    goto :goto_68

    .line 956
    :cond_35
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_50

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomLevelAnimationFinishedZoomRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_50

    .line 957
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mZoomLevelAnimationFinishedZoomRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 959
    :cond_50
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->zoomLevelChangeAnimationStarted()V

    .line 960
    iget p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mActiveAnimationId:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mActiveAnimationId:I

    int-to-long v2, p1

    const/4 p1, 0x0

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Lcom/sec/android/app/camera/data/ZoomCurveItem;

    const/4 v6, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->startHandler(JLjava/util/ArrayList;Lcom/sec/android/app/camera/data/ZoomCurveItem;I)V

    goto :goto_6b

    .line 954
    :cond_68
    :goto_68
    invoke-direct {p0, p2, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->handleZoomLevelChangeAnimation(II)V

    :goto_6b
    return-void
.end method

.method public updateLensBackground(IZ)V
    .registers 5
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

    .line 967
    invoke-direct {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->needLensButtonBackground()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 970
    :cond_7
    sget-object v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$8;->$SwitchMap$com$sec$android$app$camera$interfaces$ZoomManager$ZoomCategory:[I

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_2e

    goto :goto_2c

    :pswitch_15
    const v0, 0x7f08091b

    const v1, 0x7f08091a

    .line 982
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensButtonBackground(IZII)V

    goto :goto_2c

    :pswitch_1f
    const v0, 0x7f08091e

    const v1, 0x7f08091d

    .line 979
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensButtonBackground(IZII)V

    goto :goto_2c

    .line 974
    :pswitch_29
    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensListBackground(IZ)V

    :goto_2c
    return-void

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_15
    .end packed-switch
.end method

.method public updateLensButton(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 992
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-nez v0, :cond_5

    return-void

    .line 995
    :cond_5
    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_NAME_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v0, v1, :cond_a

    return-void

    .line 998
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mCurrentZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->LENS_AND_LEVEL:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    if-ne v0, v1, :cond_18

    .line 999
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->updateSelectedButtonText(I)V

    goto :goto_1f

    .line 1001
    :cond_18
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->lensButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setButtonSelectionStatus(I)V

    :goto_1f
    return-void
.end method

.method public updateShortcutBackground(IZ)V
    .registers 6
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

    .line 1007
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    if-eqz p2, :cond_2c

    .line 1008
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->isDarkMode()Z

    move-result v1

    if-eqz v1, :cond_2c

    if-ge v0, p1, :cond_2c

    .line 1009
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setDarkMode(Z)V

    .line 1010
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->updateChildBackground()V

    goto :goto_52

    :cond_2c
    if-nez p2, :cond_52

    .line 1011
    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->isDarkMode()Z

    move-result p2

    if-nez p2, :cond_52

    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p2, p2, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getHeight()I

    move-result p2

    add-int/2addr v0, p2

    if-le v0, p1, :cond_52

    .line 1012
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->setDarkMode(Z)V

    .line 1013
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->updateChildBackground()V

    :cond_52
    :goto_52
    return-void
.end method

.method public updateShortcutButton(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 1019
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->SHORTCUT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1023
    :cond_9
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->convertZoomLevelToZoomRatio(I)F

    move-result p1

    const/4 v0, 0x0

    .line 1024
    :goto_e
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_35

    .line 1025
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v1, v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->shortcut:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;

    invoke-virtual {v1, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomShortcutView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomShortcutListItemBinding;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$RXLMz0KEEsOftSP5J0fy2dXN288;

    invoke-direct {v2, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$RXLMz0KEEsOftSP5J0fy2dXN288;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;F)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_35
    return-void
.end method

.method public updateZoomInMicBackground(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 1031
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1032
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$xgLiWWDcaW9lT9yNwvhgmCxSnXo;

    invoke-direct {v0, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$xgLiWWDcaW9lT9yNwvhgmCxSnXo;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_33

    .line 1034
    :cond_15
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicBg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isLaidOut()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1035
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->setZoomInMicBackground(I)V

    goto :goto_33

    .line 1037
    :cond_23
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicBg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$5;

    invoke-direct {v1, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView$5;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :goto_33
    return-void
.end method

.method public updateZoomInMicProgress(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 1050
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p0, p0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomInMicCircle:Lcom/sec/android/app/camera/widget/ShutterProgressWheel;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/widget/ShutterProgressWheel;->setProgress(F)V

    return-void
.end method

.method public updateZoomText(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 1055
    sget-object v0, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;->TEXT:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->isSupportView(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomSupportUi;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1059
    :cond_9
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$vTiQ_uOu_IkTLzgnkKFHktd8AJs;

    invoke-direct {v0, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$vTiQ_uOu_IkTLzgnkKFHktd8AJs;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateZoomTextBackground(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blackAreaBottomPosition"
        }
    .end annotation

    .line 1093
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 1096
    :cond_b
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mPositionAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1097
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$D06kMmDZf8JlmsRrCfBX7p6GC7w;

    invoke-direct {v0, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomView$D06kMmDZf8JlmsRrCfBX7p6GC7w;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;I)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_56

    .line 1099
    :cond_20
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object v0, v0, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    iget v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mOrientation:I

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/android/app/camera/util/Util;->getViewAbsolutePositionY(Landroid/view/View;II)I

    move-result v0

    const/4 v1, 0x0

    if-le v0, p1, :cond_44

    .line 1100
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0804df

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_56

    .line 1102
    :cond_44
    iget-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->mViewBinding:Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;

    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/KeyScreenZoomBinding;->zoomTextLayout:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0804e0

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_56
    return-void
.end method

.method public updateZoomValue(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    .line 1109
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateZoomText(I)V

    .line 1110
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateLensButton(I)V

    .line 1111
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomView;->updateShortcutButton(I)V

    return-void
.end method
