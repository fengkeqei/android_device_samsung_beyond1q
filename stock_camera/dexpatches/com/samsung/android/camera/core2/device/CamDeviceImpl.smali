.class Lcom/samsung/android/camera/core2/device/CamDeviceImpl;
.super Lcom/samsung/android/camera/core2/CamDevice;
.source "CamDeviceImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/camera/core2/device/CamDeviceImpl$CaptureSessionStateCallback;,
        Lcom/samsung/android/camera/core2/device/CamDeviceImpl$CameraDeviceStateCallbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z


# instance fields
.field private final TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

.field private mArCoreRequestCnt:I

.field private final mBurstPictureCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mCHSPreviewExtraRequestCnt:I

.field private mCHSRecordRequestCnt:I

.field private final mCamCapability:Lcom/samsung/android/camera/core2/CamCapability;

.field private final mCamDeviceCaptureCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

.field private mCamDeviceReadyLatch:Ljava/util/concurrent/CountDownLatch;

.field private mCameraDevice:Landroid/hardware/camera2/CameraDevice;

.field private final mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field private mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field private volatile mCaptureState:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

.field private final mContext:Landroid/content/Context;

.field private mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            ">;"
        }
    .end annotation
.end field

.field private mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

.field private mFirstRecordRequestCnt:I

.field private mFirstRecordSurface:Landroid/view/Surface;

.field private final mId:Ljava/lang/String;

.field private final mInterfaceLock:Ljava/lang/Object;

.field private mIsClosed:Z

.field private final mIsSupportArCore:Z

.field private final mLastId:Ljava/lang/String;

.field private mLatestBurstRequestOptions:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

.field private mLatestPreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

.field private mLatestPreviewTimestamp:J

.field private mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

.field private mLatestSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

.field private mMainCHSPreviewCbRequestCnt:I

.field private mMainCHSPreviewRequestCnt:I

.field private mMainPreviewCbRequestCnt:I

.field private mMainPreviewImageReader:Landroid/media/ImageReader;

.field private mMainPreviewRequestCnt:I

.field private mMainPreviewSurface:Landroid/view/Surface;

.field private final mMultiPictureCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mPicImageReaderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            ">;"
        }
    .end annotation
.end field

.field private final mPictureCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mPictureDepthCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

.field private mPictureRequestBuilderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ">;"
        }
    .end annotation
.end field

.field private final mPictureRequestInfoMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest;",
            "Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mPreviewCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/media/ImageReader;",
            "Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mPreviewDepthCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/media/ImageReader;",
            "Lcom/samsung/android/camera/core2/CamDevice$PreviewDepthCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviewDepthImageReader:Landroid/media/ImageReader;

.field private mPreviewDepthRequestCnt:I

.field private mPreviewExtraRequestCnt:I

.field private mPreviewExtraSurface:Landroid/view/Surface;

.field private mPreviewRequestBuilderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ">;"
        }
    .end annotation
.end field

.field private mRecordRequestBuilderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ">;"
        }
    .end annotation
.end field

.field private final mRepeatingBurstPicRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

.field private final mRepeatingPicture:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

.field private final mRepeatingPreview:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

.field private final mRepeatingRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

.field private mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

.field private final mRepeatingStopped:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

.field private mRequestBuildNumber:J

.field private mSecondRecordRequestCnt:I

.field private mSecondRecordSurface:Landroid/view/Surface;

.field private mSessionMode:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

.field private final mSessionStateCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mSharedCamera:Lcom/google/ar/core/SharedCamera;

.field private final mSharedSession:Lcom/google/ar/core/Session;

.field private final mStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

.field private mSubCHSPreviewCbRequestCnt:I

.field private mSubPreviewCbRequestCnt:I

.field private mSubPreviewImageReader:Landroid/media/ImageReader;

.field private final mThumbnailCbMappingTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

.field private final mTimestampToPictureDataMappingTable:Ljava/util/concurrent/ConcurrentNavigableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentNavigableMap<",
            "Ljava/lang/Long;",
            "Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/google/ar/core/Session;Lcom/google/ar/core/SharedCamera;Lcom/samsung/android/camera/core2/CamDevice$StateCallback;Lcom/samsung/android/camera/core2/CamCapability;Landroid/os/Handler;)V
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "sharedSession",
            "sharedCamera",
            "callback",
            "camCapability",
            "handler"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 286
    invoke-direct/range {v0 .. v7}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;-><init>(Landroid/content/Context;Lcom/google/ar/core/Session;Lcom/google/ar/core/SharedCamera;Lcom/samsung/android/camera/core2/CamDevice$StateCallback;Lcom/samsung/android/camera/core2/CamCapability;Landroid/os/Handler;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/google/ar/core/Session;Lcom/google/ar/core/SharedCamera;Lcom/samsung/android/camera/core2/CamDevice$StateCallback;Lcom/samsung/android/camera/core2/CamCapability;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 12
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
            "context",
            "sharedSession",
            "sharedCamera",
            "callback",
            "camCapability",
            "handler",
            "lastId"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 321
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/CamDevice;-><init>()V

    .line 133
    new-instance v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl$CameraDeviceStateCallbacks;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl$CameraDeviceStateCallbacks;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/device/CamDeviceImpl$1;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 146
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionStateCbMappingTable:Ljava/util/Map;

    .line 149
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    .line 150
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthCbMappingTable:Ljava/util/Map;

    .line 153
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureCbMappingTable:Ljava/util/Map;

    .line 154
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMultiPictureCbMappingTable:Ljava/util/Map;

    .line 155
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailCbMappingTable:Ljava/util/Map;

    .line 156
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mBurstPictureCbMappingTable:Ljava/util/Map;

    .line 157
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthCbMappingTable:Ljava/util/Map;

    .line 159
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureRequestInfoMappingTable:Ljava/util/Map;

    .line 160
    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mTimestampToPictureDataMappingTable:Ljava/util/concurrent/ConcurrentNavigableMap;

    .line 162
    new-instance v0, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStateStopped;

    invoke-direct {v0, p0}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStateStopped;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingStopped:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 163
    new-instance v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;

    invoke-direct {v1, p0}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePreview;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingPreview:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 164
    new-instance v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePicture;

    invoke-direct {v1, p0}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStatePicture;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingPicture:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 165
    new-instance v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStateRecord;

    invoke-direct {v1, p0}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStateRecord;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 166
    new-instance v1, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStateBurstPicRecord;

    invoke-direct {v1, p0}, Lcom/samsung/android/camera/core2/device/CamDeviceRepeatingStateBurstPicRecord;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingBurstPicRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 168
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    .line 171
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceCaptureCallbackMap:Ljava/util/Map;

    .line 172
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    .line 178
    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionMode:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    .line 192
    const-class v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;

    .line 202
    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 204
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceReadyLatch:Ljava/util/concurrent/CountDownLatch;

    .line 206
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$CaptureState;->IDLE:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureState:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    .line 322
    new-instance v0, Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v3, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p5}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/samsung/android/camera/core2/util/CLog$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    :try_start_cb
    const-string v2, "context"

    .line 325
    invoke-static {p1, v2}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v2, "callback"

    .line 326
    invoke-static {p4, v2}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v2, "camCapability"

    .line 327
    invoke-static {p5, v2}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_da
    .catch Ljava/lang/IllegalArgumentException; {:try_start_cb .. :try_end_da} :catch_13a

    .line 332
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mContext:Landroid/content/Context;

    .line 333
    iput-object p5, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamCapability:Lcom/samsung/android/camera/core2/CamCapability;

    .line 334
    invoke-virtual {p5}, Lcom/samsung/android/camera/core2/CamCapability;->getCameraId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    .line 335
    iput-object p7, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLastId:Ljava/lang/String;

    if-nez p6, :cond_104

    .line 338
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p5

    if-nez p5, :cond_ff

    .line 340
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p5

    if-eqz p5, :cond_f5

    goto :goto_ff

    .line 342
    :cond_f5
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string p2, "No handler given, and current thread has no looper!"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0

    .line 345
    :cond_ff
    :goto_ff
    new-instance p6, Landroid/os/Handler;

    invoke-direct {p6, p5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 348
    :cond_104
    const-class p5, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarder$CamDeviceStateCallbackForwarder;

    invoke-static {p5, p4, p6}, Lcom/samsung/android/camera/core2/callbackutil/CallbackForwarderFactory;->createCallbackWithForwarder(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Handler;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    iput-object p4, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    .line 350
    iput-object p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedSession:Lcom/google/ar/core/Session;

    .line 351
    iput-object p3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    const/4 p4, 0x1

    if-eqz p2, :cond_119

    if-eqz p3, :cond_119

    move p2, p4

    goto :goto_11a

    :cond_119
    move p2, v1

    .line 352
    :goto_11a
    iput-boolean p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    .line 354
    new-instance p3, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-direct {p3, p0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    iput-object p3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    .line 355
    invoke-virtual {p3}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->startBackgroundHandlerThread()V

    const/4 p0, 0x3

    new-array p0, p0, [Ljava/lang/Object;

    aput-object p1, p0, v1

    aput-object p7, p0, p4

    const/4 p1, 0x2

    .line 357
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, p0, p1

    const-string p1, "CamDeviceImpl is created : Id %s, LastId %s, IsSupportArCore %b"

    .line 356
    invoke-static {v0, p1, p0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catch_13a
    move-exception p0

    .line 329
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, p2, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1
.end method

.method constructor <init>(Lcom/samsung/android/camera/core2/device/CamDeviceConfig;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camDeviceConfig"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 246
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/device/CamDeviceConfig;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 249
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/device/CamDeviceConfig;->getStateCallback()Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    move-result-object v4

    .line 250
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/device/CamDeviceConfig;->getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;

    move-result-object v5

    .line 251
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/device/CamDeviceConfig;->getHandler()Landroid/os/Handler;

    move-result-object v6

    .line 252
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/device/CamDeviceConfig;->getLastCameraId()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    .line 246
    invoke-direct/range {v0 .. v7}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;-><init>(Landroid/content/Context;Lcom/google/ar/core/Session;Lcom/google/ar/core/SharedCamera;Lcom/samsung/android/camera/core2/CamDevice$StateCallback;Lcom/samsung/android/camera/core2/CamCapability;Landroid/os/Handler;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/lang/String;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLastId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;)Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentDeviceStatus:Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Lcom/samsung/android/camera/core2/CamCapability;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamCapability:Lcom/samsung/android/camera/core2/CamCapability;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/lang/String;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/util/Map;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionStateCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/util/Map;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/util/Map;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/util/Map;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mBurstPictureCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/util/Map;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/lang/Object;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    return-object p0
.end method

.method static synthetic access$2102(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Z
    .registers 1

    .line 127
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsClosed:Z

    return p0
.end method

.method static synthetic access$2300(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceReadyLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$300(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method static synthetic access$400(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Lcom/samsung/android/camera/core2/CamDevice$StateCallback;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    return-object p0
.end method

.method static synthetic access$502(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;)Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentDeviceStatus:Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    return-object p1
.end method

.method static synthetic access$602(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;)Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentDeviceStatus:Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    return-object p1
.end method

.method static synthetic access$702(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;)Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentDeviceStatus:Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    return-object p1
.end method

.method static synthetic access$800(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Z
    .registers 1

    .line 127
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    return p0
.end method

.method static synthetic access$900(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)Landroid/content/Context;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private clearCamDeviceCaptureCallbacks()V
    .registers 4

    .line 2575
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceCaptureCallbackMap:Ljava/util/Map;

    monitor-enter v0

    .line 2576
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceCaptureCallbackMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2577
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback;->disableForwardCallback()V

    goto :goto_d

    .line 2579
    :cond_23
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceCaptureCallbackMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 2580
    monitor-exit v0

    return-void

    :catchall_2a
    move-exception p0

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method private clearDepthImageReaders()V
    .registers 1

    .line 924
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPreviewDepthImageReader()V

    .line 925
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPictureDepthImageReader()V

    return-void
.end method

.method private clearMainPreviewImageReader()V
    .registers 4

    .line 785
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_20

    .line 786
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    monitor-enter v0

    .line 788
    :try_start_c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "clearMainPreviewImageReader"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 789
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    const/4 v1, 0x0

    .line 790
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 791
    monitor-exit v0

    goto :goto_20

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_1d

    throw p0

    :cond_20
    :goto_20
    return-void
.end method

.method private clearPicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    .line 810
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$aoMXgSNVQd4OrfL17d4vkgcmdQA;

    invoke-direct {v1, p0, p1}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$aoMXgSNVQd4OrfL17d4vkgcmdQA;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private clearPicImageReaders()V
    .registers 3

    .line 919
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$T4Bs_u7Xhnrs080ltqyb5YcDrcU;

    invoke-direct {v1, p0}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$T4Bs_u7Xhnrs080ltqyb5YcDrcU;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private clearPictureDepthImageReader()V
    .registers 4

    .line 832
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz v0, :cond_19

    .line 833
    monitor-enter v0

    .line 834
    :try_start_5
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "clearPictureDepthImageReader"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 835
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->close()V

    const/4 v1, 0x0

    .line 836
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    .line 837
    monitor-exit v0

    goto :goto_19

    :catchall_16
    move-exception p0

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_16

    throw p0

    :cond_19
    :goto_19
    return-void
.end method

.method private clearPreviewDepthImageReader()V
    .registers 4

    .line 820
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_20

    .line 821
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthCbMappingTable:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 822
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    monitor-enter v0

    .line 823
    :try_start_c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "clearPreviewDepthImageReader"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 824
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    const/4 v1, 0x0

    .line 825
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    .line 826
    monitor-exit v0

    goto :goto_20

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_1d

    throw p0

    :cond_20
    :goto_20
    return-void
.end method

.method private clearPreviewImageReaders()V
    .registers 1

    .line 913
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearMainPreviewImageReader()V

    .line 914
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearSubPreviewImageReader()V

    return-void
.end method

.method private clearSubPreviewImageReader()V
    .registers 4

    .line 798
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_20

    .line 799
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    monitor-enter v0

    .line 801
    :try_start_c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "clearSubPreviewImageReader"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 802
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    const/4 v1, 0x0

    .line 803
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 804
    monitor-exit v0

    goto :goto_20

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_1d

    throw p0

    :cond_20
    :goto_20
    return-void
.end method

.method private clearThumbnailImageReader()V
    .registers 4

    .line 843
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz v0, :cond_19

    .line 844
    monitor-enter v0

    .line 845
    :try_start_5
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "clearThumbnailImageReader"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 846
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->close()V

    const/4 v1, 0x0

    .line 847
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    .line 848
    monitor-exit v0

    goto :goto_19

    :catchall_16
    move-exception p0

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_16

    throw p0

    :cond_19
    :goto_19
    return-void
.end method

.method private createCaptureSessionInternal(Lcom/samsung/android/camera/core2/container/SessionConfig;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sessionConfig",
            "sessionMode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    const-string v0, "Prepare-CreateCaptureSession"

    .line 598
    invoke-static {v0}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V

    .line 599
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig;->dump()V

    .line 601
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 602
    :try_start_b
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "createCaptureSessionInternal E"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 603
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setPriority(I)V

    .line 604
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->prepareCreateCaptureSession()V

    .line 606
    iget-object v1, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->surfaceConfigCollector:Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;

    invoke-direct {p0, v1, p2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->prepareSurfaceConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V

    .line 607
    iget-object v1, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->previewCbConfigCollector:Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;

    invoke-direct {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePreviewImageReaders(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;)V

    .line 610
    sget-object v1, Lcom/samsung/android/camera/core2/device/CamDeviceImpl$1;->$SwitchMap$com$samsung$android$camera$core2$CamDevice$SessionMode:[I

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_5b

    const/4 v4, 0x2

    if-ne v1, v4, :cond_42

    .line 619
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPicImageReaders()V

    .line 620
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearDepthImageReaders()V

    .line 621
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearThumbnailImageReader()V

    move v1, v3

    goto :goto_67

    .line 624
    :cond_42
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected value: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 613
    :cond_5b
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReaders(Lcom/samsung/android/camera/core2/container/SessionConfig;)V

    .line 614
    iget-object v1, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->depthCbConfigCollector:Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;

    invoke-direct {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->prepareDepthImageReaders(Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;)V

    .line 615
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->prepareThumbnailImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig;)V

    move v1, v2

    .line 627
    :goto_67
    iget-object v4, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->builderConfig:Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;->getPreviewRequestBuilderMap()Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    .line 628
    iget-object v4, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->builderConfig:Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;->getPictureRequestBuilderMap()Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureRequestBuilderMap:Ljava/util/Map;

    .line 629
    iget-object v4, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->builderConfig:Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/container/SessionConfig$BuilderConfig;->getRecordRequestBuilderMap()Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    .line 631
    new-instance v4, Lcom/samsung/android/camera/core2/device/CamDeviceImpl$CaptureSessionStateCallback;

    iget-object v5, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->callback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    invoke-direct {v4, p0, v5}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl$CaptureSessionStateCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V

    .line 632
    iget-boolean v5, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_bc

    .line 634
    iget-object v5, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    invoke-virtual {v5}, Lcom/google/ar/core/SharedCamera;->getArCoreSurfaces()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_95
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/Surface;

    .line 635
    iget-object v8, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v9, Landroid/util/Pair;

    invoke-direct {p0, v7, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v7

    invoke-direct {v9, v7, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_95

    .line 637
    :cond_b0
    iget-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    iget-object v5, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/google/ar/core/SharedCamera;->createARSessionStateCallback(Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    move-result-object v4

    .line 640
    :cond_bc
    iget-object v3, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->cameraParameter:Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;

    invoke-direct {p0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setCameraParameter(Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;)V

    .line 641
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V
    :try_end_c4
    .catchall {:try_start_b .. :try_end_c4} :catchall_136

    :try_start_c4
    const-string v3, "CreateCaptureSession"

    .line 644
    invoke-static {v3, v2}, Lcom/sec/android/app/TraceWrapper;->asyncTraceBegin(Ljava/lang/String;I)V

    .line 645
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    sget-object v3, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$RjrBjNcx8S5sR72icWEDDBSc880;->INSTANCE:Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$RjrBjNcx8S5sR72icWEDDBSc880;

    .line 646
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 647
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 649
    new-instance v3, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$ckQoqhLVTrOTDJwKo66Y0V6AUsk;

    invoke-direct {v3, p0}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$ckQoqhLVTrOTDJwKo66Y0V6AUsk;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    .line 652
    new-instance v5, Landroid/hardware/camera2/params/SessionConfiguration;

    invoke-direct {v5, v1, v2, v3, v4}, Landroid/hardware/camera2/params/SessionConfiguration;-><init>(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V

    .line 653
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    new-instance v2, Landroid/util/Pair;

    iget-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-direct {v2, v3, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->findBuilder(Ljava/util/Map;Landroid/util/Pair;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$Sr4IbNOsr_v6gBhMAol9lvrvRBs;

    invoke-direct {v2, v5}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$Sr4IbNOsr_v6gBhMAol9lvrvRBs;-><init>(Landroid/hardware/camera2/params/SessionConfiguration;)V

    .line 654
    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 656
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V

    .line 657
    invoke-direct {p0, p2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setSessionMode(Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V
    :try_end_10a
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_c4 .. :try_end_10a} :catch_12f
    .catch Ljava/lang/SecurityException; {:try_start_c4 .. :try_end_10a} :catch_128
    .catch Ljava/lang/Exception; {:try_start_c4 .. :try_end_10a} :catch_11f
    .catchall {:try_start_c4 .. :try_end_10a} :catchall_136

    .line 665
    :try_start_10a
    iget-object p1, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->callback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    .line 666
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setPriority(I)V

    .line 667
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p1, "createCaptureSessionInternal X"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 668
    monitor-exit v0

    return-void

    :catch_11f
    move-exception p0

    .line 663
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, p2, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catch_128
    move-exception p0

    .line 661
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw p1

    :catch_12f
    move-exception p0

    .line 659
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1

    :catchall_136
    move-exception p0

    .line 668
    monitor-exit v0
    :try_end_138
    .catchall {:try_start_10a .. :try_end_138} :catchall_136

    throw p0
.end method

.method private createMainPreviewImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "config"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 697
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createMainPreviewImageReader"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 698
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 699
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v2

    const/4 v3, 0x3

    .line 698
    invoke-static {v0, v1, v2, v3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 700
    new-instance v1, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback;

    sget-object v2, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;->MAIN_PREVIEW:Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;

    invoke-direct {v1, p0, v2}, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;)V

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    sget-object v3, Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;->MAIN_PREVIEW:Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;

    .line 702
    invoke-virtual {v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getImageReaderHandler(Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;)Landroid/os/Handler;

    move-result-object v2

    .line 700
    invoke-virtual {v0, v1, v2}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 703
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-eqz v0, :cond_57

    .line 705
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    invoke-virtual {p0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/google/ar/core/SharedCamera;->setAppSurfaces(Ljava/lang/String;Ljava/util/List;)V

    :cond_57
    return-void
.end method

.method private createOutputConfiguration(Landroid/util/Size;Ljava/lang/Class;I)Landroid/hardware/camera2/params/OutputConfiguration;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "size",
            "klass",
            "option"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/util/Size;",
            "Ljava/lang/Class<",
            "TT;>;I)",
            "Landroid/hardware/camera2/params/OutputConfiguration;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 2543
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt p0, v0, :cond_b

    .line 2544
    invoke-static {p1, p2, p3}, Landroid/hardware/camera2/params/OutputConfiguration;->semCreateOutputConfiguration(Landroid/util/Size;Ljava/lang/Class;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    return-object p0

    .line 2546
    :cond_b
    invoke-static {p1, p2, p3}, Lcom/samsung/android/camera/core2/local/internal/PdkUtil;->createOutputConfigurationForDeferred(Landroid/util/Size;Ljava/lang/Class;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$_O6dkJqkuJoVEN0c1ATtHvexe5Q;->INSTANCE:Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$_O6dkJqkuJoVEN0c1ATtHvexe5Q;

    .line 2547
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/OutputConfiguration;

    return-object p0
.end method

.method private createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "option"
        }
    .end annotation

    const/4 p0, -0x1

    const/4 v0, 0x0

    .line 2522
    invoke-static {p0, p1, v0, p2}, Landroid/hardware/camera2/params/OutputConfiguration;->semCreateOutputConfiguration(ILandroid/view/Surface;II)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private createPicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;I)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pictureRequestType",
            "config",
            "imgCnt"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 723
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    .line 724
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils;->checkBlockingImageReader(Lcom/samsung/android/camera/core2/util/BlockingImageReader;Landroid/util/Size;Ljava/lang/Integer;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2f

    .line 725
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p1, p3, v3

    const-string p1, "createPicImageReader - reuse(%s)"

    invoke-static {p0, p1, p3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 726
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->setPhysicalId(Ljava/lang/String;)V

    goto :goto_6e

    .line 728
    :cond_2f
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V

    .line 729
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "createPicImageReader - create(%s, cnt:%d)"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 730
    new-instance v0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    .line 731
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v3

    .line 730
    invoke-static {v1, v2, v3, p3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p3

    .line 731
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->getPicType()Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    move-result-object v1

    invoke-direct {v0, p3, p2, v1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;-><init>(Landroid/media/ImageReader;Ljava/lang/String;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;)V

    .line 732
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    # debug: dump the reader map keys after registration
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PICMAP"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6e
    return-void
.end method

.method private createPictureDepthImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "config"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 750
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils;->checkBlockingImageReader(Lcom/samsung/android/camera/core2/util/BlockingImageReader;Landroid/util/Size;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 751
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createPictureDepthImageReader - reuse"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 752
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->setPhysicalId(Ljava/lang/String;)V

    goto :goto_69

    .line 754
    :cond_25
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPictureDepthImageReader()V

    .line 755
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createPictureDepthImageReader - create"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 756
    new-instance v0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    .line 757
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v3

    const/4 v4, 0x5

    .line 756
    invoke-static {v1, v2, v3, v4}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    .line 758
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;->UNDEFINED:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    invoke-direct {v0, v1, p1, v2}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;-><init>(Landroid/media/ImageReader;Ljava/lang/String;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    .line 759
    new-instance p1, Lcom/samsung/android/camera/core2/device/CamDevicePicTypeImgAvailableCallback;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    sget-object v2, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;->DEPTH:Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;

    invoke-direct {p1, p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDevicePicTypeImgAvailableCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;)V

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;->PICTURE_DEPTH:Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;

    .line 761
    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getImageReaderHandler(Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;)Landroid/os/Handler;

    move-result-object p0

    .line 759
    invoke-virtual {v0, p1, p0}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    :goto_69
    return-void
.end method

.method private createPreviewDepthImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "config"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 739
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createPreviewDepthImageReader"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 740
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 741
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result p1

    const/4 v2, 0x3

    .line 740
    invoke-static {v0, v1, p1, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    .line 742
    new-instance v0, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback;

    sget-object v1, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;->DEPTH:Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;

    invoke-direct {v0, p0, v1}, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;)V

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;->PREVIEW_DEPTH:Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;

    .line 744
    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getImageReaderHandler(Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;)Landroid/os/Handler;

    move-result-object p0

    .line 742
    invoke-virtual {p1, v0, p0}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    return-void
.end method

.method private createPreviewSurfaceOutputConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;)Landroid/hardware/camera2/params/OutputConfiguration;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mainPreviewSurfaceConfig"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 985
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_18

    .line 986
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    .line 987
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/OutputConfiguration;->setPhysicalCameraId(Ljava/lang/String;)V

    goto :goto_4a

    .line 988
    :cond_18
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getSurfaceSize()Landroid/util/Size;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 989
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getSurfaceSource()Ljava/lang/Class;

    move-result-object v0

    .line 991
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getSurfaceSize()Landroid/util/Size;

    move-result-object v1

    .line 992
    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    const-class v2, Landroid/view/SurfaceHolder;

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    .line 993
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 990
    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/util/Size;Ljava/lang/Class;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v0

    .line 994
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/params/OutputConfiguration;->setPhysicalCameraId(Ljava/lang/String;)V

    .line 995
    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    move-object p0, v0

    goto :goto_4a

    :cond_49
    const/4 p0, 0x0

    :goto_4a
    return-object p0
.end method

.method private createSubPreviewImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "config"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 712
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createSubPreviewImageReader"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 713
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 714
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result p1

    const/4 v2, 0x3

    .line 713
    invoke-static {v0, v1, p1, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 715
    new-instance v0, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback;

    sget-object v1, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;->SUB_PREVIEW:Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;

    invoke-direct {v0, p0, v1}, Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/device/CamDevicePrevTypeImgAvailableCallback$PrevType;)V

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;->SUB_PREVIEW:Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;

    .line 717
    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getImageReaderHandler(Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;)Landroid/os/Handler;

    move-result-object p0

    .line 715
    invoke-virtual {p1, v0, p0}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    return-void
.end method

.method private createThumbnailImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "config"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 768
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceUtils;->checkBlockingImageReader(Lcom/samsung/android/camera/core2/util/BlockingImageReader;Landroid/util/Size;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 769
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createThumbnailImageReader - reuse"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 770
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->setPhysicalId(Ljava/lang/String;)V

    goto :goto_69

    .line 772
    :cond_25
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearThumbnailImageReader()V

    .line 773
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createThumbnailImageReader - create"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 774
    new-instance v0, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    .line 775
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageSize()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getImageFormat()I

    move-result v3

    const/4 v4, 0x5

    .line 774
    invoke-static {v1, v2, v3, v4}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    .line 776
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;->UNDEFINED:Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;

    invoke-direct {v0, v1, p1, v2}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;-><init>(Landroid/media/ImageReader;Ljava/lang/String;Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicType;)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    .line 777
    new-instance p1, Lcom/samsung/android/camera/core2/device/CamDevicePicTypeImgAvailableCallback;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    sget-object v2, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;->THUMBNAIL:Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;

    invoke-direct {p1, p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDevicePicTypeImgAvailableCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;)V

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;->THUMBNAIL:Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;

    .line 779
    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getImageReaderHandler(Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;)Landroid/os/Handler;

    move-result-object p0

    .line 777
    invoke-virtual {v0, p1, p0}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    :goto_69
    return-void
.end method

.method public static synthetic lambda$L6gGV7IwU3zvSr0j3xN2jFGlU50(Landroid/hardware/camera2/CameraDevice;)V
    .registers 1

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void
.end method

.method public static synthetic lambda$T4Bs_u7Xhnrs080ltqyb5YcDrcU(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V

    return-void
.end method

.method static synthetic lambda$createCaptureSessionInternal$1(Landroid/util/Pair;)Landroid/hardware/camera2/params/OutputConfiguration;
    .registers 1

    .line 646
    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Landroid/hardware/camera2/params/OutputConfiguration;

    return-object p0
.end method

.method static synthetic lambda$createCaptureSessionInternal$2(Ljava/lang/Runnable;Landroid/os/Handler;)V
    .registers 2

    .line 650
    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$createCaptureSessionInternal$4(Landroid/hardware/camera2/params/SessionConfiguration;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 2

    .line 654
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/SessionConfiguration;->setSessionParameters(Landroid/hardware/camera2/CaptureRequest;)V

    return-void
.end method

.method static synthetic lambda$createOutputConfiguration$9()Lcom/samsung/android/camera/core2/exception/CamDeviceException;
    .registers 2

    .line 2547
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v0, v1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)V

    return-object v0
.end method

.method private prepareCreateCaptureSession()V
    .registers 5

    .line 930
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    move-result-object v0

    invoke-interface {v0}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->getId()I

    move-result v0

    if-eqz v0, :cond_27

    .line 932
    :try_start_a
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->stopRepeating()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_d} :catch_e

    goto :goto_27

    :catch_e
    move-exception v0

    .line 934
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prepareCreateCaptureSession - stopRepeating is failed : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 937
    :cond_27
    :goto_27
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_46

    .line 938
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearCamDeviceCaptureCallbacks()V

    .line 940
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionStateCbMappingTable:Ljava/util/Map;

    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    .line 941
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 942
    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v2, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$7wmPj8P_2_hCjfqSbyDOjkoivr8;

    invoke-direct {v2, p0, v1}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$7wmPj8P_2_hCjfqSbyDOjkoivr8;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Landroid/hardware/camera2/CameraCaptureSession;)V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 956
    :cond_46
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private prepareDepthImageReaders(Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "depthCbConfigCollector"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 1117
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;->getPreviewDepthCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    move-result-object v0

    .line 1118
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$DepthCbConfigCollector;->getPictureDepthCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    move-result-object p1

    .line 1121
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPreviewDepthImageReader()V

    .line 1123
    invoke-static {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidImageCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1124
    invoke-direct {p0, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createPreviewDepthImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    .line 1126
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v1

    .line 1127
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v3, Landroid/util/Pair;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1130
    :cond_3c
    invoke-static {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidImageCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 1131
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createPictureDepthImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    .line 1133
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v0

    .line 1134
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v2, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_71

    .line 1136
    :cond_6e
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPictureDepthImageReader()V

    :goto_71
    return-void
.end method

.method private preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pictureRequestType",
            "picCbConfigCollector",
            "imageCount"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 1101
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->getPicFormat()Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;->getPicCbConfig(Lcom/samsung/android/camera/core2/container/PictureDataInfo$PicFormat;)Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    move-result-object p2

    .line 1103
    invoke-static {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidImageCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 1104
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;)V

    return-void

    .line 1108
    :cond_12
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createPicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;I)V

    .line 1110
    iget-object p3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-direct {p0, p1, p3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p1

    .line 1111
    iget-object p3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v0, Landroid/util/Pair;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private preparePicImageReaders(Lcom/samsung/android/camera/core2/container/SessionConfig;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sessionConfig"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 1075
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamCapability:Lcom/samsung/android/camera/core2/CamCapability;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$oilEBtZ9kxDKVCIYqCGHSUMZsYk;

    invoke-direct {v1, p0}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$oilEBtZ9kxDKVCIYqCGHSUMZsYk;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 1080
    iget-object v0, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->firstPicCbConfigCollector:Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    .line 1081
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    const/4 v2, 0x5

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1082
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_UN_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    iget v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mYuvPictureImageReaderMaxImageCnt:I

    invoke-direct {p0, v1, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1083
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->FIRST_RAW:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    iget v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRawPictureImageReaderMaxImageCnt:I

    invoke-direct {p0, v1, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1085
    iget-object v0, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->secondPicCbConfigCollector:Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    .line 1086
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->SECOND_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1087
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->SECOND_UN_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    iget v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mYuvPictureImageReaderMaxImageCnt:I

    invoke-direct {p0, v1, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1088
    sget-object v1, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->SECOND_RAW:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    iget v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRawPictureImageReaderMaxImageCnt:I

    invoke-direct {p0, v1, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1090
    iget-object p1, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->thirdPicCbConfigCollector:Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;

    .line 1091
    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->THIRD_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    invoke-direct {p0, v0, p1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1092
    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->THIRD_UN_COMP:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    iget v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mYuvPictureImageReaderMaxImageCnt:I

    invoke-direct {p0, v0, p1, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    .line 1093
    sget-object v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->THIRD_RAW:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    iget v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRawPictureImageReaderMaxImageCnt:I

    invoke-direct {p0, v0, p1, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePicImageReader(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/container/SessionConfig$PicCbConfigCollector;I)V

    return-void
.end method

.method private preparePreviewExtraSurfaceConfig(Landroid/hardware/camera2/params/OutputConfiguration;Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "previewOutputConfig",
            "previewExtraSurfaceConfig",
            "sessionMode"
        }
    .end annotation

    .line 1005
    invoke-static {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidSurfaceConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 1006
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;->getSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    .line 1008
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;->getUseSharing()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1009
    invoke-virtual {p1}, Landroid/hardware/camera2/params/OutputConfiguration;->enableSurfaceSharing()V

    .line 1010
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/params/OutputConfiguration;->addSurface(Landroid/view/Surface;)V

    return-void

    .line 1014
    :cond_1f
    sget-object p1, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    if-ne p3, p1, :cond_2b

    .line 1015
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p1, "highSpeedCaptureSession only support SurfaceSharing"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    .line 1019
    :cond_2b
    iget-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-direct {p0, p1, p3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p1

    .line 1020
    iget-object p3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v0, Landroid/util/Pair;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4f
    return-void
.end method

.method private preparePreviewImageReaders(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "previewCbConfigCollector"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 1052
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;->getMainPreviewCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    move-result-object v0

    .line 1053
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewCbConfigCollector;->getSubPreviewCbConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    move-result-object p1

    .line 1055
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearMainPreviewImageReader()V

    .line 1056
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearSubPreviewImageReader()V

    .line 1058
    invoke-static {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidImageCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 1059
    invoke-direct {p0, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createMainPreviewImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    .line 1061
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v1

    .line 1062
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v3, Landroid/util/Pair;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1065
    :cond_3f
    invoke-static {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidImageCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 1066
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createSubPreviewImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    .line 1068
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v0

    .line 1069
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v2, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_70
    return-void
.end method

.method private prepareRecordSurfaceConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "firstRecordSurfaceConfig",
            "secondRecordSurfaceConfig"
        }
    .end annotation

    .line 1029
    invoke-static {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidSurfaceConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 1030
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    .line 1032
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v0

    .line 1033
    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v3, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, v0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_32

    .line 1035
    :cond_30
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    .line 1038
    :goto_32
    invoke-static {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidSurfaceConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;)Z

    move-result p1

    if-eqz p1, :cond_61

    .line 1039
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    .line 1041
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p1

    .line 1042
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v1, Landroid/util/Pair;

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_63

    .line 1044
    :cond_61
    iput-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    :goto_63
    return-void
.end method

.method private prepareSurfaceConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surfaceConfigCollector",
            "sessionMode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 962
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;->getMainPreviewSurfaceConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;

    move-result-object v0

    .line 963
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;->getPreviewExtraSurfaceConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;

    move-result-object v1

    .line 964
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;->getFirstRecordSurfaceConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;

    move-result-object v2

    .line 965
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfigCollector;->getSecondRecordSurfaceConfig()Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;

    move-result-object p1

    .line 967
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getSurface()Landroid/view/Surface;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    const/4 v3, 0x0

    .line 968
    iput-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    .line 969
    iput-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 971
    invoke-direct {p0, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createPreviewSurfaceOutputConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 973
    invoke-direct {p0, v3, v1, p2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->preparePreviewExtraSurfaceConfig(Landroid/hardware/camera2/params/OutputConfiguration;Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewExtraSurfaceConfig;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V

    .line 974
    iget-object p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v1, Landroid/util/Pair;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/container/SessionConfig$PreviewSurfaceConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 977
    :cond_32
    invoke-direct {p0, v2, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->prepareRecordSurfaceConfigs(Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;Lcom/samsung/android/camera/core2/container/SessionConfig$SurfaceConfig;)V

    return-void
.end method

.method private prepareThumbnailImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sessionConfig"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 1142
    iget-object p1, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->thumbnailCbConfig:Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;

    .line 1144
    invoke-static {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig;->checkValidImageCbConfig(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 1145
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearThumbnailImageReader()V

    return-void

    .line 1149
    :cond_c
    invoke-direct {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createThumbnailImageReader(Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;)V

    .line 1151
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getStreamOption()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createOutputConfiguration(Landroid/view/Surface;I)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object v0

    .line 1152
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mOutputConfigurationList:Ljava/util/List;

    new-instance v2, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;

    move-result-object p0

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/container/SessionConfig$ImageCbConfig;->getPhysicalId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private setCameraParameter(Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "params"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 1387
    :try_start_0
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "raw params"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotEmpty(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/CharSequence;
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_9} :catch_3c

    .line 1392
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1393
    :try_start_c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setCameraParameter - rawParam "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_39

    .line 1396
    :try_start_29
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;->applyToCameraDevice(Landroid/hardware/camera2/CameraDevice;Lcom/samsung/android/camera/core2/local/parameter/SemCameraParameter;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_2e} :catch_30
    .catchall {:try_start_29 .. :try_end_2e} :catchall_39

    .line 1400
    :try_start_2e
    monitor-exit v0

    return-void

    :catch_30
    move-exception p0

    .line 1398
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catchall_39
    move-exception p0

    .line 1400
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_2e .. :try_end_3b} :catchall_39

    throw p0

    :catch_3c
    move-exception p0

    .line 1389
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private setPhysicalCameraId(Landroid/hardware/camera2/params/OutputConfiguration;Ljava/lang/String;)Landroid/hardware/camera2/params/OutputConfiguration;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "outputConfig",
            "physicalId"
        }
    .end annotation

    .line 690
    invoke-virtual {p1, p2}, Landroid/hardware/camera2/params/OutputConfiguration;->setPhysicalCameraId(Ljava/lang/String;)V

    return-object p1
.end method

.method private setSessionMode(Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sessionMode"
        }
    .end annotation

    .line 2377
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2378
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setSessionMode - sessionMode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2379
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionMode:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    .line 2380
    monitor-exit v0

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private startPreviewRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;Z)I
    .registers 23
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "camDeviceRepeatingRequestCnt",
            "previewStateCallback",
            "isHighSpeedRequests"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p2

    move/from16 v8, p3

    .line 1727
    iget-object v9, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v9

    .line 1728
    :try_start_9
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "startPreviewRepeatingInternal E - CamDeviceRepeatingRequestCnt %s, PreviewStateCallback %s, isHighSpeedRequests %b"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object p1, v3, v10

    .line 1730
    invoke-static/range {p2 .. p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    .line 1731
    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v3, v4

    .line 1728
    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1733
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1734
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1735
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v1

    if-lez v1, :cond_3f

    move v1, v5

    goto :goto_40

    :cond_3f
    move v1, v10

    :goto_40
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1736
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v1

    if-lez v1, :cond_4f

    move v1, v5

    goto :goto_50

    :cond_4f
    move v1, v10

    :goto_50
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1737
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewDepthRequestCnt()I

    move-result v1

    if-lez v1, :cond_5f

    move v1, v5

    goto :goto_60

    :cond_5f
    move v1, v10

    :goto_60
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_DEPTH_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1738
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v1

    if-lez v1, :cond_6e

    goto :goto_6f

    :cond_6e
    move v5, v10

    :goto_6f
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v5, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1740
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v6

    .line 1741
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v11

    .line 1742
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewRequestCnt()I

    move-result v12

    .line 1743
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewDepthRequestCnt()I

    move-result v13

    .line 1744
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getArCoreRequestCnt()I

    move-result v14

    .line 1745
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v15

    .line 1747
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-lez v6, :cond_b4

    .line 1749
    new-instance v4, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/16 v16, 0x0

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 1750
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v17

    move-object v1, v4

    move-object/from16 v2, p0

    move-object v10, v4

    move/from16 v4, v16

    move-object/from16 v18, v5

    move-object/from16 v5, v17

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    move-object/from16 v6, v18

    .line 1749
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b5

    :cond_b4
    move-object v6, v5

    :goto_b5
    if-lez v11, :cond_ce

    .line 1753
    new-instance v10, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 1754
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v10

    move-object/from16 v2, p0

    move-object v7, v6

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 1753
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_cf

    :cond_ce
    move-object v7, v6

    :goto_cf
    if-lez v12, :cond_ef

    .line 1757
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_e7

    .line 1758
    new-instance v10, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    move-object v1, v10

    move-object/from16 v2, p0

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ef

    .line 1761
    :cond_e7
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "startPreviewRepeatingInternal - mMainPreviewSurface is null, may be in deferred preview surface case"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->w(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    :cond_ef
    :goto_ef
    if-nez v8, :cond_13f

    if-lez v13, :cond_108

    .line 1766
    new-instance v10, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    .line 1767
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v10

    move-object/from16 v2, p0

    move v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 1766
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_108
    if-lez v14, :cond_13f

    .line 1770
    iget-boolean v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-eqz v1, :cond_135

    .line 1771
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    invoke-virtual {v1}, Lcom/google/ar/core/SharedCamera;->getArCoreSurfaces()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_118
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/view/Surface;

    .line 1772
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    move-object v1, v11

    move-object/from16 v2, p0

    move v6, v14

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_118

    .line 1776
    :cond_135
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v2, "arCoreRequestCnt must be zero in normal camDevice"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0

    :cond_13f
    if-lez v15, :cond_152

    .line 1781
    new-instance v10, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    move-object v1, v10

    move-object/from16 v2, p0

    move v6, v15

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_152
    .catchall {:try_start_9 .. :try_end_152} :catchall_1ce

    .line 1788
    :cond_152
    :try_start_152
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v1

    const/4 v3, 0x0

    .line 1787
    invoke-static {v7, v3, v1, v2, v8}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->createCaptureRequestGroup(Ljava/util/List;IJZ)Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;

    move-result-object v1
    :try_end_15b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_152 .. :try_end_15b} :catch_1c5
    .catchall {:try_start_152 .. :try_end_15b} :catchall_1ce

    .line 1798
    :try_start_15b
    new-instance v2, Lcom/samsung/android/camera/core2/device/CamDevicePrevCaptureCallback;

    move-object/from16 v3, p2

    invoke-direct {v2, v0, v3}, Lcom/samsung/android/camera/core2/device/CamDevicePrevCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)V

    if-nez v8, :cond_179

    .line 1800
    iget-boolean v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-eqz v4, :cond_179

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getArCoreRequestCnt()I

    move-result v4

    if-lez v4, :cond_179

    .line 1801
    iget-object v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Lcom/google/ar/core/SharedCamera;->setCaptureCallback(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)V
    :try_end_179
    .catchall {:try_start_15b .. :try_end_179} :catchall_1ce

    .line 1806
    :cond_179
    :try_start_179
    iget-object v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->getCaptureRequestList()Ljava/util/List;

    move-result-object v1

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    .line 1807
    invoke-virtual {v5}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v5

    .line 1806
    invoke-virtual {v4, v1, v2, v5}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v1
    :try_end_189
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_179 .. :try_end_189} :catch_1be
    .catch Ljava/lang/SecurityException; {:try_start_179 .. :try_end_189} :catch_1b7
    .catch Ljava/lang/IllegalStateException; {:try_start_179 .. :try_end_189} :catch_1ae
    .catch Ljava/lang/IllegalArgumentException; {:try_start_179 .. :try_end_189} :catch_1ae
    .catchall {:try_start_179 .. :try_end_189} :catchall_1ce

    .line 1816
    :try_start_189
    invoke-virtual {v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerCamDeviceCaptureCallback(Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback;)V

    .line 1817
    iput-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 1818
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingPreview:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-virtual {v0, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    .line 1820
    iget-object v0, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startPreviewRepeatingInternal X - sequenceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1821
    monitor-exit v9

    return v1

    :catch_1ae
    move-exception v0

    .line 1813
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v1

    :catch_1b7
    move-exception v0

    .line 1811
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v1, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v1

    :catch_1be
    move-exception v0

    .line 1809
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v1, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v1

    :catch_1c5
    move-exception v0

    .line 1790
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v1

    :catchall_1ce
    move-exception v0

    .line 1822
    monitor-exit v9
    :try_end_1d0
    .catchall {:try_start_189 .. :try_end_1d0} :catchall_1ce

    throw v0
.end method

.method private startRecordRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;Z)I
    .registers 23
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "camDeviceRepeatingRequestCnt",
            "recordStateCallback",
            "isHighSpeedRequests"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p2

    move/from16 v8, p3

    .line 1828
    iget-object v9, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v9

    .line 1829
    :try_start_9
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "startRecordRepeatingInternal E - CamDeviceRepeatingRequestCnt %s, RecordStateCallback %s, isHighSpeedRequests %b"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object p1, v3, v10

    .line 1831
    invoke-static/range {p2 .. p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x1

    aput-object v4, v3, v11

    const/4 v4, 0x2

    .line 1832
    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v3, v4

    .line 1829
    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1834
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1835
    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v2

    if-ne v1, v2, :cond_3a

    move v1, v11

    goto :goto_3b

    :cond_3a
    move v1, v10

    :goto_3b
    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1836
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1837
    iget-boolean v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v1, :cond_1f4

    .line 1841
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getFirstRecordRequestCnt()I

    move-result v1

    if-lez v1, :cond_55

    move v1, v11

    goto :goto_56

    :cond_55
    move v1, v10

    :goto_56
    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_RECORD_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1842
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSecondRecordRequestCnt()I

    move-result v1

    if-lez v1, :cond_65

    move v1, v11

    goto :goto_66

    :cond_65
    move v1, v10

    :goto_66
    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_RECORD_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1843
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v1

    if-lez v1, :cond_75

    move v1, v11

    goto :goto_76

    :cond_75
    move v1, v10

    :goto_76
    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1844
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v1

    if-lez v1, :cond_85

    move v1, v11

    goto :goto_86

    :cond_85
    move v1, v10

    :goto_86
    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1845
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v1

    if-lez v1, :cond_95

    move v1, v11

    goto :goto_96

    :cond_95
    move v1, v10

    :goto_96
    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_EXTRA_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1847
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getFirstRecordRequestCnt()I

    move-result v6

    .line 1848
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSecondRecordRequestCnt()I

    move-result v12

    .line 1849
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewRequestCnt()I

    move-result v13

    .line 1850
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v14

    .line 1851
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v15

    .line 1852
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v16

    .line 1854
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-lez v6, :cond_d6

    .line 1856
    new-instance v4, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/16 v17, 0x1

    iget-object v2, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    move-object v1, v4

    move-object/from16 v18, v2

    move-object/from16 v2, p0

    move-object v11, v4

    move/from16 v4, v17

    move-object v10, v5

    move-object/from16 v5, v18

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d7

    :cond_d6
    move-object v10, v5

    :goto_d7
    if-lez v12, :cond_ea

    .line 1860
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x1

    iget-object v5, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    move-object v1, v11

    move-object/from16 v2, p0

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ea
    if-lez v13, :cond_114

    .line 1864
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_10c

    .line 1865
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    if-eqz v8, :cond_f7

    .line 1866
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    goto :goto_f9

    :cond_f7
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    :goto_f9
    move-object v3, v1

    if-eqz v8, :cond_fe

    const/4 v4, 0x1

    goto :goto_ff

    :cond_fe
    const/4 v4, 0x0

    .line 1867
    :goto_ff
    iget-object v5, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    move-object v1, v11

    move-object/from16 v2, p0

    move v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 1865
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_114

    .line 1870
    :cond_10c
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "startRecordRepeatingInternal - mMainPreviewSurface is null, may be in deferred preview surface case"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->w(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    :cond_114
    :goto_114
    if-lez v14, :cond_135

    .line 1874
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    if-eqz v8, :cond_11d

    .line 1875
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    goto :goto_11f

    :cond_11d
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    :goto_11f
    move-object v3, v1

    if-eqz v8, :cond_124

    const/4 v4, 0x1

    goto :goto_125

    :cond_124
    const/4 v4, 0x0

    .line 1876
    :goto_125
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 1877
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v11

    move-object/from16 v2, p0

    move v6, v14

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 1874
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_135
    if-lez v15, :cond_156

    .line 1880
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    if-eqz v8, :cond_13e

    .line 1881
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    goto :goto_140

    :cond_13e
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    :goto_140
    move-object v3, v1

    if-eqz v8, :cond_145

    const/4 v4, 0x1

    goto :goto_146

    :cond_145
    const/4 v4, 0x0

    .line 1882
    :goto_146
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 1883
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v11

    move-object/from16 v2, p0

    move v6, v15

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 1880
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_156
    if-lez v16, :cond_174

    .line 1886
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    if-eqz v8, :cond_15f

    .line 1887
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    goto :goto_161

    :cond_15f
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    :goto_161
    move-object v3, v1

    if-eqz v8, :cond_166

    const/4 v4, 0x1

    goto :goto_167

    :cond_166
    const/4 v4, 0x0

    .line 1888
    :goto_167
    iget-object v5, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    move-object v1, v11

    move-object/from16 v2, p0

    move/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 1886
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_174
    .catchall {:try_start_9 .. :try_end_174} :catchall_1ff

    .line 1895
    :cond_174
    :try_start_174
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v1

    const/4 v3, 0x0

    .line 1894
    invoke-static {v10, v3, v1, v2, v8}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->createCaptureRequestGroup(Ljava/util/List;IJZ)Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;

    move-result-object v1
    :try_end_17d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_174 .. :try_end_17d} :catch_1ce
    .catchall {:try_start_174 .. :try_end_17d} :catchall_1ff

    .line 1906
    :try_start_17d
    new-instance v2, Lcom/samsung/android/camera/core2/device/CamDeviceRecCaptureCallback;

    invoke-direct {v2, v7, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceRecCaptureCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)V
    :try_end_182
    .catchall {:try_start_17d .. :try_end_182} :catchall_1ff

    .line 1910
    :try_start_182
    iget-object v3, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->getCaptureRequestList()Ljava/util/List;

    move-result-object v1

    iget-object v4, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v4}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v3, v1, v2, v4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v1
    :try_end_192
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_182 .. :try_end_192} :catch_1c7
    .catch Ljava/lang/SecurityException; {:try_start_182 .. :try_end_192} :catch_1c0
    .catch Ljava/lang/IllegalStateException; {:try_start_182 .. :try_end_192} :catch_1b7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_182 .. :try_end_192} :catch_1b7
    .catchall {:try_start_182 .. :try_end_192} :catchall_1ff

    .line 1919
    :try_start_192
    invoke-virtual {v7, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->registerCamDeviceCaptureCallback(Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback;)V

    .line 1920
    iput-object v0, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    .line 1921
    iget-object v0, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-virtual {v7, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    .line 1923
    iget-object v0, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startRecordRepeatingInternal X - sequenceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1924
    monitor-exit v9

    return v1

    :catch_1b7
    move-exception v0

    .line 1916
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v1

    :catch_1c0
    move-exception v0

    .line 1914
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v1, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw v1

    :catch_1c7
    move-exception v0

    .line 1912
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {v1, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v1

    :catch_1ce
    move-exception v0

    .line 1897
    iget-object v1, v7, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startRecordRepeatingInternal - CamDeviceCaptureRequestGroup.createCaptureRequestGroup is failed : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1898
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v1

    .line 1838
    :cond_1f4
    new-instance v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v2, "startRecordRepeatingInternal isn\'t supported in ArCoreCamDevice"

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw v0

    :catchall_1ff
    move-exception v0

    .line 1925
    monitor-exit v9
    :try_end_201
    .catchall {:try_start_192 .. :try_end_201} :catchall_1ff

    throw v0
.end method


# virtual methods
.method public addMainPreviewSurface(Landroid/view/Surface;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mainPreviewSurface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    const-string v0, "mainPreviewSurface"

    .line 438
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 440
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_8
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addMainPreviewSurface - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 443
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 444
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_DEFERRED_PREVIEW_OUTPUT_CONFIGURATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_62

    .line 447
    :try_start_2e
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-virtual {v1, p1}, Landroid/hardware/camera2/params/OutputConfiguration;->addSurface(Landroid/view/Surface;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_33} :catch_59
    .catchall {:try_start_2e .. :try_end_33} :catchall_62

    .line 453
    :try_start_33
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCaptureSession;->finalizeOutputConfigurations(Ljava/util/List;)V
    :try_end_3e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_33 .. :try_end_3e} :catch_52
    .catch Ljava/lang/SecurityException; {:try_start_33 .. :try_end_3e} :catch_4b
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_3e} :catch_42
    .catchall {:try_start_33 .. :try_end_3e} :catchall_62

    .line 462
    :try_start_3e
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    .line 463
    monitor-exit v0

    return-void

    :catch_42
    move-exception p0

    .line 459
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catch_4b
    move-exception p0

    .line 457
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw p1

    :catch_52
    move-exception p0

    .line 455
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1

    :catch_59
    move-exception p0

    .line 449
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catchall_62
    move-exception p0

    .line 463
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_3e .. :try_end_64} :catchall_62

    throw p0
.end method

.method public applySettings()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 474
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_2a

    .line 478
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 479
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->applySettings()I

    move-result v1

    .line 480
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "applySettings -  sequenceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 481
    monitor-exit v0

    return v1

    :catchall_27
    move-exception p0

    .line 482
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_7 .. :try_end_29} :catchall_27

    throw p0

    .line 475
    :cond_2a
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v1, "applySettings isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public checkValidDeviceStatus()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2622
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getCurrentDeviceStatus()Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;->OPENED:Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    if-ne v0, v1, :cond_9

    return-void

    .line 2623
    :cond_9
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v3, "checkValidDeviceStatus - deviceStatus(%s)"

    invoke-static {p0, v3, v2}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2624
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "camera device not opened. current state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method public close()V
    .registers 8

    .line 490
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 491
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "close E - cameraDevice(%s)"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-static {v6}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v1, v2, v4}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 493
    iget-boolean v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsClosed:Z

    if-eqz v1, :cond_27

    .line 494
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "close - CamDevice is closed already"

    invoke-static {p0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 495
    monitor-exit v0

    return-void

    .line 497
    :cond_27
    iput-boolean v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsClosed:Z

    .line 499
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingStopped:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    .line 501
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearCamDeviceCaptureCallbacks()V

    .line 505
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v2, 0x0

    if-eqz v1, :cond_3f

    .line 506
    iget-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionStateCbMappingTable:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    goto :goto_40

    :cond_3f
    move-object v1, v2

    :goto_40
    if-nez v1, :cond_44

    .line 513
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestSessionStateCallback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    :cond_44
    if-eqz v1, :cond_68

    .line 519
    iget-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v3}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getSendSessionCallbackHandler()Landroid/os/Handler;

    move-result-object v3

    if-eqz v3, :cond_61

    .line 521
    new-instance v4, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$5xjQnLrfSznqHoLJ84KWtUpjqxg;

    invoke-direct {v4, p0, v1}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$5xjQnLrfSznqHoLJ84KWtUpjqxg;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_68

    .line 525
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v3, "post SessionCallback(onDeviceClosed) fail - post fail"

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    goto :goto_68

    .line 528
    :cond_61
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v3, "post SessionCallback(onDeviceClosed) fail - postHandler is null"

    invoke-static {v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 532
    :cond_68
    :goto_68
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v3, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$L6gGV7IwU3zvSr0j3xN2jFGlU50;->INSTANCE:Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$L6gGV7IwU3zvSr0j3xN2jFGlU50;

    invoke-virtual {v1, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 534
    iput-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    .line 535
    iput-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mDeferredPreviewOutputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 536
    iput-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    .line 537
    iput-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    .line 538
    iput-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    .line 539
    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_3 .. :try_end_7e} :catchall_c6

    .line 541
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->stopImageReaderHandlerThread()V

    .line 542
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->stopBackgroundHandlerThread()V

    .line 544
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v1

    .line 545
    :try_start_8b
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPreviewImageReaders()V

    .line 546
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearPicImageReaders()V

    .line 547
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearDepthImageReaders()V

    .line 548
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearThumbnailImageReader()V

    .line 549
    monitor-exit v1
    :try_end_98
    .catchall {:try_start_8b .. :try_end_98} :catchall_c3

    .line 551
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 552
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureCbMappingTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 553
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mBurstPictureCbMappingTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 554
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthCbMappingTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 555
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthCbMappingTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 556
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailCbMappingTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 557
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 558
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "close X"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    return-void

    :catchall_c3
    move-exception p0

    .line 549
    :try_start_c4
    monitor-exit v1
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c3

    throw p0

    :catchall_c6
    move-exception p0

    .line 539
    :try_start_c7
    monitor-exit v0
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c6

    throw p0
.end method

.method public closeCaptureSession()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 568
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 569
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "closeCaptureSession"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 571
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 573
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingStopped:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-virtual {p0, v1}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V

    .line 575
    invoke-direct {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->clearCamDeviceCaptureCallbacks()V

    .line 577
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 578
    monitor-exit v0

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw p0
.end method

.method public createCaptureSession(Lcom/samsung/android/camera/core2/container/SessionConfig;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sessionConfig"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    :try_start_0
    const-string/jumbo v0, "sessionConfig"

    .line 680
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 681
    iget-object v0, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->callback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    const-string/jumbo v1, "sessionConfig.callback"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_e} :catch_14

    .line 686
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->DEFAULT:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createCaptureSessionInternal(Lcom/samsung/android/camera/core2/container/SessionConfig;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V

    return-void

    :catch_14
    move-exception p0

    .line 683
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public createHighSpeedCaptureSession(Lcom/samsung/android/camera/core2/container/SessionConfig;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sessionConfig"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    :try_start_0
    const-string/jumbo v0, "sessionConfig"

    .line 898
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 899
    iget-object v0, p1, Lcom/samsung/android/camera/core2/container/SessionConfig;->callback:Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;

    const-string/jumbo v1, "sessionConfig.callback"

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_e} :catch_22

    .line 904
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_18

    .line 908
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->createCaptureSessionInternal(Lcom/samsung/android/camera/core2/container/SessionConfig;Lcom/samsung/android/camera/core2/CamDevice$SessionMode;)V

    return-void

    .line 905
    :cond_18
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v0, "highSpeedCaptureSession isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0

    :catch_22
    move-exception p0

    .line 901
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1
.end method

.method createPreviewCaptureRequestList(Ljava/util/Map;Z)Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputMeta",
            "isHighSpeedRequests"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;Z)",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/CaptureRequest;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    move-object v0, p0

    move/from16 v7, p2

    .line 2094
    iget-object v8, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v7, :cond_e

    .line 2096
    :try_start_a
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewCbRequestCnt:I

    move v6, v1

    goto :goto_15

    :cond_e
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    if-lez v1, :cond_14

    move v6, v9

    goto :goto_15

    :cond_14
    move v6, v10

    :goto_15
    if-eqz v7, :cond_1b

    .line 2097
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubCHSPreviewCbRequestCnt:I

    move v11, v1

    goto :goto_22

    :cond_1b
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewCbRequestCnt:I

    if-lez v1, :cond_21

    move v11, v9

    goto :goto_22

    :cond_21
    move v11, v10

    :goto_22
    if-eqz v7, :cond_28

    .line 2098
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewRequestCnt:I

    move v12, v1

    goto :goto_2f

    :cond_28
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    if-lez v1, :cond_2e

    move v12, v9

    goto :goto_2f

    :cond_2e
    move v12, v10

    .line 2100
    :goto_2f
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    if-lez v6, :cond_3f

    .line 2102
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    :cond_3f
    if-lez v11, :cond_48

    .line 2105
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 2108
    :cond_48
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-lez v6, :cond_62

    .line 2110
    new-instance v14, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 2111
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v14

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 2110
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_62
    if-lez v11, :cond_78

    .line 2114
    new-instance v14, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 2115
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v14

    move-object v2, p0

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 2114
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_78
    if-lez v12, :cond_96

    .line 2118
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_8f

    .line 2119
    new-instance v11, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    move-object v1, v11

    move-object v2, p0

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_96

    .line 2122
    :cond_8f
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "createPreviewCaptureRequestList - mMainPreviewSurface is null, may be in deferred preview surface case"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->w(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2126
    :cond_96
    :goto_96
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 2127
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2128
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    iget-object v6, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5, v6, v11}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->get(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2129
    iget-object v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v6, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_d7
    .catchall {:try_start_a .. :try_end_d7} :catchall_12c

    goto :goto_a3

    .line 2135
    :cond_d8
    :try_start_d8
    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v2

    .line 2134
    invoke-static {v13, v10, v2, v3, v7}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->createCaptureRequestGroup(Ljava/util/List;IJZ)Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;

    move-result-object v2
    :try_end_e0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d8 .. :try_end_e0} :catch_123
    .catchall {:try_start_d8 .. :try_end_e0} :catchall_12c

    .line 2140
    :try_start_e0
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_106

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2141
    iget-object v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewRequestBuilderMap:Ljava/util/Map;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v6, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_e8

    .line 2144
    :cond_106
    iget-object v0, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createPreviewCaptureRequestList - captureRequest list size %d"

    new-array v3, v9, [Ljava/lang/Object;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->getCaptureRequestList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2146
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->getCaptureRequestList()Ljava/util/List;

    move-result-object v0

    monitor-exit v8

    return-object v0

    :catch_123
    move-exception v0

    .line 2137
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v1

    :catchall_12c
    move-exception v0

    .line 2147
    monitor-exit v8
    :try_end_12e
    .catchall {:try_start_e0 .. :try_end_12e} :catchall_12c

    throw v0
.end method

.method createRecordCaptureRequestList(Ljava/util/Map;Z)Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputMeta",
            "isHighSpeedRequests"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;Z)",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/CaptureRequest;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v7, p2

    .line 2167
    iget-object v8, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v8

    const/4 v10, 0x0

    if-eqz v7, :cond_e

    .line 2169
    :try_start_a
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSRecordRequestCnt:I

    move v6, v1

    goto :goto_15

    :cond_e
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordRequestCnt:I

    if-lez v1, :cond_14

    const/4 v6, 0x1

    goto :goto_15

    :cond_14
    move v6, v10

    :goto_15
    if-eqz v7, :cond_19

    :cond_17
    move v11, v10

    goto :goto_1e

    .line 2170
    :cond_19
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordRequestCnt:I

    if-lez v1, :cond_17

    const/4 v11, 0x1

    :goto_1e
    if-eqz v7, :cond_24

    .line 2171
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewCbRequestCnt:I

    move v12, v1

    goto :goto_2b

    :cond_24
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    if-lez v1, :cond_2a

    const/4 v12, 0x1

    goto :goto_2b

    :cond_2a
    move v12, v10

    :goto_2b
    if-eqz v7, :cond_31

    .line 2172
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubCHSPreviewCbRequestCnt:I

    move v13, v1

    goto :goto_38

    :cond_31
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewCbRequestCnt:I

    if-lez v1, :cond_37

    const/4 v13, 0x1

    goto :goto_38

    :cond_37
    move v13, v10

    :goto_38
    if-eqz v7, :cond_3e

    .line 2173
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewRequestCnt:I

    move v14, v1

    goto :goto_45

    :cond_3e
    iget v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    if-lez v1, :cond_44

    const/4 v14, 0x1

    goto :goto_45

    :cond_44
    move v14, v10

    .line 2175
    :goto_45
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_REQUEST_BUILDER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    if-lez v6, :cond_50

    const/4 v1, 0x1

    goto :goto_51

    :cond_50
    move v1, v10

    .line 2176
    :goto_51
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_RECORD_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    if-lez v11, :cond_5c

    const/4 v1, 0x1

    goto :goto_5d

    :cond_5c
    move v1, v10

    .line 2177
    :goto_5d
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_RECORD_SURFACE:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    if-lez v12, :cond_68

    const/4 v1, 0x1

    goto :goto_69

    :cond_68
    move v1, v10

    .line 2178
    :goto_69
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    if-lez v13, :cond_74

    const/4 v1, 0x1

    goto :goto_75

    :cond_74
    move v1, v10

    .line 2179
    :goto_75
    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    sget-object v3, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_PREVIEW_IMAGE_READER:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(ZLjava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 2181
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    if-lez v6, :cond_98

    .line 2183
    new-instance v5, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x1

    iget-object v2, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    move-object v1, v5

    move-object/from16 v16, v2

    move-object/from16 v2, p0

    move-object v9, v5

    move-object/from16 v5, v16

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v15, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_98
    if-lez v11, :cond_ab

    .line 2187
    new-instance v9, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x1

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    move-object v1, v9

    move-object/from16 v2, p0

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v15, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ab
    if-lez v12, :cond_c2

    .line 2191
    new-instance v9, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x1

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 2192
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v9

    move-object/from16 v2, p0

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 2191
    invoke-interface {v15, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c2
    if-lez v13, :cond_d9

    .line 2195
    new-instance v9, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x1

    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 2196
    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    move-object v1, v9

    move-object/from16 v2, p0

    move v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    .line 2195
    invoke-interface {v15, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d9
    if-lez v14, :cond_f8

    .line 2199
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_f1

    .line 2200
    new-instance v9, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;

    iget-object v3, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    const/4 v4, 0x1

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    move-object v1, v9

    move-object/from16 v2, p0

    move v6, v14

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup$CaptureRequestTarget;-><init>(Lcom/samsung/android/camera/core2/CamDevice;Ljava/util/Map;ILandroid/view/Surface;I)V

    invoke-interface {v15, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    .line 2203
    :cond_f1
    iget-object v1, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "createRecordCaptureRequestList - mMainPreviewSurface is null, may be in deferred preview surface case"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->w(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2207
    :cond_f8
    :goto_f8
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 2208
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_105
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2209
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    iget-object v6, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5, v6, v9}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->get(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2210
    iget-object v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v6, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_139
    .catchall {:try_start_a .. :try_end_139} :catchall_18f

    goto :goto_105

    .line 2216
    :cond_13a
    :try_start_13a
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getAndIncreaseRequestBuildNumber()J

    move-result-wide v2

    .line 2215
    invoke-static {v15, v10, v2, v3, v7}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->createCaptureRequestGroup(Ljava/util/List;IJZ)Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;

    move-result-object v2
    :try_end_142
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13a .. :try_end_142} :catch_186
    .catchall {:try_start_13a .. :try_end_142} :catchall_18f

    .line 2221
    :try_start_142
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_168

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2222
    iget-object v4, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    iget-object v5, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v6, v3}, Lcom/samsung/android/camera/core2/local/vendorkey/SemCaptureRequest;->set(Ljava/util/Map;Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_14a

    .line 2225
    :cond_168
    iget-object v0, v0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v1, "createRecordCaptureRequestList - captureRequest list size %d"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->getCaptureRequestList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-static {v0, v1, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2227
    invoke-virtual {v2}, Lcom/samsung/android/camera/core2/device/CamDeviceCaptureRequestGroup;->getCaptureRequestList()Ljava/util/List;

    move-result-object v0

    monitor-exit v8

    return-object v0

    :catch_186
    move-exception v0

    .line 2218
    new-instance v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {v1, v2, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw v1

    :catchall_18f
    move-exception v0

    .line 2228
    monitor-exit v8
    :try_end_191
    .catchall {:try_start_142 .. :try_end_191} :catchall_18f

    throw v0
.end method

.method public createRequestBuilder(ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "cameraDeviceTemplate",
            "physicalCameraIdSet"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/hardware/camera2/CaptureRequest$Builder;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1166
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1167
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "createRequestBuilder Template %d IdSet %s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 1168
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/StringUtils;->deepToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 1167
    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_43

    if-nez p2, :cond_24

    .line 1173
    :try_start_1d
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p0

    goto :goto_2a

    .line 1175
    :cond_24
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p0, p1, p2}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p0
    :try_end_2a
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1d .. :try_end_2a} :catch_3c
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_2a} :catch_35
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_2a} :catch_2c
    .catch Ljava/lang/IllegalStateException; {:try_start_1d .. :try_end_2a} :catch_2c
    .catchall {:try_start_1d .. :try_end_2a} :catchall_43

    .line 1185
    :goto_2a
    :try_start_2a
    monitor-exit v0

    return-object p0

    :catch_2c
    move-exception p0

    .line 1182
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, p2, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catch_35
    move-exception p0

    .line 1180
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Ljava/lang/SecurityException;)V

    throw p1

    :catch_3c
    move-exception p0

    .line 1178
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1

    :catchall_43
    move-exception p0

    .line 1186
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_2a .. :try_end_45} :catchall_43

    throw p0
.end method

.method getAndIncreaseRequestBuildNumber()J
    .registers 5

    .line 2232
    iget-wide v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRequestBuildNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRequestBuildNumber:J

    return-wide v0
.end method

.method public getArCoreShareCamera()Lcom/google/ar/core/SharedCamera;
    .registers 1

    .line 1281
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedCamera:Lcom/google/ar/core/SharedCamera;

    return-object p0
.end method

.method public getArCoreSharedSession()Lcom/google/ar/core/Session;
    .registers 1

    .line 1273
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSharedSession:Lcom/google/ar/core/Session;

    return-object p0
.end method

.method getBackgroundHandler()Landroid/os/Handler;
    .registers 1

    .line 2244
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method getBurstPictureCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;",
            ">;"
        }
    .end annotation

    .line 2253
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mBurstPictureCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method public getCamCapability()Lcom/samsung/android/camera/core2/CamCapability;
    .registers 1

    .line 1195
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamCapability:Lcom/samsung/android/camera/core2/CamCapability;

    return-object p0
.end method

.method public getCameraDeviceStateCallback()Landroid/hardware/camera2/CameraDevice$StateCallback;
    .registers 1

    .line 1204
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    return-object p0
.end method

.method getCaptureCallbackHandler()Landroid/os/Handler;
    .registers 1

    .line 2248
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getCaptureCallbackHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method getCaptureSession()Landroid/hardware/camera2/CameraCaptureSession;
    .registers 1

    .line 2266
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method public getCaptureState()Lcom/samsung/android/camera/core2/CamDevice$CaptureState;
    .registers 1

    .line 1212
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureState:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    return-object p0
.end method

.method public getCurrentDeviceStatus()Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;
    .registers 1

    .line 2611
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentDeviceStatus:Lcom/samsung/android/camera/core2/CamDevice$DeviceStatus;

    return-object p0
.end method

.method getFirstRecordSurface()Landroid/view/Surface;
    .registers 1

    .line 2311
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordSurface:Landroid/view/Surface;

    return-object p0
.end method

.method public getId()Ljava/lang/String;
    .registers 1

    .line 1237
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mId:Ljava/lang/String;

    return-object p0
.end method

.method getLatestBurstRequestOptions()Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;
    .registers 1

    .line 372
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestBurstRequestOptions:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    return-object p0
.end method

.method getLatestPreviewStateCallback()Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;
    .registers 1

    .line 362
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    return-object p0
.end method

.method getLatestPreviewTimestamp()J
    .registers 3

    .line 2236
    iget-wide v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewTimestamp:J

    return-wide v0
.end method

.method getLatestRecordStateCallback()Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;
    .registers 1

    .line 367
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    return-object p0
.end method

.method getMainPreviewCbRequestCnt()I
    .registers 1

    .line 377
    iget p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    return p0
.end method

.method getMainPreviewImageReader()Landroid/media/ImageReader;
    .registers 1

    .line 382
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    return-object p0
.end method

.method getMainPreviewRequestCnt()I
    .registers 1

    .line 407
    iget p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    return p0
.end method

.method getMainPreviewSurface()Landroid/view/Surface;
    .registers 1

    .line 2307
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewSurface:Landroid/view/Surface;

    return-object p0
.end method

.method getMultiPictureCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;",
            ">;"
        }
    .end annotation

    .line 2286
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMultiPictureCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getPicImageReaderMap()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            "Lcom/samsung/android/camera/core2/util/BlockingImageReader;",
            ">;"
        }
    .end annotation

    .line 2271
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    return-object p0
.end method

.method getPictureCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;",
            ">;"
        }
    .end annotation

    .line 2281
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getPictureDepthCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;",
            ">;"
        }
    .end annotation

    .line 2291
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getPictureDepthImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;
    .registers 2

    .line 2295
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz v0, :cond_12

    .line 2296
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2297
    :try_start_7
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz p0, :cond_d

    .line 2298
    monitor-exit v0

    return-object p0

    .line 2300
    :cond_d
    monitor-exit v0

    goto :goto_12

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method

.method getPictureRequestBuilderMap()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ">;"
        }
    .end annotation

    .line 387
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureRequestBuilderMap:Ljava/util/Map;

    return-object p0
.end method

.method getPictureRequestInfoMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest;",
            "Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureRequestInfo;",
            ">;"
        }
    .end annotation

    .line 2276
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureRequestInfoMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getPreviewCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/media/ImageReader;",
            "Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;",
            ">;"
        }
    .end annotation

    .line 397
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getPreviewDepthCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/media/ImageReader;",
            "Lcom/samsung/android/camera/core2/CamDevice$PreviewDepthCallback;",
            ">;"
        }
    .end annotation

    .line 402
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getPreviewExtraSurface()Landroid/view/Surface;
    .registers 1

    .line 2320
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraSurface:Landroid/view/Surface;

    return-object p0
.end method

.method getRecordRequestBuilderMap()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ">;"
        }
    .end annotation

    .line 392
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRecordRequestBuilderMap:Ljava/util/Map;

    return-object p0
.end method

.method getRepeatingBurstPicRecord()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;
    .registers 1

    .line 2341
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingBurstPicRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    return-object p0
.end method

.method public getRepeatingState()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;
    .registers 2

    .line 1245
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1246
    :try_start_3
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 1247
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method getRepeatingStatePicture()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;
    .registers 1

    .line 2325
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingPicture:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    return-object p0
.end method

.method getRepeatingStatePreview()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;
    .registers 1

    .line 2331
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingPreview:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    return-object p0
.end method

.method getRepeatingStateRecord()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;
    .registers 1

    .line 2336
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingRecord:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    return-object p0
.end method

.method getRepeatingStateStopped()Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;
    .registers 1

    .line 2346
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingStopped:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    return-object p0
.end method

.method getSecondRecordSurface()Landroid/view/Surface;
    .registers 1

    .line 2315
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordSurface:Landroid/view/Surface;

    return-object p0
.end method

.method getSendPictureHandler()Landroid/os/Handler;
    .registers 1

    .line 412
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getSendPictureHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method getSendShutterHandler()Landroid/os/Handler;
    .registers 1

    .line 417
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getSendShutterHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;
    .registers 1

    .line 2361
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSessionMode:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    return-object p0
.end method

.method getStateCallback()Lcom/samsung/android/camera/core2/CamDevice$StateCallback;
    .registers 1

    .line 2385
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mStateCallback:Lcom/samsung/android/camera/core2/CamDevice$StateCallback;

    return-object p0
.end method

.method getTAG()Lcom/samsung/android/camera/core2/util/CLog$Tag;
    .registers 1

    .line 422
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    return-object p0
.end method

.method getThumbnailCbMappingTable()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;",
            ">;"
        }
    .end annotation

    .line 2390
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailCbMappingTable:Ljava/util/Map;

    return-object p0
.end method

.method getThumbnailImageReader()Lcom/samsung/android/camera/core2/util/BlockingImageReader;
    .registers 2

    .line 2394
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz v0, :cond_12

    .line 2395
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2396
    :try_start_7
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailImageReader:Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz p0, :cond_d

    .line 2397
    monitor-exit v0

    return-object p0

    .line 2399
    :cond_d
    monitor-exit v0

    goto :goto_12

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method

.method getTimestampToPictureDataMappingTable()Ljava/util/concurrent/ConcurrentNavigableMap;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentNavigableMap<",
            "Ljava/lang/Long;",
            "Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData;",
            ">;"
        }
    .end annotation

    .line 427
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mTimestampToPictureDataMappingTable:Ljava/util/concurrent/ConcurrentNavigableMap;

    return-object p0
.end method

.method isClosed()Z
    .registers 1

    .line 2601
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsClosed:Z

    return p0
.end method

.method public isSupportArCore()Z
    .registers 1

    .line 1289
    iget-boolean p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    return p0
.end method

.method public synthetic lambda$clearPicImageReader$5$CamDeviceImpl(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;Lcom/samsung/android/camera/core2/util/BlockingImageReader;)V
    .registers 6

    .line 811
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "clearPicImageReader %s"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 812
    invoke-virtual {p2}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->close()V

    .line 813
    iget-object p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 814
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {p0, p1}, Ljava/util/EnumSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public synthetic lambda$close$0$CamDeviceImpl(Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V
    .registers 3

    .line 522
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v0, "post SessionCallback(onDeviceClosed)"

    invoke-static {p0, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 523
    invoke-interface {p1}, Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;->onDeviceClosed()V

    return-void
.end method

.method public synthetic lambda$createCaptureSessionInternal$3$CamDeviceImpl(Ljava/lang/Runnable;)V
    .registers 3

    .line 649
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$5X5wiAbd03qI4TTgkJV3Zs0XzuA;

    invoke-direct {v0, p1}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$5X5wiAbd03qI4TTgkJV3Zs0XzuA;-><init>(Ljava/lang/Runnable;)V

    .line 650
    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public synthetic lambda$prepareCreateCaptureSession$6$CamDeviceImpl(Landroid/hardware/camera2/CameraCaptureSession;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V
    .registers 5

    .line 946
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "post SessionCallback(onDisconnected) - session(%s)"

    invoke-static {p0, p1, v0}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 947
    invoke-interface {p2}, Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;->onDisconnected()V

    return-void
.end method

.method public synthetic lambda$prepareCreateCaptureSession$7$CamDeviceImpl(Landroid/hardware/camera2/CameraCaptureSession;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V
    .registers 5

    .line 943
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getSendSessionCallbackHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 945
    new-instance v1, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$ZkH0vYcJH8rGYUJa8X7W7LsbzFc;

    invoke-direct {v1, p0, p1, p2}, Lcom/samsung/android/camera/core2/device/-$$Lambda$CamDeviceImpl$ZkH0vYcJH8rGYUJa8X7W7LsbzFc;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Landroid/hardware/camera2/CameraCaptureSession;Lcom/samsung/android/camera/core2/CamDevice$SessionStateCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_22

    .line 949
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p1, "post SessionCallback(onDisconnected) fail - post fail"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    goto :goto_22

    .line 952
    :cond_1b
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string p1, "post SessionCallback(onDisconnected) fail - postHandler is null"

    invoke-static {p0, p1}, Lcom/samsung/android/camera/core2/util/CLog;->e(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    :cond_22
    :goto_22
    return-void
.end method

.method public synthetic lambda$preparePicImageReaders$8$CamDeviceImpl(Lcom/samsung/android/camera/core2/CamCapability;)V
    .registers 3

    .line 1076
    invoke-static {}, Lcom/samsung/android/camera/core2/util/MemoryUtils;->getMaxBufferNumOfYuvImageReader()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mYuvPictureImageReaderMaxImageCnt:I

    .line 1077
    invoke-static {p1}, Lcom/samsung/android/camera/core2/util/MemoryUtils;->getMaxBufferCountOfRawImageReader(Lcom/samsung/android/camera/core2/CamCapability;)I

    move-result p1

    iput p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRawPictureImageReaderMaxImageCnt:I

    return-void
.end method

.method public prepareSurface(Landroid/view/Surface;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "surface"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1332
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "prepareSurface"

    .line 1333
    invoke-static {v1}, Lcom/sec/android/app/TraceWrapper;->traceBegin(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_41

    .line 1335
    :try_start_8
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->NO_CAPTURE_SESSION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;)Ljava/lang/Object;

    .line 1337
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prepareSurface : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1338
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCaptureSession;->prepare(Landroid/view/Surface;)V
    :try_end_2c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_8 .. :try_end_2c} :catch_3a
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_2c} :catch_31
    .catchall {:try_start_8 .. :try_end_2c} :catchall_41

    .line 1344
    :try_start_2c
    invoke-static {}, Lcom/sec/android/app/TraceWrapper;->traceEnd()V

    .line 1345
    monitor-exit v0

    return-void

    :catch_31
    move-exception p0

    .line 1342
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catch_3a
    move-exception p0

    .line 1340
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1

    :catchall_41
    move-exception p0

    .line 1345
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_2c .. :try_end_43} :catchall_41

    throw p0
.end method

.method registerCamDeviceCaptureCallback(Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "camDeviceCaptureCallback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/camera/core2/device/CamDeviceCaptureCallback<",
            "*>;)V"
        }
    .end annotation

    .line 2560
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceCaptureCallbackMap:Ljava/util/Map;

    monitor-enter v0

    .line 2561
    :try_start_3
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceCaptureCallbackMap:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2562
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method registerPicImageReaderCallback(Ljava/util/EnumSet;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestedPictureRequestTypeSet"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;
        }
    .end annotation

    .line 867
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 871
    :cond_9
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v4, "RequestedPictureRequestTypeSet info : %s"

    invoke-static {v0, v4, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 872
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;

    aput-object v2, v1, v3

    const-string v2, "CurrentPictureRequestTypeSet info : %s"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 873
    invoke-virtual {p1}, Ljava/util/EnumSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_27
    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;

    .line 874
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {v1, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_27

    .line 877
    :cond_3c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPicImageReaderMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/camera/core2/util/BlockingImageReader;

    if-eqz v1, :cond_27

    .line 879
    new-instance v2, Lcom/samsung/android/camera/core2/device/CamDevicePicTypeImgAvailableCallback;

    sget-object v3, Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;->PICTURE:Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;

    invoke-direct {v2, p0, v1, v3}, Lcom/samsung/android/camera/core2/device/CamDevicePicTypeImgAvailableCallback;-><init>(Lcom/samsung/android/camera/core2/device/CamDeviceImpl;Lcom/samsung/android/camera/core2/util/BlockingImageReader;Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData$ImageGroup$ImageType;)V

    iget-object v3, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    .line 882
    invoke-virtual {v0}, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions$PictureRequestType;->getImageReaderHandlerType()Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->getImageReaderHandler(Lcom/samsung/android/camera/core2/CamDevice$ImageReaderHandlerType;)Landroid/os/Handler;

    move-result-object v3

    .line 879
    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/BlockingImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 883
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCurrentPictureRequestTypeSet:Ljava/util/EnumSet;

    invoke-virtual {v1, v0}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_60
    return-void
.end method

.method restartHighSpeedRecordRepeatingInternal()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2418
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2419
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "restartHighSpeedRecordRepeatingInternal"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2420
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v3, "can\'t find recordStateCallback on current session"

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 2423
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSRecordRequestCnt:I

    .line 2424
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setFirstRecordRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewCbRequestCnt:I

    .line 2425
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubCHSPreviewCbRequestCnt:I

    .line 2426
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewRequestCnt:I

    .line 2427
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSPreviewExtraRequestCnt:I

    .line 2428
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 2429
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    .line 2422
    invoke-virtual {p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startHighSpeedRecordRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_41
    move-exception p0

    .line 2431
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw p0
.end method

.method public restartPreviewRepeating()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1300
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_19

    .line 1304
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1305
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "restartPreviewRepeating"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1306
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p0}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->restartPreviewRepeating()I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_16
    move-exception p0

    .line 1307
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_16

    throw p0

    .line 1301
    :cond_19
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v1, "restartPreviewRepeating isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method restartPreviewRepeatingInternal()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2448
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2449
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "restartPreviewRepeatingInternal"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2450
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v3, "can\'t find previewStateCallback on current session"

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 2453
    sget-object v1, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v2

    if-ne v1, v2, :cond_43

    .line 2455
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewCbRequestCnt:I

    .line 2456
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubCHSPreviewCbRequestCnt:I

    .line 2457
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewRequestCnt:I

    .line 2458
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSPreviewExtraRequestCnt:I

    .line 2459
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 2460
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 2454
    invoke-virtual {p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startHighSpeedPreviewRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)I

    move-result p0

    monitor-exit v0

    return p0

    .line 2464
    :cond_43
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    .line 2465
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewCbRequestCnt:I

    .line 2466
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    .line 2467
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthRequestCnt:I

    .line 2468
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewDepthRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mArCoreRequestCnt:I

    .line 2469
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setArCoreRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraRequestCnt:I

    .line 2470
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 2471
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewStateCallback:Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;

    .line 2463
    invoke-virtual {p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startPreviewRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_77
    move-exception p0

    .line 2474
    monitor-exit v0
    :try_end_79
    .catchall {:try_start_3 .. :try_end_79} :catchall_77

    throw p0
.end method

.method restartRecordRepeatingInternal()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2491
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2492
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v2, "restartRecordRepeatingInternal"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2493
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    sget-object v2, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string v3, "can\'t find recordStateCallback on current session"

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/device/CamDeviceChecker;->checkNotNull(Ljava/lang/Object;Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)Ljava/lang/Object;

    .line 2496
    invoke-static {}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->create()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordRequestCnt:I

    .line 2497
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setFirstRecordRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordRequestCnt:I

    .line 2498
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSecondRecordRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    .line 2499
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewCbRequestCnt:I

    .line 2500
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setSubPreviewCbRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    .line 2501
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setMainPreviewRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraRequestCnt:I

    .line 2502
    invoke-virtual {v1, v2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->setPreviewExtraRequestCnt(I)Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;

    move-result-object v1

    .line 2503
    invoke-virtual {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt$Builder;->build()Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    .line 2495
    invoke-virtual {p0, v1, v2}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startRecordRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_47
    move-exception p0

    .line 2505
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_3 .. :try_end_49} :catchall_47

    throw p0
.end method

.method sendPictureCallback(Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pictureData"
        }
    .end annotation

    .line 2597
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceHandlerManager:Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;

    invoke-virtual {p0, p1}, Lcom/samsung/android/camera/core2/device/CamDeviceHandlerManager;->sendPictureCallback(Lcom/samsung/android/camera/core2/device/CamDeviceUtils$PictureData;)V

    return-void
.end method

.method public setAePreCaptureTrigger(I)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "trigger"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1692
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_2b

    .line 1696
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1697
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setAePreCaptureTrigger(%d) - sequenceId %d"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p0, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->setAePreCaptureTrigger(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1698
    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_28

    throw p0

    .line 1693
    :cond_2b
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v0, "setAePreCaptureTrigger isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public setAfAndAePreCaptureTrigger(II)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "afTrigger",
            "aePreCaptureTrigger"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1578
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_32

    .line 1582
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1583
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setAfAndAePreCaptureTrigger(%d)(%d) - sequenceId %d"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 1584
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->setAfAndAePreCaptureTrigger(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v3, v4

    .line 1583
    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1585
    monitor-exit v0

    return-void

    :catchall_2f
    move-exception p0

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_2f

    throw p0

    .line 1579
    :cond_32
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "setAfAndAePreCaptureTrigger isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public setAfTrigger(I)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "trigger"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1555
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_2b

    .line 1559
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1560
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setAfTrigger(%d) - sequenceId %d"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p0, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->setAfTrigger(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1561
    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_28

    throw p0

    .line 1556
    :cond_2b
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v0, "setAfTrigger isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public setBurstPictureCallback(Lcom/samsung/android/camera/core2/CamDevice$BurstPictureCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1317
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1318
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setBurstPictureCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1319
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 1320
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1323
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mBurstPictureCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1320
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method setCamDeviceReadyLatchEnable()Ljava/util/concurrent/CountDownLatch;
    .registers 5

    .line 2258
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceReadyLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 2259
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceReadyLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0

    .line 2261
    :cond_f
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCamDeviceReadyLatch:Ljava/util/concurrent/CountDownLatch;

    return-object v0
.end method

.method public setCameraAudioRestriction(I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1360
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1361
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setCameraAudioRestriction - mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_3a

    .line 1363
    :try_start_1c
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    const-string v2, "cameraDevice"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1364
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraDevice;->setCameraAudioRestriction(I)V
    :try_end_28
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_28} :catch_31
    .catch Ljava/lang/IllegalStateException; {:try_start_1c .. :try_end_28} :catch_31
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1c .. :try_end_28} :catch_2a
    .catchall {:try_start_1c .. :try_end_28} :catchall_3a

    .line 1370
    :try_start_28
    monitor-exit v0

    return-void

    :catch_2a
    move-exception p0

    .line 1368
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamAccessException;

    invoke-direct {p1, p0}, Lcom/samsung/android/camera/core2/exception/CamAccessException;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw p1

    :catch_31
    move-exception p0

    .line 1366
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    :catchall_3a
    move-exception p0

    .line 1370
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_3a

    throw p0
.end method

.method setCaptureState(Lcom/samsung/android/camera/core2/CamDevice$CaptureState;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "captureState"
        }
    .end annotation

    .line 1227
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setCaptureState - captureState "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1228
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureState:Lcom/samsung/android/camera/core2/CamDevice$CaptureState;

    return-void
.end method

.method setLatestPreviewTimestamp(J)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "timestamp"
        }
    .end annotation

    .line 2240
    iput-wide p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestPreviewTimestamp:J

    return-void
.end method

.method public setMainPreviewCallback(Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1461
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1462
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewImageReader:Landroid/media/ImageReader;

    .line 1463
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1466
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setMainPreviewCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1467
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1463
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public setMultiPictureCallback(Lcom/samsung/android/camera/core2/CamDevice$MultiPictureCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1427
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1428
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 1429
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1432
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setMultiPictureCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1433
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMultiPictureCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1429
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public setParameters(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "parameters"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    :try_start_0
    const-string v0, "parameters"

    .line 1531
    invoke-static {p1, v0}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_25

    .line 1535
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1537
    :try_start_8
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    const-string v2, "cameraDevice"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/ConditionChecker;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_f} :catch_1a
    .catchall {:try_start_8 .. :try_end_f} :catchall_18

    .line 1541
    :try_start_f
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-interface {v1, p0, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->setParameters(Landroid/hardware/camera2/CameraDevice;Ljava/lang/String;)V

    .line 1542
    monitor-exit v0

    return-void

    :catchall_18
    move-exception p0

    goto :goto_23

    :catch_1a
    move-exception p0

    .line 1539
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v1, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1

    .line 1542
    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_f .. :try_end_24} :catchall_18

    throw p0

    :catch_25
    move-exception p0

    .line 1533
    new-instance p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object v0, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->ILLEGAL_ARGUMENT:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    invoke-direct {p1, v0, p0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public setPictureCallback(Lcom/samsung/android/camera/core2/CamDevice$PictureCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1410
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1411
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 1412
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1415
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setPictureCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1416
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1412
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public setPictureDepthCallback(Lcom/samsung/android/camera/core2/CamDevice$PictureDepthCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1444
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1445
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 1446
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1449
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setPictureDepthCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1450
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPictureDepthCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1446
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public setPreviewDepthCallback(Lcom/samsung/android/camera/core2/CamDevice$PreviewDepthCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1495
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1496
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthImageReader:Landroid/media/ImageReader;

    .line 1497
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1500
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setPreviewDepthCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1501
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1497
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method setRepeatingState(Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "repeatingState"
        }
    .end annotation

    .line 1262
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1263
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setRepeatingState - repeatingState "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1264
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 1265
    monitor-exit v0

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw p0
.end method

.method public setSubPreviewCallback(Lcom/samsung/android/camera/core2/CamDevice$PreviewCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1478
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1479
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewImageReader:Landroid/media/ImageReader;

    .line 1480
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1483
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setSubPreviewCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1484
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1480
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public setThumbnailCallback(Lcom/samsung/android/camera/core2/CamDevice$ThumbnailCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .line 1512
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1513
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 1514
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_26

    if-eqz v1, :cond_25

    if-eqz p1, :cond_25

    .line 1517
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setThumbnailCallback(%s)"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1518
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mThumbnailCbMappingTable:Ljava/util/Map;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-void

    :catchall_26
    move-exception p0

    .line 1514
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method public setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "key",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1963
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_2e

    .line 1967
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1968
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "setTrigger %s : %s - sequenceId : %d"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    invoke-static {p2}, Lcom/samsung/android/camera/core2/util/StringUtils;->deepToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->setTrigger(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1969
    monitor-exit v0

    return-void

    :catchall_2b
    move-exception p0

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_2b

    throw p0

    .line 1964
    :cond_2e
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "setTrigger isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public startBurstPicRecordRepeating(Ljava/util/List;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)I
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "requestOptionsList",
            "recordStateCallback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;",
            ">;",
            "Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1620
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_65

    .line 1624
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1625
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "startBurstPicRecordRepeating E - requestOptionsList size %d"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v1, v2, v4}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1626
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    move v2, v6

    :goto_22
    if-ge v2, v1, :cond_3f

    .line 1628
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    .line 1629
    iget-object v5, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v7, "    startBurstPicRecordRepeating - requestOptionsList(%d) - %s "

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v6

    aput-object v4, v8, v3

    invoke-static {v5, v7, v8}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_22

    .line 1632
    :cond_3f
    iput-object p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestRecordStateCallback:Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;

    .line 1633
    iget-object p2, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p2, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->startBurstPicRecordRepeating(Ljava/util/List;)I

    move-result p1

    .line 1635
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startBurstPicRecordRepeating X - sequenceId "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1636
    monitor-exit v0

    return p1

    :catchall_62
    move-exception p0

    .line 1637
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_7 .. :try_end_64} :catchall_62

    throw p0

    .line 1621
    :cond_65
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "startBurstPicRecordRepeating isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public startBurstPictureRepeating(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptions"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1596
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_3b

    .line 1600
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1601
    :try_start_7
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "startBurstPictureRepeating E - requestOptions %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1603
    iput-object p1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mLatestBurstRequestOptions:Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    .line 1604
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {v1, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->startBurstPictureRepeating(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I

    move-result p1

    .line 1606
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startBurstPictureRepeating X - sequenceId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1607
    monitor-exit v0

    return p1

    :catchall_38
    move-exception p0

    .line 1608
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_7 .. :try_end_3a} :catchall_38

    throw p0

    .line 1597
    :cond_3b
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo v0, "startBurstPictureRepeating isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public startHighSpeedPreviewRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camDeviceRepeatingRequestCnt",
            "previewStateCallback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1649
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v1

    if-ne v0, v1, :cond_35

    .line 1652
    iget-boolean v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mIsSupportArCore:Z

    if-nez v0, :cond_2a

    .line 1656
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewCbRequestCnt:I

    .line 1657
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubCHSPreviewCbRequestCnt:I

    .line 1658
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewRequestCnt:I

    .line 1659
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSPreviewExtraRequestCnt:I

    const/4 v0, 0x1

    .line 1661
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startPreviewRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;Z)I

    move-result p0

    return p0

    .line 1653
    :cond_2a
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->UNSUPPORTED_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "startHighSpeedPreviewRepeating isn\'t supported in ArCoreCamDevice"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0

    .line 1650
    :cond_35
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "sessionMode is not highSpeed"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public startHighSpeedRecordRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camDeviceRepeatingRequestCnt",
            "recordStateCallback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1673
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getFirstRecordRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSRecordRequestCnt:I

    .line 1674
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewRequestCnt:I

    .line 1675
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainCHSPreviewCbRequestCnt:I

    .line 1676
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubCHSPreviewCbRequestCnt:I

    .line 1677
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCHSPreviewExtraRequestCnt:I

    const/4 v0, 0x1

    .line 1679
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startRecordRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;Z)I

    move-result p0

    return p0
.end method

.method public startPreviewRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camDeviceRepeatingRequestCnt",
            "previewStateCallback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1710
    sget-object v0, Lcom/samsung/android/camera/core2/CamDevice$SessionMode;->HIGH_SPEED:Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getSessionMode()Lcom/samsung/android/camera/core2/CamDevice$SessionMode;

    move-result-object v1

    if-eq v0, v1, :cond_32

    .line 1714
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    .line 1715
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewCbRequestCnt:I

    .line 1716
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    .line 1717
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewDepthRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewDepthRequestCnt:I

    .line 1718
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getArCoreRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mArCoreRequestCnt:I

    .line 1719
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraRequestCnt:I

    const/4 v0, 0x0

    .line 1721
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startPreviewRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$PreviewStateCallback;Z)I

    move-result p0

    return p0

    .line 1711
    :cond_32
    new-instance p0, Lcom/samsung/android/camera/core2/exception/CamDeviceException;

    sget-object p1, Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;->INVALID_OPERATION:Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;

    const-string/jumbo p2, "sessionMode is highSpeed"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/camera/core2/exception/CamDeviceException;-><init>(Lcom/samsung/android/camera/core2/exception/CamDeviceException$Type;Ljava/lang/String;)V

    throw p0
.end method

.method public startRecordRepeating(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "camDeviceRepeatingRequestCnt",
            "recordStateCallback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1937
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getFirstRecordRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mFirstRecordRequestCnt:I

    .line 1938
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSecondRecordRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSecondRecordRequestCnt:I

    .line 1939
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewRequestCnt:I

    .line 1940
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getMainPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mMainPreviewCbRequestCnt:I

    .line 1941
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getSubPreviewCbRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mSubPreviewCbRequestCnt:I

    .line 1942
    invoke-virtual {p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;->getPreviewExtraRequestCnt()I

    move-result v0

    iput v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mPreviewExtraRequestCnt:I

    const/4 v0, 0x0

    .line 1944
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->startRecordRepeatingInternal(Lcom/samsung/android/camera/core2/CamDeviceRepeatingRequestCnt;Lcom/samsung/android/camera/core2/CamDevice$RecordStateCallback;Z)I

    move-result p0

    return p0
.end method

.method public stopBurstPicRecordRepeating()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1995
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1996
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->stopBurstPicRecordRepeating()I

    move-result v1

    .line 1997
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "stopBurstPicRecordRepeating - sequenceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1998
    monitor-exit v0

    return v1

    :catchall_24
    move-exception p0

    .line 1999
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_24

    throw p0
.end method

.method public stopBurstPictureRepeating()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 1980
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1981
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {v1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->stopBurstPictureRepeating()I

    move-result v1

    .line 1982
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "stopBurstPictureRepeating - sequenceId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 1983
    monitor-exit v0

    return v1

    :catchall_24
    move-exception p0

    .line 1984
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_24

    throw p0
.end method

.method public stopRepeating()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2010
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2011
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "stopRepeating"

    invoke-static {v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;)V

    .line 2012
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {p0}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->stopRepeating()V

    .line 2013
    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw p0
.end method

.method public takeMultiPicture(Ljava/util/List;)I
    .registers 12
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
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2025
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2026
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "takeMultiPicture - requestOptionsList size %d"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v1, v2, v4}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2027
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    move v2, v6

    :goto_1e
    if-ge v2, v1, :cond_3b

    .line 2029
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;

    .line 2030
    iget-object v5, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string v7, "    takeMultiPicture - requestOptionsList(%d) - %s "

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v6

    aput-object v4, v8, v3

    invoke-static {v5, v7, v8}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1e

    .line 2033
    :cond_3b
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    invoke-interface {v1, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->takeMultiPicture(Ljava/util/List;)I

    move-result p1

    .line 2034
    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v1, "takeMultiPicture - sequenceId %d"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {p0, v1, v2}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2036
    monitor-exit v0

    return p1

    :catchall_53
    move-exception p0

    .line 2037
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_3 .. :try_end_55} :catchall_53

    throw p0
.end method

.method public takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requestOptions"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/samsung/android/camera/core2/exception/CamDeviceException;,
            Lcom/samsung/android/camera/core2/exception/CamAccessException;
        }
    .end annotation

    .line 2049
    iget-object v0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2050
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->TAG:Lcom/samsung/android/camera/core2/util/CLog$Tag;

    const-string/jumbo v2, "takePicture - requestOptions %s sequenceId %d"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mRepeatingState:Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;

    .line 2051
    invoke-interface {p0, p1}, Lcom/samsung/android/camera/core2/CamDeviceRepeatingState;->takePicture(Lcom/samsung/android/camera/core2/CamDeviceRequestOptions;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v3, v4

    .line 2050
    invoke-static {v1, v2, v3}, Lcom/samsung/android/camera/core2/util/CLog;->i(Lcom/samsung/android/camera/core2/util/CLog$Tag;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2052
    monitor-exit v0

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 2073
    sget-object v0, Ljava/util/Locale;->UK:Ljava/util/Locale;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    .line 2074
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-object p0, p0, Lcom/samsung/android/camera/core2/device/CamDeviceImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x3

    aput-object p0, v1, v2

    const-string p0, "%s(%s) - id(%s) - CameraDevice(%s)"

    .line 2073
    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
