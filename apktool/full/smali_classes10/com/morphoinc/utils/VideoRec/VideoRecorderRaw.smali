.class public Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;
.super Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;
.source "VideoRecorderRaw.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;,
        Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener2;,
        Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener;,
        Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;
    }
.end annotation


# instance fields
.field private mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

.field private mEncodeRunnable:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;

.field private final mFrameDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;",
            ">;"
        }
    .end annotation
.end field

.field private final sAttachExit:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

.field private final startTimeUs:J


# direct methods
.method public constructor <init>(IIIFLjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "bitrate",
            "frame_rate",
            "output_path"
        }
    .end annotation

    const-string v5, ""

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 54
    invoke-direct/range {v0 .. v6}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;-><init>(IIIFLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(IIIFLjava/lang/String;Ljava/lang/String;)V
    .locals 8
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
            "width",
            "height",
            "bitrate",
            "frame_rate",
            "image_format",
            "output_path"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 58
    invoke-direct/range {v0 .. v7}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;-><init>(IIIFLjava/lang/String;Ljava/lang/String;Ljava/io/FileDescriptor;)V

    return-void
.end method

.method public constructor <init>(IIIFLjava/lang/String;Ljava/lang/String;Ljava/io/FileDescriptor;)V
    .locals 8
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
            "width",
            "height",
            "bitrate",
            "frame_rate",
            "image_format",
            "output_path",
            "fd"
        }
    .end annotation

    const/high16 v4, 0x41f00000    # 30.0f

    const-string v0, "YUV"

    .line 62
    invoke-virtual {p5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_0

    const p4, 0x7f420888

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3, p4}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->getColorFormat(IIIF)I

    move-result p4

    :goto_0
    move v5, p4

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;-><init>(IIIFILjava/lang/String;Ljava/io/FileDescriptor;)V

    const/4 p1, 0x0

    .line 21
    iput-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    .line 23
    new-instance p2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object p2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mFrameDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 24
    new-instance p2, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    const-wide/16 p3, -0x1

    invoke-direct {p2, p0, p1, p3, p4}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;-><init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;[BJ)V

    iput-object p2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->sAttachExit:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    .line 63
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    const-wide/16 p3, 0x3e8

    div-long/2addr p1, p3

    iput-wide p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->startTimeUs:J

    return-void
.end method

.method static synthetic access$100(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->takeFrameDataQueue()Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->sAttachExit:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    return-object p0
.end method

.method static synthetic access$500(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->initFrameDataQueue()V

    return-void
.end method

.method private addFrameDataQueue(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frameData"
        }
    .end annotation

    .line 205
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mFrameDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method private static getColorFormat(IIIF)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "bitrate",
            "frame_rate"
        }
    .end annotation

    const-string v0, "video/avc"

    .line 133
    invoke-static {v0, p0, p1}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object p0

    const-string p1, "bitrate"

    .line 134
    invoke-virtual {p0, p1, p2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p1, "frame-rate"

    .line 135
    invoke-virtual {p0, p1, p3}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    const-string p1, "i-frame-interval"

    const/4 p2, 0x1

    .line 136
    invoke-virtual {p0, p1, p2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 140
    :try_start_0
    invoke-static {v0}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object p3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 142
    invoke-virtual {p3}, Ljava/io/IOException;->printStackTrace()V

    move-object p3, p1

    :goto_0
    const/16 v0, 0x27

    const v1, 0x7f000100

    const/16 v2, 0x15

    const v3, 0x7fa30c00

    .line 145
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const-string v1, "color-format"

    if-eqz p3, :cond_0

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    .line 153
    aget v3, v0, v2

    invoke-virtual {p0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 155
    :try_start_1
    invoke-virtual {p3, p0, p1, p1, p2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 160
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "format: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "VideoRecorderRaw"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-virtual {p3}, Landroid/media/MediaCodec;->stop()V

    .line 170
    invoke-virtual {p3}, Landroid/media/MediaCodec;->release()V

    goto :goto_2

    :catch_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 175
    :cond_0
    :goto_2
    invoke-virtual {p0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private initFrameDataQueue()V
    .locals 2

    .line 196
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mFrameDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 197
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mFrameDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 199
    invoke-static {v0, v1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->access$302(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;[B)[B

    goto :goto_0

    :cond_1
    return-void
.end method

.method private takeFrameDataQueue()Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 209
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mFrameDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    return-object p0
.end method


# virtual methods
.method public encodeFrame(Lcom/morphoinc/app/sdk/CaptureImage;JLcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener;)V
    .locals 10
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongCall"
        }
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "timestamp",
            "listener"
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v4

    if-ltz v4, :cond_0

    .line 99
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0, v4}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 101
    invoke-interface {p4, v0, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener;->onDraw(Ljava/nio/ByteBuffer;Lcom/morphoinc/app/sdk/CaptureImage;)I

    move-result v6

    .line 102
    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 103
    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    const/4 v9, 0x0

    move-wide v7, p2

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :cond_0
    const/4 p1, 0x0

    .line 105
    invoke-super {p0, p1}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->drainEncoder(Z)V

    return-void
.end method

.method public encodeFrame(Lcom/morphoinc/app/sdk/CaptureImage;Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "image",
            "listener"
        }
    .end annotation

    .line 109
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iget-wide v2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->startTimeUs:J

    sub-long/2addr v0, v2

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->encodeFrame(Lcom/morphoinc/app/sdk/CaptureImage;JLcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener;)V

    return-void
.end method

.method public encodeFrame([BJ)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "data",
            "timestamp"
        }
    .end annotation

    .line 82
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 83
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v4

    if-ltz v4, :cond_0

    .line 85
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0, v4}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 87
    array-length v6, p1

    .line 88
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 89
    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 90
    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    const/4 v9, 0x0

    move-wide v7, p2

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :cond_0
    const/4 p1, 0x0

    .line 92
    invoke-super {p0, p1}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->drainEncoder(Z)V

    return-void
.end method

.method public encodeFrameAsync(Lcom/morphoinc/app/sdk/CaptureImage;JLcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener2;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "timestamp",
            "listener"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 68
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    .line 69
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeRunnable:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;

    if-nez v0, :cond_0

    .line 70
    new-instance v0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;-><init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$1;)V

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeRunnable:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;

    .line 72
    :cond_0
    invoke-direct {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->initFrameDataQueue()V

    .line 73
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeRunnable:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 75
    :cond_1
    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    .line 76
    new-array v0, v0, [B

    .line 77
    invoke-interface {p4, v0, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener2;->onDraw([BLcom/morphoinc/app/sdk/CaptureImage;)V

    .line 78
    new-instance p1, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    invoke-direct {p1, p0, v0, p2, p3}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;-><init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;[BJ)V

    invoke-direct {p0, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->addFrameDataQueue(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)V

    return-void
.end method

.method public end()V
    .locals 5

    .line 114
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    .line 115
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->sAttachExit:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    invoke-direct {p0, v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->addFrameDataQueue(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)V

    .line 116
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    .line 120
    :try_start_0
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xc8

    invoke-interface {v1, v3, v4, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 122
    :catch_0
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 123
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 126
    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->mEncodeExecutor:Ljava/util/concurrent/ExecutorService;

    :cond_1
    const/4 v0, 0x1

    .line 128
    invoke-super {p0, v0}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->drainEncoder(Z)V

    .line 129
    invoke-super {p0}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->releaseEncoder()V

    return-void
.end method

.method public bridge synthetic getOutputFilePath()Ljava/lang/String;
    .locals 0

    .line 19
    invoke-super {p0}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->getOutputFilePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
