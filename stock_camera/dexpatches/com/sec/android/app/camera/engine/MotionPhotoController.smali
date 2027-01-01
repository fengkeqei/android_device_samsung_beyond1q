.class Lcom/sec/android/app/camera/engine/MotionPhotoController;
.super Ljava/lang/Object;
.source "MotionPhotoController.java"

# interfaces
.implements Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$OnInfoListener;
.implements Lcom/sec/android/app/camera/interfaces/InternalEngine$PreviewCallbackListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;
    }
.end annotation


# static fields
.field private static final APEX_PACKAGE_VERSION_SUPPORTING_AUDIO_RECORDING:Ljava/lang/String; = "3.2.00"

.field private static final FPS_FACTOR_15:I = 0x2

.field private static final FPS_FACTOR_30:I = 0x1

.field private static final RECORDING_COMPLETE_SOUND_DURATION:I = 0x1c2

.field private static final TAG:Ljava/lang/String; = "MotionPhotoController"


# instance fields
.field private final mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

.field private final mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

.field private mIsAudioRecordingSupported:Z

.field private mIsEffectMode:Z

.field private mIsMotionPhotoStarted:Z

.field private mLastPreviewTimeStamp:J

.field private final mLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

.field private mProxyWrapper:Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

.field private final mRequestIds:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final mStoreCompletedConditionDepot:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/concurrent/locks/Condition;",
            ">;"
        }
    .end annotation
.end field

.field private mTimeStampOffset:J


# direct methods
.method constructor <init>(Lcom/sec/android/app/camera/engine/CommonEngine;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "engine"
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mStoreCompletedConditionDepot:Ljava/util/HashMap;

    .line 71
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mRequestIds:Ljava/util/Deque;

    .line 72
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    const-wide/16 v0, 0x0

    .line 79
    iput-wide v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLastPreviewTimeStamp:J

    .line 86
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    .line 87
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p1

    invoke-interface {p1}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraSettings()Lcom/sec/android/app/camera/interfaces/CameraSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    .line 88
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->checkMotionPhotoFeature()V

    return-void
.end method

.method private checkMotionPhotoFeature()V
    .registers 3

    .line 369
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.sec.android.app.apex"

    invoke-static {v0, v1}, Lcom/sec/android/app/camera/util/PackageUtil;->getPackageVersion(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1d

    const-string v1, "3.2.00"

    .line 370
    invoke-static {v0, v1}, Lcom/sec/android/app/camera/util/PackageUtil;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1d

    const/4 v0, 0x1

    .line 371
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsAudioRecordingSupported:Z

    :cond_1d
    return-void
.end method

.method private getPreviewFpsRange()[I
    .registers 5

    .line 382
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCapability()Lcom/sec/android/app/camera/interfaces/Capability;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/Capability;->getAvailableEffectPreviewFpsRange()Landroid/util/Range;

    move-result-object v0

    .line 384
    iget-boolean v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsEffectMode:Z

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz v1, :cond_2e

    if-eqz v0, :cond_2e

    new-array p0, v3, [I

    const/4 v1, 0x0

    .line 385
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, p0, v1

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p0, v2

    return-object p0

    .line 387
    :cond_2e
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result p0

    if-ne p0, v2, :cond_3c

    new-array p0, v3, [I

    .line 388
    fill-array-data p0, :array_42

    return-object p0

    :cond_3c
    new-array p0, v3, [I

    .line 390
    fill-array-data p0, :array_4a

    return-object p0

    :array_42
    .array-data 4
        0x7
        0x1e
    .end array-data

    :array_4a
    .array-data 4
        0xa
        0x1e
    .end array-data
.end method

.method private getRecordingFpsFactor()I
    .registers 3

    .line 399
    sget-object p0, Lcom/samsung/android/camera/feature/IntegerTag;->MOTION_PHOTO_RECORDING_FPS:Lcom/samsung/android/camera/feature/IntegerTag;

    invoke-static {p0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/IntegerTag;)I

    move-result p0

    const/16 v0, 0xf

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x1e

    if-ne p0, v0, :cond_10

    const/4 p0, 0x1

    return p0

    .line 405
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not supported motion photo recording fps : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/feature/IntegerTag;->MOTION_PHOTO_RECORDING_FPS:Lcom/samsung/android/camera/feature/IntegerTag;

    invoke-static {v1}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/IntegerTag;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2f
    const/4 p0, 0x2

    return p0
.end method

.method private handleApexCaptureDone()V
    .registers 4

    .line 417
    iget-boolean v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsAudioRecordingSupported:Z

    if-nez v0, :cond_5

    return-void

    .line 420
    :cond_5
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getCameraAudioManager()Lcom/sec/android/app/camera/interfaces/CameraAudioManager;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;->MOTION_PHOTO_RECORDING_COMPLETE:Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/sec/android/app/camera/interfaces/CameraAudioManager;->playSound(Lcom/sec/android/app/camera/interfaces/CameraAudioManager$SoundId;I)V

    .line 421
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;->VIDEO_RECORD:Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;

    invoke-interface {p0, v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->playHaptic(Lcom/sec/android/app/camera/interfaces/CameraContext$HapticPattern;)V

    return-void
.end method

.method private handleApexRecorderStarted()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    if-nez v0, :cond_c

    const-string p0, "MotionPhotoController"

    const-string v0, "handleApexInfoRecorderStarted : MotionPhotoComposer is released"

    .line 432
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 435
    :cond_c
    iget-boolean v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsEffectMode:Z

    if-eqz v1, :cond_20

    .line 436
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getEffectController()Lcom/sec/android/app/camera/engine/EffectController;

    move-result-object v0

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    invoke-virtual {p0}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/engine/EffectController;->startRecording(Landroid/view/Surface;)V

    goto :goto_2a

    .line 438
    :cond_20
    invoke-virtual {v0}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->getToken()I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;->newInstance(I)Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mProxyWrapper:Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

    :goto_2a
    return-void
.end method

.method private releaseApexRecordingProxy()V
    .registers 3

    .line 450
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mProxyWrapper:Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

    if-eqz v0, :cond_e

    .line 451
    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;->release()V

    const/4 v0, 0x0

    .line 452
    iput-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mProxyWrapper:Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

    const-wide/16 v0, 0x0

    .line 453
    iput-wide v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLastPreviewTimeStamp:J

    :cond_e
    return-void
.end method

.method private signalToStoreCompletedCondition(Landroid/os/Bundle;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    const-string v0, "id"

    .line 466
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 468
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mStoreCompletedConditionDepot:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/concurrent/locks/Condition;

    if-eqz p0, :cond_18

    .line 470
    invoke-interface {p0}, Ljava/util/concurrent/locks/Condition;->signal()V

    goto :goto_20

    :cond_18
    const-string p0, "MotionPhotoController"

    const-string/jumbo p1, "signalToStoreCompletedCondition : storeCompletedCondition is null"

    .line 472
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_20
    return-void
.end method


# virtual methods
.method isAudioRecordingSupported()Z
    .registers 1

    .line 149
    iget-boolean p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsAudioRecordingSupported:Z

    return p0
.end method

.method public isEnabled()Z
    .registers 1

    .line 93
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->isMotionPhotoEnabled()Z

    move-result p0

    return p0
.end method

.method isMotionPhotoEnabled()Z
    .registers 4

    .line 158
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getShootingModeFeature()Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/android/app/camera/interfaces/ShootingModeFeature;->isMotionPhotoSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    return v1

    .line 161
    :cond_12
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v2, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->MOTION_PHOTO:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    invoke-interface {v0, v2}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v0

    if-nez v0, :cond_1d

    return v1

    .line 164
    :cond_1d
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {p0}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->isAttachMode()Z

    move-result p0

    if-eqz p0, :cond_26

    return v1

    :cond_26
    const/4 p0, 0x1

    return p0
.end method

.method public onInfo(IIILjava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "what",
            "ext1",
            "ext2",
            "data"
        }
    .end annotation

    const-string p3, "MotionPhotoController"

    .line 98
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 100
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onInfo - what "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ext1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " data "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p2, 0x2723

    if-eq p1, p2, :cond_4b

    const/16 p2, 0x2724

    if-eq p1, p2, :cond_4b

    packed-switch p1, :pswitch_data_74

    goto :goto_68

    .line 110
    :pswitch_3d
    check-cast p4, Landroid/os/Bundle;

    invoke-direct {p0, p4}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->signalToStoreCompletedCondition(Landroid/os/Bundle;)V

    goto :goto_68

    .line 106
    :pswitch_43
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->releaseApexRecordingProxy()V

    goto :goto_68

    .line 103
    :pswitch_47
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->handleApexRecorderStarted()V

    goto :goto_68

    .line 115
    :cond_4b
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->handleApexCaptureDone()V
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_4e} :catch_51
    .catchall {:try_start_7 .. :try_end_4e} :catchall_4f

    goto :goto_68

    :catchall_4f
    move-exception p1

    goto :goto_6e

    :catch_51
    move-exception p1

    .line 121
    :try_start_52
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "onInfo - process fail for callback "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catchall {:try_start_52 .. :try_end_68} :catchall_4f

    .line 123
    :goto_68
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_6e
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 124
    throw p1

    :pswitch_data_74
    .packed-switch 0x2718
        :pswitch_47
        :pswitch_43
        :pswitch_3d
        :pswitch_3d
    .end packed-switch
.end method

.method public onPreviewFrame(Ljava/nio/ByteBuffer;Lcom/samsung/android/camera/core2/callback/PreviewCallback$DataInfo;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "previewData",
            "info"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 131
    :try_start_5
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mProxyWrapper:Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

    if-eqz v0, :cond_2f

    .line 132
    iget-wide v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLastPreviewTimeStamp:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_18

    const-string v0, "MotionPhotoController"

    const-string v1, "onPreviewFrame : first preview frame received"

    .line 133
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :cond_18
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/callback/PreviewCallback$DataInfo;->getTimeStamp()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLastPreviewTimeStamp:J

    .line 136
    iget-object p2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mProxyWrapper:Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;

    const/16 v2, 0x23

    const-wide/16 v3, 0x3e8

    div-long/2addr v0, v3

    iget-wide v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mTimeStampOffset:J

    sub-long/2addr v0, v3

    invoke-virtual {p2, p1, v2, v0, v1}, Lcom/sec/android/app/camera/engine/MotionPhotoController$ApexRecordingProxyWrapper;->queueBuffer(Ljava/nio/ByteBuffer;IJ)V
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_35

    .line 139
    :cond_2f
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_35
    move-exception p1

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 140
    throw p1
.end method

.method prepareStore(Ljava/lang/Long;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "timeStamp"
        }
    .end annotation

    const-string v0, "MotionPhotoController"

    .line 176
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 178
    :try_start_7
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    if-nez v1, :cond_16

    const-string p1, "prepareStore : Returned, because MotionPhotoComposer is released"

    .line 179
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_10} :catch_6e
    .catchall {:try_start_7 .. :try_end_10} :catchall_6c

    .line 210
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    .line 192
    :cond_16
    :try_start_16
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const-wide/16 v5, 0x3e8

    if-nez v1, :cond_32

    .line 193
    iget-wide v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLastPreviewTimeStamp:J

    cmp-long v3, v1, v3

    if-lez v3, :cond_2d

    .line 195
    div-long/2addr v1, v5

    iget-wide v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mTimeStampOffset:J

    :goto_2b
    sub-long/2addr v1, v3

    goto :goto_3a

    .line 198
    :cond_2d
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_3a

    .line 202
    :cond_32
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    div-long/2addr v1, v5

    iget-wide v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mTimeStampOffset:J

    goto :goto_2b

    .line 204
    :goto_3a
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    iget-object v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v3}, Lcom/sec/android/app/camera/engine/CommonEngine;->getOrientationForCapture()I

    move-result v3

    invoke-virtual {p1, v3, v1, v2}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->store(IJ)J

    move-result-wide v1

    .line 205
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prepareStore : MotionPhotoComposer store id("

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ")"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mRequestIds:Ljava/util/Deque;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z
    :try_end_6b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_6b} :catch_6e
    .catchall {:try_start_16 .. :try_end_6b} :catchall_6c

    goto :goto_85

    :catchall_6c
    move-exception p1

    goto :goto_8b

    :catch_6e
    move-exception p1

    .line 208
    :try_start_6f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "prepareStore fail - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_85
    .catchall {:try_start_6f .. :try_end_85} :catchall_6c

    .line 210
    :goto_85
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_8b
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 211
    throw p1
.end method

.method start()V
    .registers 5

    .line 221
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mTimeStampOffset:J

    .line 222
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->registerPreviewCallbackListener(Lcom/sec/android/app/camera/interfaces/InternalEngine$PreviewCallbackListener;)V

    return-void
.end method

.method startMotionPhoto()V
    .registers 10

    const-string v0, "MotionPhotoController"

    .line 231
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 233
    :try_start_7
    iget-boolean v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsMotionPhotoStarted:Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_9} :catch_de
    .catchall {:try_start_7 .. :try_end_9} :catchall_dc

    if-eqz v1, :cond_11

    .line 267
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :cond_11
    :try_start_11
    const-string/jumbo v1, "startMotionPhoto"

    .line 236
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    .line 237
    iput-boolean v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsMotionPhotoStarted:Z

    .line 239
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    if-nez v2, :cond_33

    .line 240
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/CommonEngine;->getCameraContext()Lcom/sec/android/app/camera/interfaces/CameraContext;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/android/app/camera/interfaces/CameraContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "CameraMotionPhotoComposerReferenceTag"

    invoke-static {v2, v3}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Factory;->create(Landroid/content/Context;Ljava/lang/String;)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    .line 241
    invoke-virtual {v2, p0}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->setOnInfoListener(Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$OnInfoListener;)V

    .line 244
    :cond_33
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/CommonEngine;->isEffectProcessorActivated()Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsEffectMode:Z

    .line 246
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/CommonEngine;->getFixedSurfaceSize()Landroid/util/Size;

    move-result-object v2

    .line 247
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v3}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v3

    if-ne v3, v1, :cond_4c

    const-string v3, "front"

    goto :goto_4e

    :cond_4c
    const-string v3, "rear"

    .line 248
    :goto_4e
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    invoke-interface {v4}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->getCameraFacing()I

    move-result v4

    const/4 v5, 0x0

    if-ne v4, v1, :cond_63

    iget-object v4, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v6, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->SAVE_AS_FLIPPED:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 249
    invoke-interface {v4, v6}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v4

    if-ne v4, v1, :cond_63

    move v4, v1

    goto :goto_64

    :cond_63
    move v4, v5

    .line 251
    :goto_64
    iget-object v6, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    new-instance v7, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    invoke-direct {v7}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;-><init>()V

    .line 252
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v8

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v7, v8, v2}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setPreviewSize(II)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    .line 253
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->getPreviewFpsRange()[I

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setPreviewFpsRange([I)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    .line 254
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->getRecordingFpsFactor()I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setFpsFactor(I)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    iget-boolean v7, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsEffectMode:Z

    .line 255
    invoke-virtual {v2, v7}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setEffectRecording(Z)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    .line 256
    invoke-virtual {v2, v1}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setUseIntrinsicTimestamp(Z)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    iget-boolean v7, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsEffectMode:Z

    if-nez v7, :cond_97

    move v7, v1

    goto :goto_98

    :cond_97
    move v7, v5

    .line 257
    :goto_98
    invoke-virtual {v2, v7}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setAllocPreviewBuffer(Z)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    .line 258
    invoke-virtual {v2, v4}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->setSaveAsFlipped(Z)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    const-string v4, "cam-id"

    .line 259
    invoke-virtual {v2, v4, v3}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v2

    const-string v3, "capture-heif"

    iget-object v4, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mCameraSettings:Lcom/sec/android/app/camera/interfaces/CameraSettings;

    sget-object v7, Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;->HEIF:Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;

    .line 260
    invoke-interface {v4, v7}, Lcom/sec/android/app/camera/interfaces/CameraSettings;->get(Lcom/sec/android/app/camera/interfaces/CameraSettings$Key;)I

    move-result v4

    if-ne v4, v1, :cond_b3

    goto :goto_b4

    :cond_b3
    move v1, v5

    :goto_b4
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v1

    const-string v2, "audio-enable"

    iget-boolean v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsAudioRecordingSupported:Z

    .line 261
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v1

    const-string v2, "capture-button-sound-duration"

    const/16 v3, 0x1c2

    .line 262
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;

    move-result-object v1

    .line 263
    invoke-virtual {v1}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters$Builder;->build()Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters;

    move-result-object v1

    .line 251
    invoke-virtual {v6, v1}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->start(Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$Parameters;)V
    :try_end_db
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_db} :catch_de
    .catchall {:try_start_11 .. :try_end_db} :catchall_dc

    goto :goto_f6

    :catchall_dc
    move-exception v0

    goto :goto_fc

    :catch_de
    move-exception v1

    .line 265
    :try_start_df
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startMotionPhoto fail - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f6
    .catchall {:try_start_df .. :try_end_f6} :catchall_dc

    .line 267
    :goto_f6
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_fc
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 268
    throw v0
.end method

.method stop()V
    .registers 3

    .line 277
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/engine/CommonEngine;->unregisterPreviewCallbackListener(Lcom/sec/android/app/camera/interfaces/InternalEngine$PreviewCallbackListener;)V

    .line 279
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_a
    const-string v0, "MotionPhotoController"

    const-string/jumbo v1, "stop"

    .line 281
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_4a

    if-nez v0, :cond_1c

    .line 294
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    .line 285
    :cond_1c
    :try_start_1c
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->stopMotionPhoto()V

    .line 286
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/MotionPhotoController;->releaseApexRecordingProxy()V

    .line 287
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    invoke-virtual {v0}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->release()V

    .line 288
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->setOnInfoListener(Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer$OnInfoListener;)V

    .line 289
    iput-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    .line 290
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mStoreCompletedConditionDepot:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/engine/-$$Lambda$z77-jCpmE1-0kTxVkAwCASFbZnE;->INSTANCE:Lcom/sec/android/app/camera/engine/-$$Lambda$z77-jCpmE1-0kTxVkAwCASFbZnE;

    invoke-interface {v0, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 291
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mRequestIds:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->clear()V

    .line 292
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mStoreCompletedConditionDepot:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    :try_end_44
    .catchall {:try_start_1c .. :try_end_44} :catchall_4a

    .line 294
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_4a
    move-exception v0

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 295
    throw v0
.end method

.method stopMotionPhoto()V
    .registers 5

    const-string v0, "MotionPhotoController"

    .line 304
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 306
    :try_start_7
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    if-eqz v1, :cond_30

    iget-boolean v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsMotionPhotoStarted:Z

    if-nez v1, :cond_10

    goto :goto_30

    :cond_10
    const-string/jumbo v1, "stopMotionPhoto"

    .line 309
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 310
    iput-boolean v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mIsMotionPhotoStarted:Z

    .line 311
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->isEffectProcessorActivated()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 312
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mEngine:Lcom/sec/android/app/camera/engine/CommonEngine;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/CommonEngine;->getEffectController()Lcom/sec/android/app/camera/engine/EffectController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/EffectController;->stopRecording()V

    .line 314
    :cond_2a
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    invoke-virtual {v1}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->stop()V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_2f} :catch_38
    .catchall {:try_start_7 .. :try_end_2f} :catchall_36

    goto :goto_54

    .line 318
    :cond_30
    :goto_30
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_36
    move-exception v0

    goto :goto_5a

    :catch_38
    move-exception v1

    .line 316
    :try_start_39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "stopMotionPhoto failed : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catchall {:try_start_39 .. :try_end_54} :catchall_36

    .line 318
    :goto_54
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_5a
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 319
    throw v0
.end method

.method store(Landroid/content/ContentValues;Landroid/os/ParcelFileDescriptor;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "values",
            "parcelFileDescriptor"
        }
    .end annotation

    const-string v0, "MotionPhotoController"

    const-string v1, "Capture - StoreMotionPhoto"

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mRequestIds:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->isEmpty()Z

    move-result v2

    if-nez v2, :aosp_have_id

    const-string v2, "store : no prepared request id"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :aosp_have_id
    .line 331
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v2, 0x0

    .line 333
    :try_start_a
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    if-nez v3, :cond_1d

    const-string/jumbo p1, "store : Returned, because MotionPhotoComposer is released"

    .line 334
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_99
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_14} :catch_99
    .catchall {:try_start_a .. :try_end_14} :catchall_97

    .line 359
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 360
    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    return-void

    :cond_1d
    const/4 v3, 0x1

    .line 337
    :try_start_1e
    invoke-static {v1, v3}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    .line 338
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v3

    .line 339
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mRequestIds:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 340
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "store id "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    iget-object v6, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mRequestIds:Ljava/util/Deque;

    invoke-interface {v6}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    .line 342
    iget-object v6, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mStoreCompletedConditionDepot:Ljava/util/HashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v7, "id"

    .line 345
    invoke-virtual {v6, v7, v4, v5}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v7, "key-value"

    .line 346
    invoke-virtual {v6, v7, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v7, "pfd"

    .line 347
    invoke-virtual {v6, v7, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 348
    iget-object p2, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mMotionPhotoComposer:Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;

    invoke-virtual {p2, v6}, Lcom/samsung/android/apex/motionphoto/composer/SemMotionPhotoComposer;->setStoreData(Landroid/os/Bundle;)V

    const-wide/16 v6, 0xa

    .line 350
    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v3, v6, v7, p2}, Ljava/util/concurrent/locks/Condition;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p2

    if-eqz p2, :cond_87

    const-string p2, "sef_file_type"

    const/16 v3, 0xa30

    .line 351
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, p2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_8d

    :cond_87
    const-string/jumbo p1, "store : wait timeout"

    .line 353
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    :goto_8d
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mStoreCompletedConditionDepot:Ljava/util/HashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_96
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_96} :catch_99
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_96} :catch_99
    .catchall {:try_start_1e .. :try_end_96} :catchall_97

    goto :goto_b1

    :catchall_97
    move-exception p1

    goto :goto_ba

    :catch_99
    move-exception p1

    .line 357
    :try_start_9a
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "store fail - "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b1
    .catchall {:try_start_9a .. :try_end_b1} :catchall_97

    .line 359
    :goto_b1
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 360
    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    return-void

    .line 359
    :goto_ba
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/MotionPhotoController;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 360
    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    .line 361
    throw p1
.end method
