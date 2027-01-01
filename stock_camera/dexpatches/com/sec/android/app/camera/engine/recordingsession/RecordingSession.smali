.class Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;
.super Ljava/lang/Object;
.source "RecordingSession.java"

# interfaces
.implements Landroid/media/MediaRecorder$OnInfoListener;
.implements Landroid/media/MediaRecorder$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;,
        Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;
    }
.end annotation


# static fields
.field private static final CHECK_RECORDING_TICK_TIME_INTERVAL:I = 0x64

.field private static final CHECK_REMAINING_STORAGE_INTERVAL:I = 0x5

.field private static final TAG:Ljava/lang/String; = "RecordingSession"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

.field private final mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

.field private final mHandler:Landroid/os/Handler;

.field private mIsAudioStarted:Z

.field private mIsMainSession:Z

.field private mIsVideoStarted:Z

.field private final mMediaRecorder:Landroid/media/MediaRecorder;

.field private final mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

.field private mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

.field private final mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

.field private final mRecordingTickRunnable:Ljava/lang/Runnable;

.field private final mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

.field private final mSurface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "builder"
        }
    .end annotation

    .line 120
    new-instance v0, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;

    invoke-direct {v0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;-><init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)V

    invoke-direct {p0, v0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;-><init>(Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)V

    return-void
.end method

.method constructor <init>(Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "container",
            "builder"
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsMainSession:Z

    .line 74
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsAudioStarted:Z

    .line 75
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsVideoStarted:Z

    .line 77
    new-instance v0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;

    invoke-direct {v0, p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;-><init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mRecordingTickRunnable:Ljava/lang/Runnable;

    .line 103
    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;->mContext:Landroid/content/Context;
    invoke-static {p2}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;->access$500(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    .line 104
    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;->mSurface:Landroid/view/Surface;
    invoke-static {p2}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;->access$600(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSurface:Landroid/view/Surface;

    .line 105
    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;->mListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;
    invoke-static {p2}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;->access$700(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$Builder;)Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    move-result-object p2

    iput-object p2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    .line 107
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;->getDbInfo()Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    .line 108
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;->getNextDbInfo()Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    .line 109
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;->getFileInfo()Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    .line 110
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;->getSettingInfo()Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    .line 111
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SessionContainer;->getMediaRecorder()Landroid/media/MediaRecorder;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    return-object p0
.end method

.method static synthetic access$100(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Z
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->checkRemainingStorageWhileRecording()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Ljava/lang/Runnable;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mRecordingTickRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$400(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Landroid/os/Handler;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private checkRemainingStorageWhileRecording()Z
    .registers 9

    .line 561
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getCurrentFileDurationInMs()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    const/4 v1, 0x0

    if-nez v0, :cond_11

    return v1

    .line 564
    :cond_11
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getCurrentFileDurationInMs()J

    move-result-wide v6

    div-long/2addr v6, v2

    const-wide/16 v2, 0x5

    rem-long/2addr v6, v2

    cmp-long v0, v6, v4

    if-eqz v0, :cond_20

    return v1

    .line 567
    :cond_20
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getStorage()I

    move-result v0

    invoke-static {v0}, Lcom/sec/android/app/camera/util/StorageUtils;->isUnlimitedVideoFileSizeSupported(I)Z

    move-result v0

    if-nez v0, :cond_2d

    return v1

    .line 570
    :cond_2d
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxDurationInMs()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_37

    return v1

    .line 573
    :cond_37
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxFileSize()J

    move-result-wide v2

    const-wide v6, 0xffffffffL

    cmp-long v0, v2, v6

    if-gtz v0, :cond_47

    return v1

    .line 576
    :cond_47
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getStorage()I

    move-result p0

    invoke-static {p0}, Lcom/sec/android/app/camera/util/StorageUtils;->getAvailableStorage(I)J

    move-result-wide v2

    cmp-long p0, v2, v4

    if-ltz p0, :cond_5d

    const-wide/32 v4, 0x1e00000

    cmp-long p0, v2, v4

    if-gez p0, :cond_5d

    const/4 v1, 0x1

    :cond_5d
    return v1
.end method

.method private getFileNameFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "uri"
        }
    .end annotation

    .line 588
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "_data"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_37

    .line 589
    :try_start_14
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p2

    if-lez p2, :cond_37

    .line 590
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 591
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    invoke-interface {p1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_14 .. :try_end_25} :catchall_2b

    if-eqz p1, :cond_2a

    .line 593
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_2a
    return-object p0

    :catchall_2b
    move-exception p0

    if-eqz p1, :cond_36

    .line 588
    :try_start_2e
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    :goto_36
    throw p0

    :cond_37
    if-eqz p1, :cond_3c

    .line 593
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_3c
    const/4 p0, 0x0

    return-object p0
.end method

.method private getVideoMimeString(I)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "outputFormat"
        }
    .end annotation

    const/4 p0, 0x1

    if-ne p1, p0, :cond_7

    const-string/jumbo p0, "video/3gpp"

    return-object p0

    :cond_7
    const-string/jumbo p0, "video/mp4"

    return-object p0
.end method

.method private isSetFlipModeRequired(I)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "facing"
        }
    .end annotation

    .line 622
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_SAVE_AS_FLIPPED_IN_MEDIA_RECORDER:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x1

    if-eq p1, v0, :cond_e

    return v1

    .line 630
    :cond_e
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getSavedAsPreviewed()I

    move-result p1

    if-nez p1, :cond_17

    return v1

    .line 634
    :cond_17
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->isPreviewRecording()Z

    move-result p0

    if-eqz p0, :cond_20

    return v1

    :cond_20
    return v0
.end method

.method private onMaxFileSizeApproaching()V
    .registers 6

    const-string v0, "RecordingSession"

    .line 644
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-interface {v1}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;->onMaxFileSizeApproaching()Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 647
    :cond_b
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxFileSize()J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    cmp-long v1, v1, v3

    if-gez v1, :cond_1b

    return-void

    :cond_1b
    const/4 v1, 0x0

    .line 652
    :try_start_1c
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-direct {p0, v1, v2}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->tempInsertToDb(Landroid/net/Uri;Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;)V

    .line 653
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setNextOutputFile(Ljava/io/FileDescriptor;)V

    .line 654
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMaxFileSizeApproaching : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_50} :catch_51

    goto :goto_56

    :catch_51
    const-string p0, "onMaxFileSizeApproaching IOException"

    .line 656
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_56
    return-void
.end method

.method private onNextOutputFileStarted()V
    .registers 6

    .line 665
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mRecordingTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 666
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->startRecordingTickTimer()V

    .line 668
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-interface {v0, p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;->onNextOutputFileStarted(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)V

    .line 670
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->reset()V

    .line 671
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getTempFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setTempFileName(Ljava/lang/String;)V

    .line 672
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    new-instance v1, Landroid/os/ParcelFileDescriptor;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/ParcelFileDescriptor;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setFileDescriptor(Landroid/os/ParcelFileDescriptor;)V

    .line 673
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForMp()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setContentUriForMp(Landroid/net/Uri;)V

    .line 674
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForSecMp()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setContentUriForSecMp(Landroid/net/Uri;)V

    .line 675
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setMimeType(Ljava/lang/String;)V

    .line 676
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setFileName(Ljava/lang/String;)V

    .line 678
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxDurationInMs()I

    move-result v1

    int-to-long v1, v1

    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v3}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getPreviousDurationInMs()J

    move-result-wide v3

    add-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setMaxDurationInMs(I)V

    .line 679
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getPreviousDurationInMs()J

    move-result-wide v1

    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v3}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getCurrentFileDurationInMs()J

    move-result-wide v3

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setPreviousDurationInMs(J)V

    .line 680
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setCurrentFileDurationInMs(J)V

    return-void
.end method

.method private startRecordingTickTimer()V
    .registers 3

    .line 687
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->isMainSession()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 688
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$RecordingSession$fwoh4uoLjsmYvY0l6Yi5c1fnKEU;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$RecordingSession$fwoh4uoLjsmYvY0l6Yi5c1fnKEU;-><init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 690
    :cond_14
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mRecordingTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private stopTimer()V
    .registers 2

    .line 697
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mRecordingTickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private tempInsertToDb(Landroid/net/Uri;Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;)V
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "requestedAttachUri",
            "dbInfo"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/android/app/camera/exception/RecordingSessionException;
        }
    .end annotation

    .line 708
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 709
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "Capture - TempInsertToDbForVideo"

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;IZ)V

    .line 710
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoEncoder()I

    move-result v1

    const/4 v3, 0x5

    if-ne v1, v3, :cond_1b

    const-string v1, "H.265"

    goto :goto_1d

    :cond_1b
    const-string v1, "H.264"

    :goto_1d
    move-object v7, v1

    .line 711
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/android/app/camera/util/RecordingUtil;->getTempVideoTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {v3}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getFacing()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".mp4"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 712
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getStorage()I

    move-result v1

    invoke-static {v1, v4}, Lcom/sec/android/app/camera/util/RecordingUtil;->createNewVideoPath(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 713
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getOutputFormat()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->getVideoMimeString(I)Ljava/lang/String;

    move-result-object v1

    const-string v11, "RecordingSession"

    if-eqz p1, :cond_64

    .line 717
    invoke-virtual {p2, p1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setContentUriForSecMp(Landroid/net/Uri;)V

    .line 718
    invoke-virtual {p2, p1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setContentUriForMp(Landroid/net/Uri;)V

    goto :goto_9f

    .line 723
    :cond_64
    :try_start_64
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    .line 724
    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getStorage()I

    move-result v8

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoWidth()I

    move-result v9

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoHeight()I

    move-result v10

    move-object v6, v1

    .line 723
    invoke-static/range {v3 .. v10}, Lcom/sec/android/app/camera/util/DatabaseUtil;->insertToDbForVideo(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/util/Pair;

    move-result-object p1
    :try_end_7d
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_64 .. :try_end_7d} :catch_d9

    .line 729
    iget-object v3, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/net/Uri;

    invoke-virtual {p2, v3}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setContentUriForSecMp(Landroid/net/Uri;)V

    .line 730
    iget-object v3, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/net/Uri;

    invoke-virtual {p2, v3}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setContentUriForMp(Landroid/net/Uri;)V

    .line 731
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    iget-object v4, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/net/Uri;

    invoke-direct {p0, v3, v4}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->getFileNameFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setTempFileName(Ljava/lang/String;)V

    .line 732
    invoke-virtual {p2, v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setMimeType(Ljava/lang/String;)V

    .line 733
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/Uri;

    .line 737
    :goto_9f
    :try_start_9f
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "rw"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setFileDescriptor(Landroid/os/ParcelFileDescriptor;)V
    :try_end_ae
    .catch Ljava/io/FileNotFoundException; {:try_start_9f .. :try_end_ae} :catch_b7
    .catch Ljava/lang/NullPointerException; {:try_start_9f .. :try_end_ae} :catch_b7

    .line 742
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    const/4 p1, 0x0

    invoke-static {v2, p0, p1}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;IZ)V

    return-void

    :catch_b7
    move-exception p0

    .line 739
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "file not found:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    new-instance p0, Lcom/sec/android/app/camera/exception/RecordingSessionException;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/exception/RecordingSessionException;-><init>(I)V

    throw p0

    :catch_d9
    const-string p0, "Not enough space in database"

    .line 726
    invoke-static {v11, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    new-instance p0, Lcom/sec/android/app/camera/exception/RecordingSessionException;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lcom/sec/android/app/camera/exception/RecordingSessionException;-><init>(I)V

    throw p0
.end method

.method private updateToDb()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/android/app/camera/exception/RecordingSessionException;
        }
    .end annotation

    .line 749
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 750
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "Capture - UpdateToDbForVideo"

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;IZ)V

    .line 751
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 752
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v4}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForMp()Landroid/net/Uri;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/android/app/camera/util/RecordingUtil;->getFileNameFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v7, v3}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;->onDbUpdatePrepared(Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 754
    :try_start_25
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForMp()Landroid/net/Uri;

    move-result-object v5

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForSecMp()Landroid/net/Uri;

    move-result-object v6

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    .line 755
    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileName()Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getMimeType()Ljava/lang/String;

    move-result-object v9

    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v10

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getCurrentFileDurationInMs()J

    move-result-wide v11

    .line 754
    invoke-static/range {v4 .. v12}, Lcom/sec/android/app/camera/util/DatabaseUtil;->updateToDbForVideo(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;Ljava/io/FileDescriptor;J)V
    :try_end_52
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_25 .. :try_end_52} :catch_5b

    .line 760
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v2, p0, v0}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;IZ)V

    return-void

    :catch_5b
    const-string p0, "RecordingSession"

    const-string v0, "Not enough space in database"

    .line 757
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    new-instance p0, Lcom/sec/android/app/camera/exception/RecordingSessionException;

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/exception/RecordingSessionException;-><init>(I)V

    throw p0
.end method


# virtual methods
.method cancelRecording()V
    .registers 2

    .line 175
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 176
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->stopTimer()V

    .line 177
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->cleanupTempFile()V

    return-void
.end method

.method cleanupTempFile()V
    .registers 3

    const-string v0, "RecordingSession"

    const-string v1, "cleanupTempFile"

    .line 184
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getTempFileName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$f6BoiJdyJ8qugnL2JIUP13dkZsQ;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$f6BoiJdyJ8qugnL2JIUP13dkZsQ;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 186
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getTempFileName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$f6BoiJdyJ8qugnL2JIUP13dkZsQ;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$f6BoiJdyJ8qugnL2JIUP13dkZsQ;

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method getMaxRecordingDurationInMs()I
    .registers 1

    .line 195
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxDurationInMs()I

    move-result p0

    return p0
.end method

.method getMediaRecorderProfile()Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;
    .registers 1

    .line 204
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    return-object p0
.end method

.method getRecordingFacing()I
    .registers 1

    .line 221
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getFacing()I

    move-result p0

    return p0
.end method

.method getSurface()Landroid/view/Surface;
    .registers 1

    .line 240
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSurface:Landroid/view/Surface;

    return-object p0
.end method

.method getTotalRecordingDurationInMs()J
    .registers 3

    .line 249
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getTotalDurationInMs()J

    move-result-wide v0

    return-wide v0
.end method

.method isMainSession()Z
    .registers 1

    .line 258
    iget-boolean p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsMainSession:Z

    return p0
.end method

.method isMaxDurationLimited()Z
    .registers 1

    .line 277
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->isMaxDurationLimited()Z

    move-result p0

    return p0
.end method

.method isPreviewRecording()Z
    .registers 1

    .line 296
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->isPreviewRecording()Z

    move-result p0

    return p0
.end method

.method isStopRecordingAvailable()Z
    .registers 2

    # beyond1q: the AOSP MediaRecorder never reports Samsung's private
    # "video/audio started" info events, so mIsVideoStarted stays false and
    # AbstractRecordingModePresenter.onRecordStopButtonClick() falls through to
    # cancelRecording(), which resets the writer and throws the file away.
    # The stop path itself (MediaRecorder.stop()) does not need those flags.
    const/4 v0, 0x1

    return v0
.end method

.method public synthetic lambda$prepareMediaRecorder$0$RecordingSession(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;)V
    .registers 2

    .line 388
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-interface {p1, p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;->onMediaRecorderPrepared(Landroid/media/MediaRecorder;)V

    return-void
.end method

.method public synthetic lambda$startRecordingTickTimer$1$RecordingSession(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;)V
    .registers 6

    .line 688
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getTotalDurationInMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;->onRecordingTick(JJ)V

    return-void
.end method

.method public onError(Landroid/media/MediaRecorder;II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mr",
            "what",
            "extra"
        }
    .end annotation

    const/4 p1, 0x1

    if-ne p2, p1, :cond_e

    .line 126
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$P2zuA5urmomn-iaIo41kgC0p4x8;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$P2zuA5urmomn-iaIo41kgC0p4x8;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_e
    return-void
.end method

.method public onInfo(Landroid/media/MediaRecorder;II)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mr",
            "what",
            "extra"
        }
    .end annotation

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onInfo("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") - : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RecordingSession"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x385

    if-eq p2, p1, :cond_95

    const/16 p1, 0x386

    if-eq p2, p1, :cond_88

    const/16 p1, 0x389

    if-eq p2, p1, :cond_62

    packed-switch p2, :pswitch_data_a2

    goto :goto_a0

    .line 164
    :pswitch_42
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->onNextOutputFileStarted()V

    goto :goto_a0

    .line 161
    :pswitch_46
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->onMaxFileSizeApproaching()V

    goto :goto_a0

    .line 138
    :pswitch_4a
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$tD3-urBUxOitLe4MrUPTjCtVNNg;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$tD3-urBUxOitLe4MrUPTjCtVNNg;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    goto :goto_a0

    .line 135
    :pswitch_56
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$ZV1nrhfjJHdnxhUdt-CI5dWbQ9Y;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$ZV1nrhfjJHdnxhUdt-CI5dWbQ9Y;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    goto :goto_a0

    :cond_62
    const/4 p1, 0x1

    if-nez p3, :cond_68

    .line 146
    iput-boolean p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsAudioStarted:Z

    goto :goto_6c

    :cond_68
    if-ne p3, p1, :cond_6c

    .line 148
    iput-boolean p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsVideoStarted:Z

    .line 150
    :cond_6c
    :goto_6c
    iget-boolean p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsVideoStarted:Z

    if-eqz p1, :cond_a0

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->isAudioEncodingDisabled()Z

    move-result p1

    if-nez p1, :cond_7c

    iget-boolean p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsAudioStarted:Z

    if-eqz p1, :cond_a0

    .line 151
    :cond_7c
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$vlngw_2ZcReqeh_8aoKKB6zXkQM;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$vlngw_2ZcReqeh_8aoKKB6zXkQM;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    goto :goto_a0

    .line 141
    :cond_88
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    int-to-long p1, p3

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setCurrentFileSizeInKb(J)V

    goto :goto_a0

    :cond_95
    if-nez p3, :cond_9a

    .line 156
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->startRecordingTickTimer()V

    .line 158
    :cond_9a
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    int-to-long p1, p3

    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setCurrentFileDurationInMs(J)V

    :cond_a0
    :goto_a0
    return-void

    nop

    :pswitch_data_a2
    .packed-switch 0x320
        :pswitch_56
        :pswitch_4a
        :pswitch_46
        :pswitch_42
    .end packed-switch
.end method

.method pauseRecording()V
    .registers 1

    .line 313
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p0}, Landroid/media/MediaRecorder;->pause()V

    return-void
.end method

.method prepareMediaRecorder()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/android/app/camera/exception/RecordingSessionException;
        }
    .end annotation

    const-string v0, "RecordingSession"

    const-string v1, "ShootingMode - PrepareMediaRecorder"

    const/4 v2, 0x1

    .line 320
    invoke-static {v1, v2}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    .line 321
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v4}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/io/FileDescriptor;)V

    .line 323
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v3, p0}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    .line 324
    iget-object v3, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v3, p0}, Landroid/media/MediaRecorder;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    const/4 v3, 0x2

    .line 326
    :try_start_22
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v5, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v5}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxFileSize()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Landroid/media/MediaRecorder;->setMaxFileSize(J)V
    :try_end_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22 .. :try_end_2d} :catch_167

    .line 331
    # aosp-port: samsung's MediaRecorder extensions (semSetAuthor /
    # semSetRecordingMode) drive AOSP's state machine into ERROR (state 8),
    # after which setParameters and prepare are rejected.  Skip them.
    const/4 v5, 0x0

    .line 334
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v6, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v6}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoSource()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    .line 335
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v4}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->isAudioEncodingDisabled()Z

    move-result v4

    if-nez v4, :cond_69

    .line 337
    :try_start_51
    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v6, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v6}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getAudioSource()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/media/MediaRecorder;->setAudioSource(I)V
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_51 .. :try_end_5c} :catch_5d

    goto :goto_69

    :catch_5d
    const-string/jumbo p0, "setAudioSource failed."

    .line 339
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    new-instance p0, Lcom/sec/android/app/camera/exception/RecordingSessionException;

    invoke-direct {p0, v3}, Lcom/sec/android/app/camera/exception/RecordingSessionException;-><init>(I)V

    throw p0

    .line 344
    :cond_69
    :goto_69
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/16 v4, 0x1f4

    nop  # aosp-port: Samsung-only MediaRecorder extension skipped

    .line 346
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoFrameRate()I

    move-result v0

    const/16 v4, 0x3c

    if-ne v0, v4, :cond_7f

    .line 347
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    nop  # aosp-port: Samsung-only MediaRecorder extension skipped

    .line 350
    :cond_7f
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getFileSizeInterval()I

    move-result v2

    int-to-long v6, v2

    const/16 v2, 0x388

    nop  # aosp-port: Samsung-only MediaRecorder extension skipped

    .line 351
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getOutputFormat()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 353
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxDurationInMs()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setMaxDuration(I)V

    .line 355
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getFacing()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->isSetFlipModeRequired(I)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 356
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    nop  # aosp-port: Samsung-only MediaRecorder extension skipped

    .line 359
    :cond_b4
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoFrameRate()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    .line 361
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getRecordingMode()I

    move-result v0

    const/4 v2, 0x7

    if-eq v0, v2, :cond_dc

    const/16 v2, 0x9

    if-eq v0, v2, :cond_dc

    const/16 v2, 0x8

    if-eq v0, v2, :cond_dc

    .line 365
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getCaptureRate()I

    move-result v2

    int-to-double v6, v2

    invoke-virtual {v0, v6, v7}, Landroid/media/MediaRecorder;->setCaptureRate(D)V

    .line 368
    :cond_dc
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoWidth()I

    move-result v2

    iget-object v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v4}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoHeight()I

    move-result v4

    invoke-virtual {v0, v2, v4}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    .line 369
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoEncodingBitrate()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 370
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getVideoEncoder()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    .line 371
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getAudioEncodingBitrate()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 372
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getAudioChannels()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 373
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getAudioSamplingRate()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 374
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->isAudioEncodingDisabled()Z

    move-result v0

    if-nez v0, :cond_137

    .line 375
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;->getAudioEncoder()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 378
    :cond_137
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setInputSurface(Landroid/view/Surface;)V

    .line 381
    :try_start_13e
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_143
    .catch Ljava/lang/IllegalStateException; {:try_start_13e .. :try_end_143} :catch_15d
    .catch Ljava/io/IOException; {:try_start_13e .. :try_end_143} :catch_15d
    .catchall {:try_start_13e .. :try_end_143} :catchall_15b

    .line 385
    invoke-static {v1, v5}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    .line 387
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->isMainSession()Z

    move-result v0

    if-eqz v0, :cond_15a

    .line 388
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$RecordingSession$8cDlF916T17yOm-4fzKZID_C7sI;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$RecordingSession$8cDlF916T17yOm-4fzKZID_C7sI;-><init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_15a
    return-void

    :catchall_15b
    move-exception p0

    goto :goto_163

    .line 383
    :catch_15d
    :try_start_15d
    new-instance p0, Lcom/sec/android/app/camera/exception/RecordingSessionException;

    invoke-direct {p0, v3}, Lcom/sec/android/app/camera/exception/RecordingSessionException;-><init>(I)V

    throw p0
    :try_end_163
    .catchall {:try_start_15d .. :try_end_163} :catchall_15b

    .line 385
    :goto_163
    invoke-static {v1, v5}, Lcom/sec/android/app/camera/util/PerformanceLog;->log(Ljava/lang/String;Z)V

    .line 386
    throw p0

    .line 328
    :catch_167
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setMaxFileSize failed (maxFileSize: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getMaxFileSize()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    new-instance p0, Lcom/sec/android/app/camera/exception/RecordingSessionException;

    invoke-direct {p0, v3}, Lcom/sec/android/app/camera/exception/RecordingSessionException;-><init>(I)V

    throw p0
.end method

.method registerTempVideo(Landroid/net/Uri;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestedAttachUri"
        }
    .end annotation

    .line 398
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->cleanupTempFile()V

    .line 399
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-direct {p0, p1, v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->tempInsertToDb(Landroid/net/Uri;Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;)V

    return-void
.end method

.method registerVideo(Z)Landroid/util/Pair;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "setDataTakenRequired"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Landroid/util/Pair<",
            "Landroid/net/Uri;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_11

    .line 411
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForMp()Landroid/net/Uri;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sec/android/app/camera/util/RecordingUtil;->getFileNameFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sec/android/app/camera/util/RecordingUtil;->setDateTaken(Ljava/lang/String;)V

    .line 413
    :cond_11
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->updateToDb()V

    .line 414
    new-instance p1, Landroid/util/Pair;

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForSecMp()Landroid/net/Uri;

    move-result-object v0

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->getContentUriForMp()Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method releaseMediaRecorder()V
    .registers 2

    .line 421
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    .line 422
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->cleanupTempFile()V

    return-void
.end method

.method reset()V
    .registers 2

    .line 429
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 430
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->cleanupTempFile()V

    .line 431
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->reset()V

    .line 432
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->reset()V

    .line 433
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->reset()V

    const/4 v0, 0x0

    .line 434
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsVideoStarted:Z

    .line 435
    iput-boolean v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsAudioStarted:Z

    return-void
.end method

.method resumeRecording()V
    .registers 1

    .line 442
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p0}, Landroid/media/MediaRecorder;->resume()V

    return-void
.end method

.method setFileName(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "postfix"
        }
    .end annotation

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/android/app/camera/util/RecordingUtil;->getNewVideoTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".mp4"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 452
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getStorage()I

    move-result p0

    invoke-static {p0, p1}, Lcom/sec/android/app/camera/util/RecordingUtil;->createNewVideoPath(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setFileName(Ljava/lang/String;)V

    return-void
.end method

.method setMainSession(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isMain"
        }
    .end annotation

    .line 267
    iput-boolean p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mIsMainSession:Z

    return-void
.end method

.method setMaxDurationLimited(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isLimited"
        }
    .end annotation

    .line 287
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setMaxDurationLimited(Z)V

    return-void
.end method

.method setMaxRecordingDuration(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxRecordingDuration"
        }
    .end annotation

    .line 462
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setMaxDurationInMs(I)V

    return-void
.end method

.method setMaxVideoFileSize(J)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 471
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setMaxFileSize(J)V

    return-void
.end method

.method setMediaRecorderProfile(Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "profile"
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderProfile:Lcom/sec/android/app/camera/engine/recordingsession/MediaRecorderProfile;

    return-void
.end method

.method setNextFileName(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "postfix"
        }
    .end annotation

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/android/app/camera/util/RecordingUtil;->getNewVideoTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".mp4"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 481
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mNextDbInfo:Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getStorage()I

    move-result p0

    invoke-static {p0, p1}, Lcom/sec/android/app/camera/util/RecordingUtil;->createNewVideoPath(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sec/android/app/camera/engine/recordingsession/DbInfo;->setFileName(Ljava/lang/String;)V

    return-void
.end method

.method setRecordingFacing(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "facing"
        }
    .end annotation

    .line 230
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->setFacing(I)V

    return-void
.end method

.method startRecording()V
    .registers 2

    .line 488
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    # aosp-port: the tick runnable is only armed from MediaRecorder.onInfo
    # (what 0x322, extra 0) - a Samsung framework extension that AOSP's
    # MediaRecorder never posts - and from onNextOutputFileStarted.  Without
    # it the recording timer never leaves 00:00:00, so arm it here as well.
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->startRecordingTickTimer()V

    return-void
.end method

.method stopRecording()V
    .registers 2

    .line 495
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 496
    invoke-direct {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->stopTimer()V

    return-void
.end method

.method switchFacing(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "initialFacing"
        }
    .end annotation

    .line 505
    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->getRecordingFacing()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0, v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->setRecordingFacing(I)V

    .line 506
    invoke-virtual {p0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->updatesVideoFlipMode(I)V

    return-void
.end method

.method updateLocationInfo(Landroid/location/Location;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "location"
        }
    .end annotation

    if-eqz p1, :cond_11

    .line 516
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    double-to-float p1, v1

    invoke-virtual {p0, v0, p1}, Landroid/media/MediaRecorder;->setLocation(FF)V

    :cond_11
    return-void
.end method

.method updateOrientationHint(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "orientation"
        }
    .end annotation

    .line 527
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setOrientation(I)V

    .line 528
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    # aosp-port: Super Slow Motion calls updateOrientationHint() while the
    # MediaRecorder is already in the STARTED state; setOrientationHint() is
    # only legal before start() and throws IllegalStateException, which killed
    # the camera process on the record tap. The orientation is still stored in
    # mFileInfo above, so a rejected hint is harmless.
    :try_start_cam_hint
    invoke-virtual {p0, p1}, Landroid/media/MediaRecorder;->setOrientationHint(I)V
    :try_end_cam_hint
    .catch Ljava/lang/IllegalStateException; {:try_start_cam_hint .. :try_end_cam_hint} :catch_cam_hint

    return-void

    :catch_cam_hint
    return-void
.end method

.method updatesVideoFlipMode(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "initialFacing"
        }
    .end annotation

    .line 539
    sget-object v0, Lcom/samsung/android/camera/feature/BooleanTag;->SUPPORT_SAVE_AS_FLIPPED_IN_MEDIA_RECORDER:Lcom/samsung/android/camera/feature/BooleanTag;

    invoke-static {v0}, Lcom/samsung/android/camera/feature/Feature;->get(Lcom/samsung/android/camera/feature/BooleanTag;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const/4 v0, 0x0

    .line 541
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getSavedAsPreviewed()I

    move-result v1

    if-nez v1, :cond_2f

    .line 542
    iget-object v1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {v1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getFacing()I

    move-result v1

    if-eq p1, v1, :cond_39

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getOrientation()I

    move-result p1

    const/16 v1, 0x5a

    if-eq p1, v1, :cond_2d

    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getOrientation()I

    move-result p1

    const/16 v1, 0x10e

    if-ne p1, v1, :cond_39

    :cond_2d
    const/4 v0, 0x3

    goto :goto_39

    .line 546
    :cond_2f
    iget-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mSettingInfo:Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;

    invoke-virtual {p1}, Lcom/sec/android/app/camera/engine/recordingsession/SettingInfo;->getFacing()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_39

    const/4 v0, 0x2

    .line 550
    :cond_39
    :goto_39
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorder:Landroid/media/MediaRecorder;

    nop  # aosp-port: Samsung-only MediaRecorder extension skipped

    :cond_3e
    return-void
.end method
