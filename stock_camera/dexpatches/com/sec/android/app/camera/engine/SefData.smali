.class Lcom/sec/android/app/camera/engine/SefData;
.super Ljava/lang/Object;
.source "SefData.java"

# interfaces
.implements Lcom/sec/android/app/camera/interfaces/Engine$SefDataHolder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/camera/engine/SefData$SefInfo;
    }
.end annotation


# instance fields
.field private final mSefInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/engine/SefData$SefInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    return-void
.end method

.method private addData(Ljava/nio/ByteBuffer;Ljava/util/List;)Ljava/nio/ByteBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "byteBuffer",
            "sefInfoList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "Ljava/util/List<",
            "Lcom/sec/android/app/camera/engine/SefData$SefInfo;",
            ">;)",
            "Ljava/nio/ByteBuffer;"
        }
    .end annotation

    .line 116
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sec/android/app/camera/engine/SefData$SefInfo;

    .line 117
    iget-object v0, p2, Lcom/sec/android/app/camera/engine/SefData$SefInfo;->keyName:Ljava/lang/String;

    iget-object v1, p2, Lcom/sec/android/app/camera/engine/SefData$SefInfo;->data:[B

    iget p2, p2, Lcom/sec/android/app/camera/engine/SefData$SefInfo;->dataType:I

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, p2, v2}, Lcom/samsung/android/media/SemExtendedFormat;->addData(Ljava/nio/ByteBuffer;Ljava/lang/String;[BII)J

    goto :goto_4

    .line 119
    :cond_1b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    return-object p0
.end method


# virtual methods
.method public add(Ljava/lang/String;[BI)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "keyName",
            "data",
            "dataType"
        }
    .end annotation

    .line 47
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    new-instance v0, Lcom/sec/android/app/camera/engine/SefData$SefInfo;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/android/app/camera/engine/SefData$SefInfo;-><init>(Ljava/lang/String;[BI)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method addBurstShotInfo(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "groupId"
        }
    .end annotation

    .line 56
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    new-instance v0, Lcom/sec/android/app/camera/engine/SefData$SefInfo;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v1, "Burst_Shot_Info"

    const/16 v2, 0x9e0

    invoke-direct {v0, v1, p1, v2}, Lcom/sec/android/app/camera/engine/SefData$SefInfo;-><init>(Ljava/lang/String;[BI)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method addMobileCountryCodeInfo(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 66
    invoke-static {p1}, Lcom/sec/android/app/camera/util/Util;->getMcc(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 68
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    new-instance v0, Lcom/sec/android/app/camera/engine/SefData$SefInfo;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/16 v1, 0xaa1

    const-string v2, "MCC_Data"

    invoke-direct {v0, v2, p1, v1}, Lcom/sec/android/app/camera/engine/SefData$SefInfo;-><init>(Ljava/lang/String;[BI)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1c
    return-void
.end method

.method addUTCInfo(J)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dateTaken"
        }
    .end annotation

    .line 79
    iget-object p0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    new-instance v0, Lcom/sec/android/app/camera/engine/SefData$SefInfo;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string p2, "Image_UTC_Data"

    const/16 v1, 0xa01

    invoke-direct {v0, p2, p1, v1}, Lcom/sec/android/app/camera/engine/SefData$SefInfo;-><init>(Ljava/lang/String;[BI)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method insertSefToPictureBuffer(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .registers 13

    # aosp-port: Samsung SEF metadata needs SemExtendedFormat (not in AOSP).
    # Return the JPEG untouched.
    return-object p1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "byteBuffer"
        }
    .end annotation

    .line 90
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    int-to-long v1, v0

    .line 91
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_e

    return-object p1

    .line 98
    :cond_e
    iget-object v0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v4, 0x0

    move-wide v6, v4

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/android/app/camera/engine/SefData$SefInfo;

    .line 99
    iget-object v9, v8, Lcom/sec/android/app/camera/engine/SefData$SefInfo;->data:[B

    array-length v9, v9

    int-to-long v9, v9

    add-long/2addr v4, v9

    .line 100
    iget-object v8, v8, Lcom/sec/android/app/camera/engine/SefData$SefInfo;->keyName:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v6, v8

    goto :goto_17

    .line 103
    :cond_31
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 104
    invoke-static/range {v1 .. v7}, Lcom/samsung/android/media/SemExtendedFormat;->getRequiredBufferSize(JIJJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 105
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v0, p0, Lcom/sec/android/app/camera/engine/SefData;->mSefInfoList:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/sec/android/app/camera/engine/SefData;->addData(Ljava/nio/ByteBuffer;Ljava/util/List;)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method
