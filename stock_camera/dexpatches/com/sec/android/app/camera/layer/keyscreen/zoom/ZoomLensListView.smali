.class public Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "ZoomLensListView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;
    }
.end annotation


# static fields
.field private static final UNSET_VALUE:I = -0x1


# instance fields
.field private mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

.field private mDarkMode:Z

.field private mInitialized:Z

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOnTouchListener:Landroid/view/View$OnTouchListener;

.field private mOrientation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    return-void
.end method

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

    .line 81
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 93
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic lambda$setChildBackground$3(Landroid/graphics/drawable/Drawable;Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;)V
    .registers 2

    .line 358
    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->setChildBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic lambda$updateData$6(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;)V
    .registers 5

    .line 410
    invoke-virtual {p4, p0, p1, p2, p3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->updateData(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V

    .line 411
    invoke-virtual {p4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$updateSelectedButtonText$7(ILcom/sec/android/app/camera/databinding/ZoomLensTextButtonBinding;)V
    .registers 2

    .line 425
    iget-object p1, p1, Lcom/sec/android/app/camera/databinding/ZoomLensTextButtonBinding;->zoomButton:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;->setText(I)V

    return-void
.end method

.method private needItemDecoration(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomCategory"
        }
    .end annotation

    .line 438
    sget-object p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$1;->$SwitchMap$com$sec$android$app$camera$interfaces$ZoomManager$ZoomCategory:[I

    invoke-virtual {p1}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_16

    const/4 v0, 0x2

    if-eq p0, v0, :cond_16

    const/4 v0, 0x3

    if-eq p0, v0, :cond_16

    const/4 v0, 0x4

    if-eq p0, v0, :cond_16

    const/4 p0, 0x0

    return p0

    :cond_16
    return p1
.end method

.method private updateContentDescription(I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "currentTitleId"
        }
    .end annotation

    const/4 v0, 0x0

    .line 455
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_31

    .line 456
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    .line 457
    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 458
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTtsHelper;->getTtsString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_2e

    .line 460
    :cond_1f
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTtsHelper;->getTtsString(Landroid/content/Context;ILcom/sec/android/app/camera/interfaces/CommandId;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_31
    return-void
.end method


# virtual methods
.method public findNextButtonIndex(I)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "direction"
        }
    .end annotation

    const/4 v0, 0x0

    .line 103
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_2f

    .line 104
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_2c

    const/4 v1, 0x3

    if-ne p1, v1, :cond_18

    if-nez v0, :cond_18

    return v2

    :cond_18
    const/4 v3, 0x4

    if-ne p1, v3, :cond_24

    .line 108
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-ne v0, p0, :cond_24

    return v2

    :cond_24
    if-ne p1, v1, :cond_29

    add-int/lit8 v0, v0, -0x1

    goto :goto_2b

    :cond_29
    add-int/lit8 v0, v0, 0x1

    :goto_2b
    return v0

    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2f
    return v2
.end method

.method public findNextButtonIndexUsingZoomValue(II)I
    .registers 8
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

    const/4 v0, 0x0

    .line 125
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_37

    add-int/lit8 v1, v0, 0x1

    .line 126
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    if-nez v3, :cond_16

    const v3, 0x7fffffff

    goto :goto_1a

    .line 127
    :cond_16
    invoke-virtual {v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v3

    .line 128
    :goto_1a
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    invoke-virtual {v4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v4

    if-ge v4, p2, :cond_35

    if-ge p2, v3, :cond_35

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v1

    .line 130
    :goto_2d
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result p0

    if-ge v0, p0, :cond_34

    return v0

    :cond_34
    return v2

    :cond_35
    move v0, v1

    goto :goto_1

    :cond_37
    return v2
.end method

.method public getAnimationDuration(II)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "currentZoomLevel",
            "targetZoomLevel"
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_4c

    .line 148
    new-instance v0, Landroid/util/Range;

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    .line 149
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    if-eqz p1, :cond_4c

    .line 151
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/16 v1, 0x3e8

    if-ge p2, v1, :cond_4c

    invoke-virtual {p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 152
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0b00e1

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 156
    :cond_4c
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0b00e3

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getChildMenuCommand(Landroid/view/View;)Lcom/sec/android/app/camera/command/MenuCommand;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->getMenuCommand(I)Lcom/sec/android/app/camera/command/MenuCommand;

    move-result-object p0

    return-object p0
.end method

.method public getLensButtonVisibleRect(Lcom/sec/android/app/camera/interfaces/CommandId;)Landroid/graphics/Rect;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lensCommandId"
        }
    .end annotation

    .line 178
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 179
    sget-object v1, Lcom/sec/android/app/camera/interfaces/CommandId;->BACK_CAMERA_ZOOM:Lcom/sec/android/app/camera/interfaces/CommandId;

    invoke-static {v1}, Lcom/sec/android/app/camera/command/CommandIdMap;->getSubCommandIdList(Lcom/sec/android/app/camera/interfaces/CommandId;)Ljava/util/ArrayList;

    move-result-object v1

    .line 180
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v1, -0x1

    if-le p1, v1, :cond_1f

    .line 181
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    if-ge p1, v1, :cond_1f

    .line 182
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 183
    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    :cond_1f
    return-object v0
.end method

.method public getLoggingEventId(Landroid/view/View;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 195
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->getLoggingEventId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrefixName(I)Ljava/lang/Integer;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "zoomLevel"
        }
    .end annotation

    const/4 v0, 0x0

    .line 207
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 208
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 209
    instance-of v2, v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensNameButton;

    if-eqz v2, :cond_20

    .line 210
    check-cast v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensNameButton;

    .line 211
    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensNameButton;->getValue()I

    move-result v2

    if-ne v2, p1, :cond_20

    .line 212
    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensNameButton;->getPrefixName()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_23
    const/4 p0, 0x0

    return-object p0
.end method

.method public initialize()V
    .registers 4

    const/4 v0, 0x1

    .line 223
    iput-boolean v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mInitialized:Z

    .line 224
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method public isDarkMode()Z
    .registers 1

    .line 233
    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mDarkMode:Z

    return p0
.end method

.method public isInitialized()Z
    .registers 1

    .line 251
    iget-boolean p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mInitialized:Z

    return p0
.end method

.method public synthetic lambda$makeAdapter$0$ZoomLensListView(Landroid/view/View;)V
    .registers 2

    .line 265
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$makeAdapter$1$ZoomLensListView(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 267
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    if-eqz p0, :cond_9

    .line 268
    invoke-interface {p0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public synthetic lambda$makeAdapter$2$ZoomLensListView(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;)V
    .registers 2

    .line 274
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    const/4 p1, 0x0

    .line 275
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    return-void
.end method

.method public synthetic lambda$setOrientation$4$ZoomLensListView(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;)V
    .registers 2

    .line 389
    iget p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOrientation:I

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->setOrientation(I)V

    return-void
.end method

.method public synthetic lambda$updateData$5$ZoomLensListView(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;)V
    .registers 2

    .line 402
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    const/4 p1, 0x0

    .line 403
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    return-void
.end method

.method public makeAdapter(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "buttonList",
            "commandArray",
            "defaultValue"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;",
            ">;",
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/command/MenuCommand;",
            ">;",
            "Lcom/sec/android/app/camera/data/ZoomDefaultValue;",
            ")V"
        }
    .end annotation

    .line 264
    new-instance v6, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getContext()Landroid/content/Context;

    move-result-object v1

    move-object v0, v6

    move-object v2, p2

    move-object v3, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V

    .line 265
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$ItekOtu-oMfNwMGMYYIgf-mBO9Q;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$ItekOtu-oMfNwMGMYYIgf-mBO9Q;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;)V

    invoke-virtual {v6, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->setClickListener(Landroid/view/View$OnClickListener;)V

    .line 266
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$G09UCRQmRhdy7bnt2jPvDFIVfKU;

    invoke-direct {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$G09UCRQmRhdy7bnt2jPvDFIVfKU;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;)V

    invoke-virtual {v6, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->setTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 272
    iget p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOrientation:I

    invoke-virtual {v6, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->setOrientation(I)V

    .line 273
    iget-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    new-instance p3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$mM-CIoTIdLkMDblPE-j6mqkko1o;

    invoke-direct {p3, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$mM-CIoTIdLkMDblPE-j6mqkko1o;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;)V

    invoke-virtual {p2, p3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 277
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->needItemDecoration(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;)Z

    move-result p1

    if-eqz p1, :cond_42

    .line 278
    new-instance p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$1;)V

    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    .line 279
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 281
    :cond_42
    invoke-virtual {p0, v6}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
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

    const/4 v0, 0x0

    .line 290
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_12

    .line 291
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    int-to-float v2, p1

    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/AnimationUtil;->rotationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_12
    return-void
.end method

.method public setButtonClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickListener"
        }
    .end annotation

    .line 301
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setButtonSelectionStatus(I)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 312
    :cond_3
    :goto_3
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_90

    .line 313
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    add-int/lit8 v1, v1, 0x1

    .line 314
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    .line 315
    invoke-virtual {v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v5

    const/4 v6, 0x1

    if-nez v4, :cond_22

    const v4, 0x7fffffff

    goto :goto_27

    .line 316
    :cond_22
    invoke-virtual {v4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v4

    sub-int/2addr v4, v6

    :goto_27
    # aosp-port: zoom-lens values are unordered on this port; skip the button
    # instead of throwing IllegalArgumentException.
    if-gt v5, v4, :cond_3

    .line 320
    new-instance v7, Landroid/util/Range;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v7, v8, v4}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 321
    invoke-virtual {v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->isSelected()Z

    move-result v4

    if-nez v4, :cond_55

    .line 322
    invoke-virtual {v3, v6}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setSelected(Z)V

    .line 323
    invoke-virtual {v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap;->get(Lcom/sec/android/app/camera/interfaces/CommandId;)Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;->getTitleId()I

    move-result v2

    .line 325
    :cond_55
    instance-of v4, v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;

    if-eqz v4, :cond_3

    .line 326
    check-cast v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;

    invoke-virtual {v3, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;->setText(I)V

    goto :goto_3

    .line 329
    :cond_5f
    invoke-virtual {v3, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setSelected(Z)V

    .line 330
    instance-of v4, v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;

    if-eqz v4, :cond_3

    .line 331
    check-cast v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;

    invoke-virtual {v3, v5}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;->setText(I)V

    goto :goto_3

    .line 318
    :cond_6c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v0, "setLevelButtonSelectionStatus start value is bigger than end value. startValue: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", endValue: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_90
    if-eqz v2, :cond_95

    .line 336
    invoke-direct {p0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->updateContentDescription(I)V

    :cond_95
    return-void
.end method

.method public setButtonTouchListener(Landroid/view/View$OnTouchListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchListener"
        }
    .end annotation

    .line 346
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setChildBackground(Landroid/graphics/drawable/Drawable;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    const/4 v0, 0x0

    .line 355
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 356
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 358
    :cond_11
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$8Zk2RVWV9RVTiiQ-rQ9iDO7ebs8;

    invoke-direct {v0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$8Zk2RVWV9RVTiiQ-rQ9iDO7ebs8;-><init>(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public setDarkMode(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "darkMode"
        }
    .end annotation

    .line 242
    iput-boolean p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mDarkMode:Z

    return-void
.end method

.method public setLensNameAndLevelButtonSelectionStatus(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 368
    :goto_3
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_2c

    .line 369
    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    .line 370
    invoke-virtual {v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getValue()I

    move-result v4

    if-ne v4, p1, :cond_26

    const/4 v2, 0x1

    .line 371
    invoke-virtual {v3, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setSelected(Z)V

    .line 372
    invoke-virtual {v3}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap;->get(Lcom/sec/android/app/camera/interfaces/CommandId;)Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;->getTitleId()I

    move-result v2

    goto :goto_29

    .line 374
    :cond_26
    invoke-virtual {v3, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setSelected(Z)V

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_2c
    if-eqz v2, :cond_31

    .line 378
    invoke-direct {p0, v2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->updateContentDescription(I)V

    :cond_31
    return-void
.end method

.method public setOrientation(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "orientation"
        }
    .end annotation

    .line 388
    iput p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mOrientation:I

    .line 389
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$iAsLrSk6e8z4kzLUy0ymD852Wfs;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$iAsLrSk6e8z4kzLUy0ymD852Wfs;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;)V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public updateData(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "buttonList",
            "commandArray",
            "defaultValue"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;",
            ">;",
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/command/MenuCommand;",
            ">;",
            "Lcom/sec/android/app/camera/data/ZoomDefaultValue;",
            ")V"
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$zABxPmYkQzMDpNKE978hCbi7g-I;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$zABxPmYkQzMDpNKE978hCbi7g-I;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 405
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->needItemDecoration(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 406
    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$1;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->mContentsItemDecoration:Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView$ContentsItemDecoration;

    .line 407
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 409
    :cond_1f
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$lfykDgVNwnWqSpdElgZ9i4RuQx8;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$lfykDgVNwnWqSpdElgZ9i4RuQx8;-><init>(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public updateSelectedButtonText(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x0

    .line 421
    :goto_1
    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2a

    .line 422
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 423
    invoke-virtual {v1}, Landroid/view/View;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_27

    .line 424
    instance-of v2, v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensTextButton;

    if-eqz v2, :cond_27

    .line 425
    invoke-static {v1}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lcom/sec/android/app/camera/databinding/ZoomLensTextButtonBinding;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$4MiOgfkf3tTFYUrUcpwOd8r9fJY;

    invoke-direct {v2, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/-$$Lambda$ZoomLensListView$4MiOgfkf3tTFYUrUcpwOd8r9fJY;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2a
    return-void
.end method
