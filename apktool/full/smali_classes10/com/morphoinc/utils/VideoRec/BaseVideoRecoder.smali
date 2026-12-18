.class abstract Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;
.super Ljava/lang/Object;
.source "BaseVideoRecoder.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MORPHO"

.field private static final VERBOSE:Z = false


# instance fields
.field private mBitRate:I

.field private mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private mColorFormat:I

.field mEncoder:Landroid/media/MediaCodec;

.field private final mFileDescriptor:Ljava/io/FileDescriptor;

.field private final mFrameRate:F

.field private mHeight:I

.field private mMuxer:Landroid/media/MediaMuxer;

.field private mMuxerStarted:Z

.field private final mOutputPath:Ljava/lang/String;

.field mSurface:Landroid/view/Surface;

.field private mTrackIndex:I

.field private mWidth:I


# direct methods
.method constructor <init>(IIIFILjava/lang/String;)V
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
            "color_format",
            "output_path"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    .line 54
    invoke-direct/range {v0 .. v7}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;-><init>(IIIFILjava/lang/String;Ljava/io/FileDescriptor;)V

    return-void
.end method

.method constructor <init>(IIIFILjava/lang/String;Ljava/io/FileDescriptor;)V
    .locals 0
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
            "color_format",
            "output_path",
            "fd"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mWidth:I

    .line 44
    iput p2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mHeight:I

    .line 45
    iput p3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBitRate:I

    .line 46
    iput p4, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mFrameRate:F

    .line 47
    iput p5, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mColorFormat:I

    .line 48
    iput-object p6, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mOutputPath:Ljava/lang/String;

    .line 49
    iput-object p7, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mFileDescriptor:Ljava/io/FileDescriptor;

    .line 50
    invoke-direct {p0}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->prepareEncoder()V

    return-void
.end method

.method private prepareEncoder()V
    .locals 4

    .line 62
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    .line 64
    iget v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mWidth:I

    iget v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mHeight:I

    const-string v2, "video/avc"

    invoke-static {v2, v0, v1}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "color-format"

    .line 66
    iget v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mColorFormat:I

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "bitrate"

    .line 67
    iget v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBitRate:I

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "frame-rate"

    .line 68
    iget v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mFrameRate:F

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    const-string v1, "i-frame-interval"

    const/4 v3, 0x1

    .line 69
    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 73
    :try_start_0
    invoke-static {v2}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    .line 74
    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 75
    iget v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mColorFormat:I

    const v1, 0x7f000789

    if-ne v0, v1, :cond_0

    .line 76
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mSurface:Landroid/view/Surface;

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 84
    :try_start_1
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mFileDescriptor:Ljava/io/FileDescriptor;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 85
    new-instance v0, Landroid/media/MediaMuxer;

    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mFileDescriptor:Ljava/io/FileDescriptor;

    invoke-direct {v0, v2, v1}, Landroid/media/MediaMuxer;-><init>(Ljava/io/FileDescriptor;I)V

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    goto :goto_0

    .line 87
    :cond_1
    new-instance v0, Landroid/media/MediaMuxer;

    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mOutputPath:Ljava/lang/String;

    invoke-direct {v0, v2, v1}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    const/4 v0, -0x1

    .line 93
    iput v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mTrackIndex:I

    .line 94
    iput-boolean v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxerStarted:Z

    return-void

    :catch_0
    move-exception p0

    .line 90
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "MediaMuxer creation failed"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    .line 80
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Encoder creation failed"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method drainEncoder(Z)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "endOfStream"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 104
    iget v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mColorFormat:I

    const v2, 0x7f000789

    if-ne v1, v2, :cond_0

    .line 105
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    goto :goto_1

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v4

    if-ltz v4, :cond_1

    .line 110
    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x4

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 113
    :cond_1
    iget-object p1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v2, -0x1

    invoke-virtual {p1, v1, v2, v3}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    if-ltz p1, :cond_2

    .line 116
    :try_start_0
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 117
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 118
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 119
    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    iget v3, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mTrackIndex:I

    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual {v2, v3, v1, v4}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 120
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 122
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 125
    :goto_0
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 127
    :cond_2
    iget-object p1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget p1, p1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_0

    return-void

    .line 133
    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_4

    if-nez p1, :cond_3

    goto/16 :goto_3

    :cond_4
    const/4 v2, -0x3

    if-ne v1, v2, :cond_5

    goto :goto_1

    :cond_5
    const/4 v2, -0x2

    const-string v3, "MORPHO"

    if-ne v1, v2, :cond_7

    .line 145
    iget-boolean v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxerStarted:Z

    if-nez v1, :cond_6

    .line 148
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    .line 149
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "encoder output format changed: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2, v1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v1

    iput v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mTrackIndex:I

    .line 153
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1}, Landroid/media/MediaMuxer;->start()V

    const/4 v1, 0x1

    .line 154
    iput-boolean v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxerStarted:Z

    goto :goto_1

    .line 146
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "format changed twice"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    if-gez v1, :cond_8

    .line 156
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unexpected result from encoder.dequeueOutputBuffer: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 159
    :cond_8
    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 164
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v5, v4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_9

    .line 169
    iput v0, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 172
    :cond_9
    iget v5, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-eqz v5, :cond_b

    .line 173
    iget-boolean v5, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxerStarted:Z

    if-eqz v5, :cond_a

    .line 179
    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 180
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v5, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v5, v4

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 182
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    iget v5, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mTrackIndex:I

    iget-object v6, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual {v4, v5, v2, v6}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_2

    .line 174
    :cond_a
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "muxer hasn\'t started"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 186
    :cond_b
    :goto_2
    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 188
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_3

    if-nez p1, :cond_c

    const-string p0, "reached end of stream unexpectedly"

    .line 190
    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_3
    return-void

    .line 161
    :cond_d
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "encoderOutputBuffer "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " was null"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract end()V
.end method

.method public getOutputFilePath()Ljava/lang/String;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mOutputPath:Ljava/lang/String;

    return-object p0
.end method

.method releaseEncoder()V
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 204
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 205
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    .line 206
    iput-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mEncoder:Landroid/media/MediaCodec;

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    if-eqz v0, :cond_1

    .line 211
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V

    .line 212
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 214
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 216
    :goto_0
    iput-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mMuxer:Landroid/media/MediaMuxer;

    :cond_1
    return-void
.end method
