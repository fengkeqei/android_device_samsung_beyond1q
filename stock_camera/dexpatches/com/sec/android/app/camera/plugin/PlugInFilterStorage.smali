.class public Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;
.super Ljava/lang/Object;
.source "PlugInFilterStorage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.samsung.android.provider.filterprovider/filters"

.field private static final BASE_URI:Landroid/net/Uri;

.field private static final FILTER_ORDER:Ljava/lang/String; = "filter_order"

.field private static final INDEX_FILENAME:I = 0x2

.field private static final INDEX_ID:I = 0x0

.field private static final INDEX_NAME:I = 0x1

.field private static final INDEX_PACKAGE_NAME:I = 0xa

.field private static final TAG:Ljava/lang/String; = "PlugInFilterStorage"

.field private static mFilterList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;",
            ">;"
        }
    .end annotation
.end field

.field private static final mLock:Ljava/lang/Object;

.field private static final mPreloadFilterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    const-string v0, "content://com.samsung.android.provider.filterprovider/filters"

    .line 38
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->BASE_URI:Landroid/net/Uri;

    const-string v1, "com.linecorp.aillis.filter.libdelicious.so"

    const-string v2, "com.linecorp.b612.filter.libriddle.so"

    const-string v3, "com.pinguo.camera360filter.libgold.so"

    const-string v4, "com.pinguo.camera360filter.libsweet.so"

    const-string v5, "com.thundersoft.ucamera.filter.libnostalgia.so"

    const-string v6, "com.thundersoft.ucamera.filter.librose.so"

    const-string v7, "com.candycamera.android.filter.libmonogram.so"

    const-string v8, "com.candycamera.android.filter.libeveryday.so"

    const-string v9, "com.linecorp.aillis.filter.libsunrise.so"

    const-string v10, "com.thundersoft.ucamera.filter.libmaple.so"

    const-string v11, "com.pinguo.camera360filter.libmemory.so"

    const-string v12, "com.candycamera.android.filter.libcookiencream.so"

    .line 46
    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mPreloadFilterList:Ljava/util/List;

    .line 64
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addPlugInFilters(Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 72
    sget-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 73
    :try_start_3
    sget-object v1, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getFilterIndex()I

    move-result v2

    invoke-virtual {v1, v2, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 74
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method public static clear()V
    .registers 2

    const-string v0, "PlugInFilterStorage"

    const-string v1, "clear PlugInFilterLoader"

    .line 81
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    sget-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_a
    sget-object v1, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 84
    monitor-exit v0

    return-void

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static getFilterForSet(Landroid/content/Context;IZ)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "id",
            "isFilterLoaded"
        }
    .end annotation

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PlugInFilterStorage"

    const/4 v2, 0x0

    if-eqz p2, :cond_1b

    .line 101
    invoke-static {p1}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->getPlugInFilter(I)Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;

    move-result-object p0

    if-nez p0, :cond_11

    return-object v2

    .line 105
    :cond_11
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getLibName()Ljava/lang/String;

    move-result-object p1

    .line 106
    invoke-virtual {p0}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_73

    .line 108
    :cond_1b
    :try_start_1b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->BASE_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "filter_order"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_2a} :catch_6c

    if-eqz p0, :cond_60

    .line 109
    :try_start_2c
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p2

    if-lez p2, :cond_60

    .line 110
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    :cond_35
    const/4 p2, 0x0

    .line 112
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    if-ne p1, p2, :cond_4a

    const/4 p1, 0x2

    .line 113
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_2c .. :try_end_41} :catchall_51

    const/16 p2, 0xa

    .line 114
    :try_start_43
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_48

    goto :goto_62

    :catchall_48
    move-exception p2

    goto :goto_53

    .line 117
    :cond_4a
    :try_start_4a
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2
    :try_end_4e
    .catchall {:try_start_4a .. :try_end_4e} :catchall_51

    if-nez p2, :cond_35

    goto :goto_60

    :catchall_51
    move-exception p2

    move-object p1, v2

    :goto_53
    if-eqz p0, :cond_5d

    .line 108
    :try_start_55
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5d

    :catchall_59
    move-exception p0

    :try_start_5a
    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5d
    :goto_5d
    throw p2
    :try_end_5e
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_5e} :catch_5e

    :catch_5e
    move-object p0, v2

    goto :goto_6e

    :cond_60
    :goto_60
    move-object p1, v2

    move-object p2, p1

    :goto_62
    if-eqz p0, :cond_6a

    .line 119
    :try_start_64
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_67
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_67} :catch_68

    goto :goto_6a

    :catch_68
    move-object p0, p2

    goto :goto_6e

    :cond_6a
    :goto_6a
    move-object p0, p2

    goto :goto_73

    :catch_6c
    move-object p0, v2

    move-object p1, p0

    :goto_6e
    const-string p2, "getFilterForSet : Cursor failed."

    .line 120
    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_73
    if-eqz p1, :cond_ad

    if-eqz p0, :cond_ad

    .line 125
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 v2, 0x2c

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "getFilterForSet = filter file name : "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_ad
    return-object v2
.end method

.method public static getFilterNameByFilterId(Landroid/content/Context;IZ)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "filterId",
            "isFilterLoaded"
        }
    .end annotation

    # beyond1q camera port: the stock implementation queries the Samsung
    # FilterProvider ContentResolver from the UI thread (called from
    # VideoPresenter.sendSALogForRecording when a recording starts). AOSP has no
    # Samsung framework stack behind that provider, and blocking on its
    # acquireProvider freezes the camera's main thread -> "Input dispatching
    # timed out" ANR while recording, which makes the stop button unresponsive
    # and the recording get discarded. The filter name is only used for
    # analytics logging, so return "no filter" without touching the provider.
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getFilterPackageNameByFilterId(Landroid/content/Context;IZ)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "id",
            "isFilterLoaded"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_35

    .line 187
    sget-object p2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter p2

    move-object p0, v1

    .line 189
    :goto_8
    :try_start_8
    sget-object v2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_2d

    .line 190
    sget-object v2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 191
    sget-object v3, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;

    if-eqz v2, :cond_2a

    .line 193
    invoke-virtual {v2}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getDBId()I

    move-result v3

    if-ne p1, v3, :cond_2a

    .line 194
    invoke-virtual {v2}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getPackageName()Ljava/lang/String;

    move-result-object p0
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_2a} :catch_31
    .catchall {:try_start_8 .. :try_end_2a} :catchall_2f

    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 201
    :cond_2d
    :try_start_2d
    monitor-exit p2

    goto :goto_7e

    :catchall_2f
    move-exception p0

    goto :goto_33

    .line 199
    :catch_31
    monitor-exit p2

    return-object v1

    .line 201
    :goto_33
    monitor-exit p2
    :try_end_34
    .catchall {:try_start_2d .. :try_end_34} :catchall_2f

    throw p0

    .line 203
    :cond_35
    :try_start_35
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->BASE_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "filter_order"

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_44} :catch_76

    if-eqz p0, :cond_70

    .line 204
    :try_start_46
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p2

    if-lez p2, :cond_70

    .line 205
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 207
    :cond_4f
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    if-ne p1, p2, :cond_5d

    const/16 p1, 0xa

    .line 208
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    move-object v1, p1

    goto :goto_70

    .line 211
    :cond_5d
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2
    :try_end_61
    .catchall {:try_start_46 .. :try_end_61} :catchall_64

    if-nez p2, :cond_4f

    goto :goto_70

    :catchall_64
    move-exception p1

    if-eqz p0, :cond_6f

    .line 203
    :try_start_67
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6f

    :catchall_6b
    move-exception p0

    :try_start_6c
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6f
    :goto_6f
    throw p1

    :cond_70
    :goto_70
    if-eqz p0, :cond_7d

    .line 213
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_75
    .catch Ljava/lang/RuntimeException; {:try_start_6c .. :try_end_75} :catch_76

    goto :goto_7d

    :catch_76
    const-string p0, "PlugInFilterStorage"

    const-string p1, "getFilterPackageNameByFilterId : Cursor failed."

    .line 214
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7d
    :goto_7d
    move-object p0, v1

    :goto_7e
    return-object p0
.end method

.method public static getPlugInFilter(I)Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 228
    sget-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 229
    :try_start_3
    sget-object v1, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    if-eqz v1, :cond_2b

    const/4 v1, 0x0

    .line 230
    :goto_8
    sget-object v2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2b

    .line 231
    sget-object v2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 232
    sget-object v3, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;

    if-eqz v2, :cond_28

    .line 233
    invoke-virtual {v2}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getDBId()I

    move-result v3

    if-ne v3, p0, :cond_28

    .line 234
    monitor-exit v0

    return-object v2

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 238
    :cond_2b
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_2e
    move-exception p0

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_2e

    throw p0
.end method

.method public static getPlugInFilterList()Landroid/util/SparseArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;",
            ">;"
        }
    .end annotation

    .line 248
    sget-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_3
    sget-object v1, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    .line 250
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static isPreloadFilter(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "packageName",
            "libName"
        }
    .end annotation

    const-string v0, "com.samsung.android.provider.filterprovider"

    .line 262
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    sget-object p0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mPreloadFilterList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method public static isUninstalledFilter(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filterId"
        }
    .end annotation

    .line 271
    sget-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    .line 273
    :goto_5
    :try_start_5
    sget-object v3, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_27

    .line 274
    sget-object v3, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;

    if-eqz v3, :cond_24

    .line 275
    invoke-virtual {v3}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;->getDBId()I

    move-result v3

    if-ne v3, p0, :cond_24

    move p0, v4

    goto :goto_28

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_27
    move p0, v1

    :goto_28
    if-nez p0, :cond_2b

    move v1, v4

    .line 280
    :cond_2b
    monitor-exit v0

    return v1

    :catchall_2d
    move-exception p0

    .line 281
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method static updateFilterIndex(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 290
    sget-object v0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 291
    :try_start_3
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    const/4 v2, 0x0

    .line 294
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v4, v2, 0x1

    .line 295
    invoke-static {v3}, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->getPlugInFilter(I)Lcom/sec/android/app/camera/plugin/PlugInFilterStorage$PlugInFilter;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move v2, v4

    goto :goto_d

    .line 298
    :cond_28
    sget-object p0, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 299
    sput-object v1, Lcom/sec/android/app/camera/plugin/PlugInFilterStorage;->mFilterList:Landroid/util/SparseArray;

    .line 300
    monitor-exit v0

    return-void

    :catchall_31
    move-exception p0

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p0
.end method
