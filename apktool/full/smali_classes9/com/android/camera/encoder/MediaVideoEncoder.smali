.class public Lcom/android/camera/encoder/MediaVideoEncoder;
.super Lcom/android/camera/encoder/MediaEncoder;
.source "MediaVideoEncoder.java"


# static fields
.field private static final BPP:F = 0.25f

.field private static final DEBUG:Z = true

.field private static final FRAME_RATE:I = 0x19

.field private static final MIME_TYPE:Ljava/lang/String; = "video/avc"

.field private static final TAG:Ljava/lang/String; = "MOTOCAM__MediaVideoEncoder"

.field protected static recognizedFormats:[I


# instance fields
.field private final mHeight:I

.field private mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

.field private mSurface:Landroid/view/Surface;

.field private final mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x7f000789

    .line 183
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/encoder/MediaVideoEncoder;->recognizedFormats:[I

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/encoder/MediaMuxerWrapper;Lcom/android/camera/encoder/MediaEncoder$MediaEncoderListener;II)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/camera/encoder/MediaEncoder;-><init>(Lcom/android/camera/encoder/MediaMuxerWrapper;Lcom/android/camera/encoder/MediaEncoder$MediaEncoderListener;)V

    const-string p1, "MediaVideoEncoder: "

    const-string p2, "MOTOCAM__MediaVideoEncoder"

    .line 31
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    iput p3, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mWidth:I

    .line 33
    iput p4, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mHeight:I

    .line 34
    invoke-static {p2}, Lcom/android/camera/encoder/utils/RenderHandler;->createHandler(Ljava/lang/String;)Lcom/android/camera/encoder/utils/RenderHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    return-void
.end method

.method private calcBitRate()I
    .locals 2

    .line 114
    iget v0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mWidth:I

    int-to-float v0, v0

    const/high16 v1, 0x40c80000    # 6.25f

    mul-float/2addr v0, v1

    iget p0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mHeight:I

    int-to-float p0, p0

    mul-float/2addr v0, p0

    float-to-int p0, v0

    int-to-float v0, p0

    const/high16 v1, 0x44800000    # 1024.0f

    div-float/2addr v0, v1

    div-float/2addr v0, v1

    .line 115
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "bitrate=%5.2f[Mbps]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "MOTOCAM__MediaVideoEncoder"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private static final isRecognizedViewoFormat(I)Z
    .locals 4

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isRecognizedViewoFormat:colorFormat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MOTOCAM__MediaVideoEncoder"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    sget-object v0, Lcom/android/camera/encoder/MediaVideoEncoder;->recognizedFormats:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v0, v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_2

    .line 195
    sget-object v3, Lcom/android/camera/encoder/MediaVideoEncoder;->recognizedFormats:[I

    aget v3, v3, v2

    if-ne v3, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return v1
.end method

.method protected static final selectColorFormat(Landroid/media/MediaCodecInfo;Ljava/lang/String;)I
    .locals 6

    const-string v0, "selectColorFormat: "

    const-string v1, "MOTOCAM__MediaVideoEncoder"

    .line 155
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x5

    .line 159
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/Thread;->setPriority(I)V

    .line 160
    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setPriority(I)V

    const/4 v0, 0x0

    move v3, v0

    .line 165
    :goto_0
    iget-object v4, v2, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v5, v4

    if-ge v3, v5, :cond_1

    .line 166
    aget v4, v4, v3

    .line 167
    invoke-static {v4}, Lcom/android/camera/encoder/MediaVideoEncoder;->isRecognizedViewoFormat(I)Z

    move-result v5

    if-eqz v5, :cond_0

    move v0, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v0, :cond_2

    .line 174
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "couldn\'t find a good color format for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " / "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v0

    :catchall_0
    move-exception p0

    .line 162
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setPriority(I)V

    .line 163
    throw p0
.end method

.method protected static final selectVideoCodec(Ljava/lang/String;)Landroid/media/MediaCodecInfo;
    .locals 9

    const-string v0, "selectVideoCodec:"

    const-string v1, "MOTOCAM__MediaVideoEncoder"

    .line 125
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    .line 130
    invoke-static {v3}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v4

    .line 132
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_2

    .line 136
    :cond_0
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v5

    move v6, v2

    .line 137
    :goto_1
    array-length v7, v5

    if-ge v6, v7, :cond_2

    .line 138
    aget-object v7, v5, v6

    invoke-virtual {v7, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 139
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "codec:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ",MIME="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v5, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-static {v4, p0}, Lcom/android/camera/encoder/MediaVideoEncoder;->selectColorFormat(Landroid/media/MediaCodecInfo;Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public frameAvailableSoon()Z
    .locals 2

    .line 54
    invoke-super {p0}, Lcom/android/camera/encoder/MediaEncoder;->frameAvailableSoon()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object p0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/camera/encoder/utils/RenderHandler;->draw([F)V

    :cond_0
    return v0
.end method

.method public frameAvailableSoon([F)Z
    .locals 1

    .line 39
    invoke-super {p0}, Lcom/android/camera/encoder/MediaEncoder;->frameAvailableSoon()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    iget-object p0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    invoke-virtual {p0, p1}, Lcom/android/camera/encoder/utils/RenderHandler;->draw([F)V

    :cond_0
    return v0
.end method

.method public frameAvailableSoon([F[F)Z
    .locals 1

    .line 46
    invoke-super {p0}, Lcom/android/camera/encoder/MediaEncoder;->frameAvailableSoon()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    iget-object p0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/encoder/utils/RenderHandler;->draw([F[F)V

    :cond_0
    return v0
.end method

.method protected prepare()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "prepare: "

    const-string v1, "MOTOCAM__MediaVideoEncoder"

    .line 61
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    .line 62
    iput v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mTrackIndex:I

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mIsEOS:Z

    iput-boolean v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mMuxerStarted:Z

    const-string v0, "video/avc"

    .line 65
    invoke-static {v0}, Lcom/android/camera/encoder/MediaVideoEncoder;->selectVideoCodec(Ljava/lang/String;)Landroid/media/MediaCodecInfo;

    move-result-object v2

    if-nez v2, :cond_0

    const-string p0, "Unable to find an appropriate codec for video/avc"

    .line 67
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 70
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "selected codec: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget v2, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mWidth:I

    iget v3, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mHeight:I

    invoke-static {v0, v2, v3}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "color-format"

    const v4, 0x7f000789

    .line 73
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "bitrate"

    .line 74
    invoke-direct {p0}, Lcom/android/camera/encoder/MediaVideoEncoder;->calcBitRate()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "frame-rate"

    const/16 v4, 0x19

    .line 75
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "i-frame-interval"

    const/4 v4, 0x1

    .line 76
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 77
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "format: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-static {v0}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v3, 0x0

    .line 80
    invoke-virtual {v0, v2, v3, v3, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 83
    iget-object v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mSurface:Landroid/view/Surface;

    .line 84
    iget-object v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    const-string v0, "prepare finishing"

    .line 85
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    iget-object v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mListener:Lcom/android/camera/encoder/MediaEncoder$MediaEncoderListener;

    if-eqz v0, :cond_1

    .line 88
    :try_start_0
    invoke-interface {v0, p0}, Lcom/android/camera/encoder/MediaEncoder$MediaEncoderListener;->onPrepared(Lcom/android/camera/encoder/MediaEncoder;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "prepare:"

    .line 90
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method protected release()V
    .locals 2

    const-string v0, "MOTOCAM__MediaVideoEncoder"

    const-string v1, "release:"

    .line 101
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object v0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mSurface:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 104
    iput-object v1, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mSurface:Landroid/view/Surface;

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    if-eqz v0, :cond_1

    .line 107
    invoke-virtual {v0}, Lcom/android/camera/encoder/utils/RenderHandler;->release()V

    .line 108
    iput-object v1, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    .line 110
    :cond_1
    invoke-super {p0}, Lcom/android/camera/encoder/MediaEncoder;->release()V

    return-void
.end method

.method public setEglContext(Landroid/opengl/EGLContext;I)V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mRenderHandler:Lcom/android/camera/encoder/utils/RenderHandler;

    iget-object p0, p0, Lcom/android/camera/encoder/MediaVideoEncoder;->mSurface:Landroid/view/Surface;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p0, v1}, Lcom/android/camera/encoder/utils/RenderHandler;->setEglContext(Landroid/opengl/EGLContext;ILjava/lang/Object;Z)V

    return-void
.end method

.method protected signalEndOfInputStream()V
    .locals 2

    const-string v0, "MOTOCAM__MediaVideoEncoder"

    const-string v1, "sending EOS to encoder"

    .line 204
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    const/4 v0, 0x1

    .line 206
    iput-boolean v0, p0, Lcom/android/camera/encoder/MediaEncoder;->mIsEOS:Z

    return-void
.end method
