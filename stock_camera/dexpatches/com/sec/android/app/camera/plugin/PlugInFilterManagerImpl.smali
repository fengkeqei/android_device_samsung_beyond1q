.class public Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;
.super Ljava/lang/Object;
.source "PlugInFilterManagerImpl.java"

# interfaces
.implements Lcom/sec/android/app/camera/interfaces/PlugInFilterManager;


# static fields
.field private static final KEY_FILTER_PROVIDER_DB_VERSION:Ljava/lang/String; = "filter_provider_db_version_for_camera"

.field private static final PROVIDER_NO_DB_VERSION:I = -0x1

.field private static final TAG:Ljava/lang/String; = "PlugInFilterManager"


# instance fields
.field private mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

.field private mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

.field private mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

.field private mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

.field private mProviderDbVersion:I


# direct methods
.method public constructor <init>(Lcom/sec/android/app/camera/interfaces/CameraContext;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    .line 52
    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    const/4 p1, -0x1

    .line 53
    iput p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I

    return-void
.end method

.method private getProviderDbVersion()I
    .registers 5

    .line 261
    iget v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_4c

    .line 262
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_10
    const-string v2, "com.samsung.android.provider.filterprovider"

    const/16 v3, 0x80

    .line 264
    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 265
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    if-eqz v0, :cond_2d

    const-string v2, "com.samsung.android.filterprovider.dbversion"

    .line 267
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 268
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I

    goto :goto_32

    .line 270
    :cond_2d
    iput v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_2f} :catch_30

    goto :goto_32

    .line 273
    :catch_30
    iput v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I

    .line 275
    :goto_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getProviderDbVersion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PlugInFilterManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    :cond_4c
    iget p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mProviderDbVersion:I

    return p0
.end method

.method private releasePlugInFilters()V
    .registers 3

    .line 286
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 287
    invoke-virtual {v0}, Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;->release()V

    .line 288
    iput-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    .line 290
    :cond_a
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    if-eqz v0, :cond_13

    .line 291
    invoke-virtual {v0}, Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;->release()V

    .line 292
    iput-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    :cond_13
    return-void
.end method

.method private updateLatestFilter(I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedFilterTab"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->MY_FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-virtual {p0, v1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    const/16 v1, 0x2712

    if-eq v0, v1, :cond_5f

    if-nez p1, :cond_15

    .line 305
    sget-object p1, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    goto :goto_1a

    :cond_15
    const/4 v0, 0x3

    if-ne p1, v0, :cond_5f

    .line 307
    sget-object p1, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->MY_FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    .line 311
    :goto_1a
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-eqz v0, :cond_5f

    .line 313
    sget-object v1, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    const/4 v2, 0x0

    if-ne p1, v1, :cond_45

    .line 314
    iget-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->isFilterLoaded(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->getFilterForSet(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5f

    .line 315
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object p0

    invoke-interface {v0, p0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    goto :goto_5f

    .line 318
    :cond_45
    iget-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->isFilterLoaded(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lcom/sec/android/app/camera/plugin/PlugInMyFilterStorage;->getMyFilterForSet(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5f

    .line 319
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object p0

    invoke-interface {v0, p0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    nop

    :cond_5f
    :goto_5f
    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->releasePlugInFilters()V

    return-void
.end method

.method public getCurrentFilterTab()I
    .registers 3

    .line 63
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    .line 65
    :goto_b
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result v0

    if-eqz v0, :cond_1f

    if-eqz v1, :cond_1c

    .line 66
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_FILTERS_TAB:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_26

    :cond_1c
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_FILTERS_TAB:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_26

    :cond_1f
    if-eqz v1, :cond_24

    .line 68
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_PHOTO_FILTERS_TAB:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_26

    :cond_24
    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_PHOTO_FILTERS_TAB:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 70
    :goto_26
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    return p0
.end method

.method public getEffectProcessorMode()I
    .registers 9

    .line 76
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getCurrentFilterTab()I

    move-result v0

    .line 77
    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->updateLatestFilter(I)V

    .line 78
    iget-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-virtual {p0, v2}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    const/4 v2, 0x7

    const/4 v3, 0x6

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_4e

    iget-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->MY_FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-virtual {p0, v7}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object v7

    invoke-interface {v1, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-eqz v1, :cond_4e

    .line 79
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->isFilterProviderDbVersionChanged(I)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 80
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->resetFilterSettings(I)V

    return v6

    :cond_32
    if-nez v0, :cond_41

    .line 86
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p0

    if-eqz p0, :cond_72

    goto :goto_70

    .line 92
    :cond_41
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p0

    if-eqz p0, :cond_98

    goto :goto_9b

    .line 98
    :cond_4e
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterPreviewType()Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 99
    invoke-virtual {p0, v6}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->isFilterProviderDbVersionChanged(I)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 100
    invoke-virtual {p0, v6}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->resetFilterSettings(I)V

    return v6

    .line 104
    :cond_64
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p0

    if-eqz p0, :cond_72

    :goto_70
    move v2, v4

    goto :goto_9b

    :cond_72
    move v2, v5

    goto :goto_9b

    .line 109
    :cond_74
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterPreviewType()Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->MY_FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    const/4 v0, 0x3

    .line 110
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->isFilterProviderDbVersionChanged(I)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 111
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->resetFilterSettings(I)V

    return v6

    .line 115
    :cond_8b
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p0

    if-eqz p0, :cond_98

    goto :goto_9b

    :cond_98
    move v2, v3

    goto :goto_9b

    :cond_9a
    move v2, v6

    :goto_9b
    return v2
.end method

.method public getFilterPreviewType()Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;
    .registers 4

    .line 126
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getCurrentFilterTab()I

    move-result v0

    .line 127
    iget-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-virtual {p0, v2}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v1

    if-eqz v1, :cond_17

    if-nez v0, :cond_17

    .line 128
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    return-object p0

    .line 130
    :cond_17
    iget-object v1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->MY_FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    invoke-virtual {p0, v2}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    move-result-object p0

    invoke-interface {v1, p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result p0

    if-eqz p0, :cond_2b

    const/4 p0, 0x3

    if-ne v0, p0, :cond_2b

    .line 131
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->MY_FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    return-object p0

    .line 133
    :cond_2b
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;->NONE:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$FilterPreviewType;

    return-object p0
.end method

.method public getFilterSettingKey(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    .line 140
    :goto_b
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p0

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p0

    if-eqz p0, :cond_2b

    .line 141
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    if-ne p1, p0, :cond_23

    if-eqz v1, :cond_20

    .line 142
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    :cond_20
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    :cond_23
    if-eqz v1, :cond_28

    .line 144
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    :cond_28
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    .line 147
    :cond_2b
    sget-object p0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    if-ne p1, p0, :cond_37

    if-eqz v1, :cond_34

    .line 148
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_PHOTO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    :cond_34
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_PHOTO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    :cond_37
    if-eqz v1, :cond_3c

    .line 150
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_PHOTO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_3e

    :cond_3c
    sget-object p0, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_PHOTO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    :goto_3e
    return-object p0
.end method

.method public isFilterLoaded(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    .line 158
    sget-object v0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_f

    .line 159
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    if-nez p0, :cond_a

    return v1

    .line 162
    :cond_a
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;->isFilterLoaded()Z

    move-result p0

    return p0

    .line 164
    :cond_f
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    if-nez p0, :cond_14

    return v1

    .line 167
    :cond_14
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;->isFilterLoaded()Z

    move-result p0

    return p0
.end method

.method public isFilterProviderDbVersionChanged(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedFilterTab"
        }
    .end annotation

    .line 173
    invoke-direct {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->getProviderDbVersion()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "filter_provider_db_version_for_camera"

    if-nez p1, :cond_1d

    .line 176
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_filter"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_33

    :cond_1d
    const/4 v3, 0x3

    if-ne p1, v3, :cond_ea

    .line 178
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_my_filter"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 183
    :goto_33
    iget-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_50

    .line 184
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_front"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_63

    .line 186
    :cond_50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_back"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 189
    :goto_63
    iget-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result v2

    if-eqz v2, :cond_8b

    iget-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isQuickTakeRecordingRunning()Z

    move-result v2

    if-nez v2, :cond_8b

    .line 190
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_video"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_9e

    .line 192
    :cond_8b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_photo"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_9e
    if-eqz v0, :cond_ea

    .line 195
    iget-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1, v1}, Lcom/sec/android/app/camera/util/SharedPreferencesHelper;->loadPreferences(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-eq v0, v2, :cond_ea

    .line 196
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isFilterProviderDbVersionChanged: db ver {"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v4, "}, prev db ver {"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v4}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, p1, v1}, Lcom/sec/android/app/camera/util/SharedPreferencesHelper;->loadPreferences(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PlugInFilterManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1, v0}, Lcom/sec/android/app/camera/util/SharedPreferencesHelper;->savePreferences(Landroid/content/Context;Ljava/lang/String;I)V

    return v3

    :cond_ea
    return v1
.end method

.method public loadPlugInFilters()V
    .registers 9

    # aosp-port: the stock FilterProvider needs Samsung framework classes that
    # AOSP does not ship. Skip plug-in filter loading instead of crashing the
    # whole camera when its ContentProvider cannot be reached.
    return-void

    .line 205
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isRunning()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 208
    :cond_9
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->isFilterSupported()Z

    move-result v0

    if-nez v0, :cond_12

    return-void

    .line 212
    :cond_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 213
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadHeavyResources : Start["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "PlugInFilterManager"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    const/4 v5, 0x0

    if-nez v2, :cond_49

    .line 215
    new-instance v2, Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    iget-object v6, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-direct {v2, v6}, Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;-><init>(Lcom/sec/android/app/camera/interfaces/CameraContext;)V

    iput-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    .line 216
    sget-object v6, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v7, v5, [Ljava/lang/Void;

    invoke-virtual {v2, v6, v7}, Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 218
    :cond_49
    sget-object v2, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_MY_FILTER:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v2}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v2

    if-eqz v2, :cond_65

    iget-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    if-nez v2, :cond_65

    .line 219
    new-instance v2, Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    iget-object v6, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-direct {v2, v6}, Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;-><init>(Lcom/sec/android/app/camera/interfaces/CameraContext;)V

    iput-object v2, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    .line 220
    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v5, v5, [Ljava/lang/Void;

    invoke-virtual {v2, p0, v5}, Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 222
    :cond_65
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadHeavyResources : End["

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "] ["

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public resetFilterSettings(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selectedFilterTab"
        }
    .end annotation

    .line 227
    iget-object v0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_b

    goto :goto_c

    :cond_b
    move v1, v2

    :goto_c
    if-nez p1, :cond_34

    .line 229
    iget-object p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 230
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    if-eqz v1, :cond_21

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_23

    :cond_21
    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    :goto_23
    invoke-interface {p0, p1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    goto :goto_5c

    .line 232
    :cond_27
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    if-eqz v1, :cond_2e

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_PHOTO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_30

    :cond_2e
    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_PHOTO_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    :goto_30
    invoke-interface {p0, p1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    goto :goto_5c

    :cond_34
    const/4 v0, 0x3

    if-ne p1, v0, :cond_5c

    .line 235
    iget-object p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isRecordingMode()Z

    move-result p1

    if-eqz p1, :cond_50

    .line 236
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    if-eqz v1, :cond_4a

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_4c

    :cond_4a
    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_VIDEO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    :goto_4c
    invoke-interface {p0, p1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    goto :goto_5c

    .line 238
    :cond_50
    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    if-eqz v1, :cond_57

    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->FRONT_PHOTO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    goto :goto_59

    :cond_57
    sget-object p1, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->BACK_PHOTO_MY_FILTER:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    :goto_59
    invoke-interface {p0, p1, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->set(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;I)V

    :cond_5c
    :goto_5c
    return-void
.end method

.method public saveOrder(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "type",
            "currentFilterIdList",
            "previousFilterIdList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 245
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->isFilterLoaded(Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 246
    sget-object v0, Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;->FILTER:Lcom/sec/android/app/camera/interfaces/PlugInFilterManager$Type;

    if-ne p1, v0, :cond_16

    .line 247
    iget-object p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;

    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0, p2, p3}, Lcom/sec/android/app/camera/plugin/PlugInFilterLoader;->saveOrder(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_21

    .line 249
    :cond_16
    iget-object p1, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mPlugInMyFilterLoader:Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;

    iget-object p0, p0, Lcom/sec/android/app/camera/plugin/PlugInFilterManagerImpl;->mCameraContext:Lcom/sec/android/app/camera/interfaces/CameraContext;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0, p2, p3}, Lcom/sec/android/app/camera/plugin/PlugInMyFilterLoader;->saveOrder(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_21
    :goto_21
    return-void
.end method
