.class public Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;
.super Ljava/lang/Object;
.source "CamDeviceRequestOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;,
        Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;


# instance fields
.field private final mIsPicDepthRequested:Z

.field private final mIsPreviewRequested:Z

.field private final mIsThumbnailRequested:Z

.field private final mOptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final mPictureRequestTypeSet:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 70
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-class v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-void
.end method

.method private constructor <init>(Ljava/util/Map;ZLjava/util/EnumSet;ZZ)V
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
            "options",
            "isPreviewRequested",
            "pictureRequestTypeSet",
            "isThumbnailRequested",
            "isPicDepthRequested"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;Z",
            "Ljava/util/EnumSet<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            ">;ZZ)V"
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mOptions:Ljava/util/Map;

    .line 84
    iput-boolean p2, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPreviewRequested:Z

    .line 85
    iput-object p3, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    .line 86
    iput-boolean p4, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsThumbnailRequested:Z

    .line 87
    iput-boolean p5, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPicDepthRequested:Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Map;ZLjava/util/EnumSet;ZZLcom/samsung/android/camera/core2/CamDeviceRequestOptions$1;)V
    .registers 7

    .line 68
    invoke-direct/range {p0 .. p5}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;-><init>(Ljava/util/Map;ZLjava/util/EnumSet;ZZ)V

    return-void
.end method

.method static synthetic access$200()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 68
    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object v0
.end method

.method public static createRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;
    .registers 2

    .line 102
    new-instance v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$Builder;-><init>(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$1;)V

    return-object v0
.end method

.method private static getPhysicalId(Ljava/util/List;Landroid/view/Surface;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "outputConfigList",
            "surface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/hardware/camera2/params/OutputConfiguration;",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/view/Surface;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 404
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 405
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-virtual {v1}, Landroid/hardware/camera2/params/OutputConfiguration;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 406
    iget-object p0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    goto :goto_24

    :cond_23
    const/4 p0, 0x0

    :goto_24
    return-object p0
.end method

.method public static getPictureRequestTypeSetFrom(Ljava/util/List;)Ljava/util/EnumSet;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptionsList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;",
            ">;)",
            "Ljava/util/EnumSet<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            ">;"
        }
    .end annotation

    .line 442
    const-class v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 443
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    .line 444
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPictureRequestTypeSet()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->addAll(Ljava/util/Collection;)Z

    goto :goto_a

    :cond_1e
    return-object v0
.end method

.method static synthetic lambda$addTarget$1(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Landroid/view/Surface;)V
    .registers 4

    .line 198
    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    invoke-static {p1, p3}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPhysicalId(Ljava/util/List;Landroid/view/Surface;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;

    invoke-direct {p1, p2}, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;-><init>(Ljava/util/Set;)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method static synthetic lambda$addTarget$2(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V
    .registers 5

    .line 205
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPhysicalId(Ljava/util/List;Landroid/view/Surface;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;

    invoke-direct {p1, p2}, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;-><init>(Ljava/util/Set;)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method static synthetic lambda$addTarget$3(Ljava/util/Map;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V
    .registers 5

    .line 204
    invoke-interface {p0, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance p4, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$m66moAyH9gKld9e9edLVwKJ7Wjo;

    invoke-direct {p4, p1, p2, p3}, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$m66moAyH9gKld9e9edLVwKJ7Wjo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;)V

    invoke-virtual {p0, p4}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method static synthetic lambda$removeTarget$4(Landroid/hardware/camera2/CaptureRequest$Builder;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V
    .registers 2

    .line 266
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V

    return-void
.end method

.method static synthetic lambda$removeTarget$5(Ljava/util/Map;Landroid/hardware/camera2/CaptureRequest$Builder;Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V
    .registers 3

    .line 265
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance p2, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$t_EI0eqJmfxwgOe7h4hFkdYF7gs;

    invoke-direct {p2, p1}, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$t_EI0eqJmfxwgOe7h4hFkdYF7gs;-><init>(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {p0, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method static synthetic lambda$toString$0(Ljava/lang/StringBuilder;Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V
    .registers 5

    .line 156
    sget-object v0, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, ", %s"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public addTarget(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)Landroid/util/Pair;
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "builderMap",
            "cameraId",
            "outputConfigList",
            "previewSurface",
            "picImageReaderMap",
            "thumbImageReader",
            "picDepthImageReader"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/hardware/camera2/params/OutputConfiguration;",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/view/Surface;",
            "Ljava/util/Map<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            ">;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    # debug: which picture targets does this capture request option ask for
    iget-object v0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ADDTGT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 194
    new-instance v1, Ljava/util/TreeSet;

    new-instance v2, Lcom/samsung/android/camera/core2/util/StringUtils$NumComparator;

    invoke-direct {v2}, Lcom/samsung/android/camera/core2/util/StringUtils$NumComparator;-><init>()V

    invoke-direct {v1, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 196
    iget-boolean v2, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPreviewRequested:Z

    if-eqz v2, :cond_1f

    .line 197
    invoke-static {p4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p4

    new-instance v2, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$aN7dxwnwhsYjoQYwas4xZ6w2nuY;

    invoke-direct {v2, v0, p3, v1}, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$aN7dxwnwhsYjoQYwas4xZ6w2nuY;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;)V

    invoke-virtual {p4, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 203
    :cond_1f
    :try_start_1f
    iget-object p4, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    new-instance v2, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$gbXwWnHJ8nC4l1b-dIxpKgNWKQ0;

    invoke-direct {v2, p5, v0, p3, v1}, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$gbXwWnHJ8nC4l1b-dIxpKgNWKQ0;-><init>(Ljava/util/Map;Ljava/util/List;Ljava/util/List;Ljava/util/Set;)V

    invoke-virtual {p4, v2}, Ljava/util/EnumSet;->forEach(Ljava/util/function/Consumer;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_29} :catch_bb

    .line 212
    :try_start_29
    iget-boolean p4, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsThumbnailRequested:Z

    if-eqz p4, :cond_4b

    .line 213
    invoke-virtual {p6}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p4

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    invoke-virtual {p6}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPhysicalId(Ljava/util/List;Landroid/view/Surface;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p4

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p5, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;

    invoke-direct {p5, v1}, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;-><init>(Ljava/util/Set;)V

    invoke-virtual {p4, p5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_4b} :catch_b3

    .line 220
    :cond_4b
    :try_start_4b
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPicDepthRequested:Z

    if-eqz p0, :cond_6d

    .line 221
    invoke-virtual {p7}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    invoke-virtual {p7}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getPhysicalId(Ljava/util/List;Landroid/view/Surface;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p3, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;

    invoke-direct {p3, v1}, Lcom/samsung/android/camera/core2/-$$Lambda$y4KzOUyXIgimVU-HcY5WwTeWNmM;-><init>(Ljava/util/Set;)V

    invoke-virtual {p0, p3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_6d} :catch_ab

    .line 228
    :cond_6d
    new-instance p0, Landroid/util/Pair;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    const/4 p4, 0x0

    if-eqz p3, :cond_78

    move-object p3, p4

    goto :goto_79

    :cond_78
    move-object p3, v1

    :goto_79
    invoke-direct {p0, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, p0}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->findBuilder(Ljava/util/Map;Landroid/util/Pair;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p0

    if-eqz p0, :cond_a3

    .line 233
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_86
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_96

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/Surface;

    .line 234
    invoke-virtual {p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    goto :goto_86

    .line 236
    :cond_96
    new-instance p1, Landroid/util/Pair;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_9f

    move-object v1, p4

    :cond_9f
    invoke-direct {p1, p0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 230
    :cond_a3
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0

    .line 225
    :catch_ab
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PICTURE_DEPTH_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0

    .line 217
    :catch_b3
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_THUMBNAIL_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0

    .line 209
    :catch_bb
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PICTURE_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0
.end method

.method public getPictureRequestTypeSet()Ljava/util/EnumSet;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/EnumSet<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            ">;"
        }
    .end annotation

    .line 425
    iget-object p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getRequestedPicSeriesTargetCnt()I
    .registers 3

    .line 298
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->getRequestedPictureTargetCnt()I

    move-result v0

    .line 300
    iget-boolean v1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsThumbnailRequested:Z

    if-eqz v1, :cond_a

    add-int/lit8 v0, v0, 0x1

    .line 303
    :cond_a
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPicDepthRequested:Z

    if-eqz p0, :cond_10

    add-int/lit8 v0, v0, 0x1

    :cond_10
    return v0
.end method

.method public getRequestedPictureTargetCnt()I
    .registers 1

    .line 322
    iget-object p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {p0}, Ljava/util/EnumSet;->size()I

    move-result p0

    return p0
.end method

.method public isPicDepthRequested()Z
    .registers 1

    .line 369
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPicDepthRequested:Z

    return p0
.end method

.method public isPicTypeRequested(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pictureRequestType"
        }
    .end annotation

    .line 354
    iget-object p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {p0, p1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isPreviewRequested()Z
    .registers 1

    .line 384
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPreviewRequested:Z

    return p0
.end method

.method public isThumbnailRequested()Z
    .registers 1

    .line 337
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsThumbnailRequested:Z

    return p0
.end method

.method public removeTarget(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/view/Surface;Ljava/util/Map;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "builder",
            "previewSurface",
            "picImageReaderMap",
            "thumbImageReader",
            "picDepthImageReader"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Landroid/view/Surface;",
            "Ljava/util/Map<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            ">;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 260
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPreviewRequested:Z

    if-eqz v0, :cond_9

    if-eqz p2, :cond_9

    .line 261
    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V

    .line 264
    :cond_9
    :try_start_9
    iget-object p2, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    new-instance v0, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$xZzk2ei5n2NZCAcxy31UeBxZxd4;

    invoke-direct {v0, p3, p1}, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$xZzk2ei5n2NZCAcxy31UeBxZxd4;-><init>(Ljava/util/Map;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {p2, v0}, Ljava/util/EnumSet;->forEach(Ljava/util/function/Consumer;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_3a

    .line 271
    :try_start_13
    iget-boolean p2, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsThumbnailRequested:Z

    if-eqz p2, :cond_1e

    .line 272
    invoke-virtual {p4}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1e} :catch_32

    .line 278
    :cond_1e
    :try_start_1e
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPicDepthRequested:Z

    if-eqz p0, :cond_29

    .line 279
    invoke-virtual {p5}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_29} :catch_2a

    :cond_29
    return-void

    .line 282
    :catch_2a
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PICTURE_DEPTH_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0

    .line 275
    :catch_32
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_THUMBNAIL_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0

    .line 268
    :catch_3a
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PICTURE_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    throw p0
.end method

.method public submitOptions(Landroid/util/Pair;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "builder"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 119
    iget-object p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mOptions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 120
    iget-object v2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v2

    .line 121
    sget-object v3, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "backup oldOption key : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " value : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/android/camera/core2/util/CLog;->v(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 122
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    iget-object v2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v3, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v3, v4, v1}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_f

    :cond_6e
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 144
    iget-object v1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mOptions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "empty"

    .line 145
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6d

    .line 147
    :cond_13
    iget-object v1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mOptions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 148
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v4}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\\."

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 149
    sget-object v5, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    array-length v8, v4

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    aget-object v4, v4, v8

    aput-object v4, v6, v7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/camera/core2/util/StringUtils;->deepToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v6, v9

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v6, v3

    const-string v2, "(%s : %s[0x%X]), "

    invoke-static {v5, v2, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1d

    .line 151
    :cond_61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 153
    :goto_6d
    iget-boolean v1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPreviewRequested:Z

    if-eqz v1, :cond_76

    const-string v1, ", PREV"

    .line 154
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_76
    iget-object v1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mPictureRequestTypeSet:Ljava/util/EnumSet;

    new-instance v2, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$8rX9aFa7XETorPePt2zBMRQoydY;

    invoke-direct {v2, v0}, Lcom/samsung/android/camera/core2/-$$Lambda$CamDeviceRequestOptions$8rX9aFa7XETorPePt2zBMRQoydY;-><init>(Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->forEach(Ljava/util/function/Consumer;)V

    .line 157
    iget-boolean v1, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsThumbnailRequested:Z

    if-eqz v1, :cond_89

    const-string v1, ", THUMB"

    .line 158
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :cond_89
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;->mIsPicDepthRequested:Z

    if-eqz p0, :cond_92

    const-string p0, ", PIC_DEPTH"

    .line 161
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    :cond_92
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
