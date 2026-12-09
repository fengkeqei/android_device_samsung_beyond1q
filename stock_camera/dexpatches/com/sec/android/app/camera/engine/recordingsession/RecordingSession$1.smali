.class Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;
.super Ljava/lang/Object;
.source "RecordingSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mStartElapsed:J

.field final synthetic this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;


# direct methods
.method constructor <init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$RecordingSession$1(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;)V
    .registers 6

    .line 85
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    invoke-static {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getTotalDurationInMs()J

    move-result-wide v0

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    invoke-static {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getCurrentFileSizeInKb()J

    move-result-wide v2

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;->onRecordingTick(JJ)V

    return-void
.end method

.method public run()V
    .registers 9

    .line 80
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    invoke-static {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getPreviousDurationInMs()J

    move-result-wide v0

    # aosp-port: AOSP's MediaRecorder never emits Samsung's per-second
    # progress info (the onInfo codes around 0x322 that write
    # FileInfo.currentFileDuration), so the recording timer stays frozen at
    # 00:00:00 while the tick runnable keeps firing.  Derive the elapsed time
    # of this recording segment from SystemClock instead.  mStartElapsed is an
    # instance field, so every new RecordingSession$1 (new recording) starts
    # from zero again.
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->mStartElapsed:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-nez v6, :aosp_tick_started

    iput-wide v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->mStartElapsed:J

    move-wide v4, v2

    :aosp_tick_started
    sub-long v2, v2, v4

    add-long/2addr v0, v2

    .line 81
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    invoke-static {v2}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getTotalDurationInMs()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_38

    div-long v2, v0, v4

    iget-object v6, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    .line 82
    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    invoke-static {v6}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->getTotalDurationInMs()J

    move-result-wide v6

    div-long/2addr v6, v4

    cmp-long v2, v2, v6

    if-eqz v2, :cond_79

    .line 83
    :cond_38
    iget-object v2, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mFileInfo:Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;
    invoke-static {v2}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$000(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/sec/android/app/camera/engine/recordingsession/FileInfo;->setTotalDurationInMs(J)V

    .line 84
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    invoke-virtual {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->isMainSession()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 85
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;
    invoke-static {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$100(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$RecordingSession$1$3ARmSP9LKq6JQ9cjDb_MCKs-qNc;

    invoke-direct {v1, p0}, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$RecordingSession$1$3ARmSP9LKq6JQ9cjDb_MCKs-qNc;-><init>(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 87
    :cond_5b
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # invokes: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->checkRemainingStorageWhileRecording()Z
    invoke-static {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$200(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Z

    move-result v0

    if-eqz v0, :cond_79

    const-string v0, "RecordingSession"

    const-string v1, "No more space : stop recording"

    .line 88
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mMediaRecorderEventListener:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;
    invoke-static {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$100(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$MediaRecorderEventListener;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$tD3-urBUxOitLe4MrUPTjCtVNNg;->INSTANCE:Lcom/sec/android/app/camera/engine/recordingsession/-$$Lambda$tD3-urBUxOitLe4MrUPTjCtVNNg;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 92
    :cond_79
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$400(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession$1;->this$0:Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;

    # getter for: Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->mRecordingTickRunnable:Ljava/lang/Runnable;
    invoke-static {p0}, Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;->access$300(Lcom/sec/android/app/camera/engine/recordingsession/RecordingSession;)Ljava/lang/Runnable;

    move-result-object p0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
