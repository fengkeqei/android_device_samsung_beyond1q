.class public Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ZoomLensListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private mClickListener:Landroid/view/View$OnClickListener;

.field private mCommandArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/command/MenuCommand;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mDefaultValue:Lcom/sec/android/app/camera/data/ZoomDefaultValue;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;",
            ">;"
        }
    .end annotation
.end field

.field private mOrientation:I

.field private mTouchListener:Landroid/view/View$OnTouchListener;

.field private mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V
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
            "context",
            "itemList",
            "zoomCategory",
            "commandArray",
            "defaultValue"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;",
            ">;",
            "Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;",
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/command/MenuCommand;",
            ">;",
            "Lcom/sec/android/app/camera/data/ZoomDefaultValue;",
            ")V"
        }
    .end annotation

    .line 70
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    .line 72
    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    .line 73
    iput-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    .line 74
    iput-object p4, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mCommandArray:Landroid/util/SparseArray;

    .line 75
    iput-object p5, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mDefaultValue:Lcom/sec/android/app/camera/data/ZoomDefaultValue;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;)Landroid/view/View$OnTouchListener;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mTouchListener:Landroid/view/View$OnTouchListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;)Landroid/view/View$OnClickListener;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method private initializeBackground(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lensButton"
        }
    .end annotation

    .line 199
    sget-object v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$ZoomManager$ZoomCategory:[I

    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1a

    goto :goto_18

    :pswitch_e
    const/4 p0, 0x0

    .line 203
    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_18

    .line 209
    :pswitch_13
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_18
    return-void

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_13
        :pswitch_e
        :pswitch_13
        :pswitch_e
        :pswitch_e
        :pswitch_13
        :pswitch_13
    .end packed-switch
.end method

.method private initializeContentDescription(ILcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "lensButton"
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/android/app/camera/util/VoiceAssistantManager;->isTtsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 225
    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->isSelectedChild(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 226
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object p0

    invoke-static {p0}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap;->get(Lcom/sec/android/app/camera/interfaces/CommandId;)Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;->getTitleId()I

    move-result p0

    invoke-static {v0, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTtsHelper;->getTtsString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_6a

    :cond_2c
    const/4 v0, 0x0

    move v1, v0

    .line 229
    :goto_2e
    iget-object v2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_53

    .line 230
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->isSelectedChild(I)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 231
    iget-object v1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap;->get(Lcom/sec/android/app/camera/interfaces/CommandId;)Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/android/app/camera/resourcedata/ResourceIdMap$ResourceIdSet;->getTitleId()I

    move-result v1

    :cond_50
    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    :cond_53
    if-eqz v1, :cond_6a

    .line 235
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomTtsHelper;->getTtsString(Landroid/content/Context;ILcom/sec/android/app/camera/interfaces/CommandId;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_6a
    :goto_6a
    return-void
.end method

.method private isSelectedChild(I)Z
    .registers 6

    # aosp-port: Samsung zoom-lens values are not ordered on this port, so the
    # stock Range(lower,upper) constructor throws IllegalArgumentException.
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public getItemCount()I
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItemViewType(I)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 85
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->ordinal()I

    move-result p0

    return p0
.end method

.method public getLoggingEventId(I)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_6

    const-string p0, ""

    return-object p0

    .line 98
    :cond_6
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;->getLoggingEventId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMenuCommand(I)Lcom/sec/android/app/camera/command/MenuCommand;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 109
    iget-object p0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mCommandArray:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/camera/command/MenuCommand;

    return-object p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "viewHolder",
            "position"
        }
    .end annotation

    .line 50
    check-cast p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->onBindViewHolder(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;I)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewHolder",
            "position"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;

    .line 116
    iget-object v1, p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;->itemView:Landroid/view/View;

    check-cast v1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;

    .line 117
    iget-object p1, p1, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-static {p1}, Landroidx/databinding/DataBindingUtil;->bind(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/databinding/ViewDataBinding;

    invoke-virtual {v1, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setViewBinding(Landroidx/databinding/ViewDataBinding;)V

    .line 118
    iget p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mOrientation:I

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->setRotation(F)V

    .line 119
    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;->getCommandId()Lcom/sec/android/app/camera/interfaces/CommandId;

    move-result-object v3

    invoke-virtual {v0}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensData;->getValue()I

    move-result v4

    iget-object v5, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    iget-object v6, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mDefaultValue:Lcom/sec/android/app/camera/data/ZoomDefaultValue;

    invoke-direct {p0, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->isSelectedChild(I)Z

    move-result v7

    move-object v2, v1

    invoke-virtual/range {v2 .. v7}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;->initialize(Lcom/sec/android/app/camera/interfaces/CommandId;ILcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Lcom/sec/android/app/camera/data/ZoomDefaultValue;Z)V

    .line 120
    invoke-direct {p0, p2, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->initializeContentDescription(ILcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;)V

    .line 121
    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->initializeBackground(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensButton;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "viewGroup",
            "position"
        }
    .end annotation

    .line 50
    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewGroup",
            "position"
        }
    .end annotation

    .line 127
    sget-object p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$1;->$SwitchMap$com$sec$android$app$camera$interfaces$ZoomManager$ZoomCategory:[I

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;->ordinal()I

    move-result v0

    aget p2, p2, v0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_37

    const/4 v0, 0x2

    if-eq p2, v0, :cond_24

    .line 138
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d0137

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;Landroid/view/View;)V

    return-object p2

    .line 131
    :cond_24
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d0136

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;Landroid/view/View;)V

    return-object p2

    .line 129
    :cond_37
    new-instance p2, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;

    iget-object v0, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d0135

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter$ViewHolder;-><init>(Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setChildBackground(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method setClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickListener"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOrientation(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "orientation"
        }
    .end annotation

    .line 157
    iput p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mOrientation:I

    return-void
.end method

.method setTouchListener(Landroid/view/View$OnTouchListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchListener"
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public updateData(Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;Ljava/util/List;Landroid/util/SparseArray;Lcom/sec/android/app/camera/data/ZoomDefaultValue;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "zoomCategory",
            "itemList",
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

    .line 169
    iput-object p2, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mItemList:Ljava/util/List;

    .line 170
    iput-object p1, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mZoomCategory:Lcom/sec/android/app/camera/interfaces/ZoomManager$ZoomCategory;

    .line 171
    iput-object p3, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mCommandArray:Landroid/util/SparseArray;

    .line 172
    iput-object p4, p0, Lcom/sec/android/app/camera/layer/keyscreen/zoom/ZoomLensListAdapter;->mDefaultValue:Lcom/sec/android/app/camera/data/ZoomDefaultValue;

    return-void
.end method
