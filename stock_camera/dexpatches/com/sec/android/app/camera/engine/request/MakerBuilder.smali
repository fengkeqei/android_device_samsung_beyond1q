.class Lcom/sec/android/app/camera/engine/request/MakerBuilder;
.super Ljava/lang/Object;
.source "MakerBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/engine/request/MakerBuilder$MultiMakerBuilder;,
        Lcom/sec/android/app/camera/engine/request/MakerBuilder$Builder;
    }
.end annotation


# static fields
.field private static final mMakerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/sec/android/app/camera/engine/request/MakerBuilder$Builder;",
            ">;"
        }
    .end annotation
.end field

.field private static final mMultiMakerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/sec/android/app/camera/engine/request/MakerBuilder$MultiMakerBuilder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->mMakerMap:Ljava/util/HashMap;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->mMultiMakerMap:Ljava/util/HashMap;

    .line 42
    invoke-static {}, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->initializeMakerMap()V

    .line 43
    invoke-static {}, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->initializeMultiMakerMap()V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static build(Ljava/lang/Class;Lcom/sec/android/app/camera/interfaces/InternalEngine;Landroid/os/Handler;)Lcom/samsung/android/camera/core2/MakerInterface;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "makerClass",
            "engine",
            "handler"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/sec/android/app/camera/interfaces/InternalEngine;",
            "Landroid/os/Handler;",
            ")",
            "Lcom/samsung/android/camera/core2/MakerInterface;"
        }
    .end annotation

    .line 61
    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/samsung/android/camera/core2/maker/MakerFactory;->create(Ljava/lang/Class;Landroid/os/Handler;Landroid/content/Context;)Lcom/samsung/android/camera/core2/MakerInterface;

    move-result-object p0

    if-eqz p0, :cond_f

    return-object p0

    .line 63
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid shootingMode ID : "

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static getMakerClass(IILcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "shootingModeId",
            "cameraId",
            "engine"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/sec/android/app/camera/interfaces/InternalEngine;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 77
    sget-object v0, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->mMultiMakerMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/android/app/camera/engine/request/MakerBuilder$MultiMakerBuilder;

    if-eqz v0, :cond_13

    .line 79
    invoke-interface {v0, p1, p2}, Lcom/sec/android/app/camera/engine/request/MakerBuilder$MultiMakerBuilder;->build(ILcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;

    move-result-object p0

    return-object p0

    .line 82
    :cond_13
    sget-object p1, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->mMakerMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sec/android/app/camera/engine/request/MakerBuilder$Builder;

    if-eqz p1, :cond_26

    .line 86
    invoke-interface {p1, p2}, Lcom/sec/android/app/camera/engine/request/MakerBuilder$Builder;->build(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;

    move-result-object p0

    return-object p0

    .line 84
    :cond_26
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid shootingMode ID : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static initializeMakerMap()V
    .registers 3

    .line 94
    sget-object v0, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->mMakerMap:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$R-QtO7zPtUGfE88E9GJ4GcUSJAk;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$R-QtO7zPtUGfE88E9GJ4GcUSJAk;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x3

    .line 107
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$KWEpXN5x3ifT029jKWOZt5rPjfY;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$KWEpXN5x3ifT029jKWOZt5rPjfY;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$4C407NCdhqDg4tfoJ8byuYlaYRU;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$4C407NCdhqDg4tfoJ8byuYlaYRU;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x5

    .line 109
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$bPJQbAcEK8NSCom8gYm4qRjkYc4;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$bPJQbAcEK8NSCom8gYm4qRjkYc4;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xd

    .line 110
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$PjqFplJbV32qCf1Y61t1iOHeSyY;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$PjqFplJbV32qCf1Y61t1iOHeSyY;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1c

    .line 117
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$iCzAhs_TExdYW-ttOBrHMMUzswM;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$iCzAhs_TExdYW-ttOBrHMMUzswM;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1e

    .line 118
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$21SRkqYGJS2bp1SFmicpcvyjgds;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$21SRkqYGJS2bp1SFmicpcvyjgds;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x12

    .line 119
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$kjQI-X5BAH8mXLHoyVK54VTrfRw;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$kjQI-X5BAH8mXLHoyVK54VTrfRw;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x22

    .line 120
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$Br-dftf1tTme65cL3BPumfbSagg;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$Br-dftf1tTme65cL3BPumfbSagg;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x25

    .line 121
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$myK8aOqptkG5sH5riAthEqxcsAQ;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$myK8aOqptkG5sH5riAthEqxcsAQ;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x23

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$fP5gaaEnPANgZPtNQ8GaMn0ZiLI;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$fP5gaaEnPANgZPtNQ8GaMn0ZiLI;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x28

    .line 130
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$45pehSUq8LnNk-M9L5vjbfOQCuw;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$45pehSUq8LnNk-M9L5vjbfOQCuw;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$diYOHedsVEzA04Zyoa1PPcTQx34;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$diYOHedsVEzA04Zyoa1PPcTQx34;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xb

    .line 143
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$i5E2afJwTcsl3rdG5DPI7CWEZ3E;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$i5E2afJwTcsl3rdG5DPI7CWEZ3E;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xc

    .line 144
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$8Or7L3yHc4H7Gv_FEdAHMt42piU;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$8Or7L3yHc4H7Gv_FEdAHMt42piU;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1d

    .line 145
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$Ikdi6Qzdp6TkEQXePIik2W96HSQ;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$Ikdi6Qzdp6TkEQXePIik2W96HSQ;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x20

    .line 152
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$AtFEp82MWPTLCze0qz4TbWTy2rM;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$AtFEp82MWPTLCze0qz4TbWTy2rM;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x21

    .line 153
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$PPY14oD2FT3R3YAHsai96qxWDfE;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$PPY14oD2FT3R3YAHsai96qxWDfE;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x24

    .line 154
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$NsMmFezSqtpyki43KFo8ccWz8yo;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$NsMmFezSqtpyki43KFo8ccWz8yo;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static initializeMultiMakerMap()V
    .registers 3

    .line 168
    sget-object v0, Lcom/sec/android/app/camera/engine/request/MakerBuilder;->mMultiMakerMap:Ljava/util/HashMap;

    const/16 v1, 0x21

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$ij3p9SAC01fVqBFYo81LpwSr4dI;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$ij3p9SAC01fVqBFYo81LpwSr4dI;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x27

    .line 177
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$3yyOR7bwqTZjnIYFE23neVRxMzE;->INSTANCE:Lcom/sec/android/app/camera/engine/request/-$$Lambda$MakerBuilder$3yyOR7bwqTZjnIYFE23neVRxMzE;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$initializeMakerMap$0(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 3

    .line 95
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    .line 96
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 97
    # aosp-port: BeautyPhotoMaker needs five streams (JPEG + its YUV source),
    # which the CHI default usecase rejects with -38.  AutoBeautyPhotoMaker
    # runs the same four-stream configuration that the rear camera already
    # saves pictures with, so use it for the front camera as well.
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0

    .line 99
    :cond_12
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->DETAIL_ENHANCER_MODE:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-ne p0, v1, :cond_1d

    .line 100
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AI_HIGHRES_PHOTO:Ljava/lang/Class;

    return-object p0

    .line 102
    :cond_1d
    sget-object p0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_LIVE_BEAUTY_IN_AUTO_MODE:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {p0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 103
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0

    .line 105
    :cond_28
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$1(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 107
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_PRO_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$10(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 123
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    # aosp-port: AUTO_PHOTO / BEAUTY_PHOTO ask for an extra uncompressed YUV
    # snapshot stream that CHI rejects (5 streams); use the 4-stream maker.
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$11(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 130
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$12(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 2

    .line 134
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object v0

    .line 135
    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 136
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_QUICK_TAKE_VIDEO:Ljava/lang/Class;

    return-object p0

    .line 137
    :cond_11
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCapability()Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Capability;->isVideoBeautySnapshotSupported()Z

    move-result p0

    if-eqz p0, :cond_1e

    .line 138
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_VIDEO:Ljava/lang/Class;

    return-object p0

    .line 140
    :cond_1e
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_BEAUTY_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$13(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 143
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_SLOW_MOTION_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$14(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 144
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_HYPERMOTION_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$15(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 146
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCapability()Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Capability;->isSuperSlowMotionSupported()Z

    move-result p0

    if-eqz p0, :cond_d

    .line 147
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_SUPER_SLOW_MOTION_VIDEO:Ljava/lang/Class;

    return-object p0

    .line 149
    :cond_d
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_FRC_SUPER_SLOW_MOTION_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$16(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 152
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_BOKEH_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$17(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 153
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_MULTI_VIEW_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$18(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 2

    .line 155
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->CAMCORDER_RESOLUTION:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    invoke-static {p0}, Lcom/sec/android/app/camera/interfaces/Resolution;->getResolution(I)Lcom/sec/android/app/camera/interfaces/Resolution;

    move-result-object p0

    .line 156
    invoke-static {p0}, Lcom/sec/android/app/camera/util/CameraResolution;->is120FpsCamcorderResolution(Lcom/sec/android/app/camera/interfaces/Resolution;)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 157
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_PRO_SLOW_MOTION_VIDEO:Ljava/lang/Class;

    return-object p0

    .line 159
    :cond_1b
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_PRO_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$2(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 108
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_PRO_LITE_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$3(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 109
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_PANORAMA_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$4(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 111
    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/InternalEngine;->getCapability()Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/Capability;->isDepthSupported()Z

    move-result p0

    if-eqz p0, :cond_d

    .line 112
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_DEPTH_FOOD_PHOTO:Ljava/lang/Class;

    return-object p0

    .line 114
    :cond_d
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_SALIENCY_FOOD_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$5(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 117
    # aosp-port: dual bokeh needs Samsung's virtual dual camera 21, which the
    # AOSP provider does not expose.  Single-sensor bokeh (SingleBokehPhotoMaker)
    # still needs the uncompressed YUV snapshot stream for its post-processing
    # chain, which CHI's four-stream usecase cannot provide, so portrait shots
    # never reach PICTURE.  Fall back to AutoBeautyPhotoMaker, the same
    # four-stream maker that already saves photos in auto mode: portrait mode
    # produces a normal photo (no bokeh) instead of no file at all.
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$6(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 118
    # aosp-port: see lambda$initializeMakerMap$5.  Front portrait has the same
    # YUV-snapshot deadlock, so use the four-stream AutoBeautyPhotoMaker too.
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$7(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 119
    # aosp-port: the SuperNight post-processing chain never produces a PICTURE
    # callback on AOSP (SequenceCondition is null), so fall back to the normal
    # 4-stream photo maker; captures are saved without night enhancement.
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_AUTO_BEAUTY_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$8(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 120
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_ST_PHOTO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMakerMap$9(Lcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 1

    .line 121
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_ST_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMultiMakerMap$19(ILcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 4

    const/4 p1, 0x1

    if-eq p0, p1, :cond_21

    const/16 p1, 0x14

    if-ne p0, p1, :cond_8

    goto :goto_21

    .line 174
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Not supported camera id in this shooting mode : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 172
    :cond_21
    :goto_21
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_MULTI_VIEW_VIDEO:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic lambda$initializeMultiMakerMap$20(ILcom/sec/android/app/camera/interfaces/InternalEngine;)Ljava/lang/Class;
    .registers 4

    if-eqz p0, :cond_1f

    const/4 p1, 0x1

    if-ne p0, p1, :cond_6

    goto :goto_1f

    .line 183
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Not supported camera id in this shooting mode : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 181
    :cond_1f
    :goto_1f
    sget-object p0, Lcom/samsung/android/camera/core2/maker/MakerFactory;->MAKER_MULTI_VIEW_VIDEO:Ljava/lang/Class;

    return-object p0
.end method
