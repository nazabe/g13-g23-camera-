.class public Lcom/android/camera/encoder/MediaMuxerWrapper;
.super Ljava/lang/Object;
.source "MediaMuxerWrapper.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final DIR_NAME:Ljava/lang/String; = "SenseMeEffects"

.field private static final TAG:Ljava/lang/String; = "MOTOCAM_MediaMuxerWrapper"

.field private static final mDateTimeFormat:Ljava/text/SimpleDateFormat;


# instance fields
.field private mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

.field private mEncoderCount:I

.field private mIsStarted:Z

.field private final mMediaMuxer:Landroid/media/MediaMuxer;

.field private mOutputPath:Ljava/lang/String;

.field private mStatredCount:I

.field private mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "\'VID\'_yyyyMMdd_HHmmss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mDateTimeFormat:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ".mp4"

    if-eqz v0, :cond_0

    move-object p1, v1

    .line 38
    :cond_0
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mOutputPath:Ljava/lang/String;

    const-string v0, "MOTOCAM_MediaMuxerWrapper"

    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "create MediaMuxerWrapper mOutputPath = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mOutputPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 41
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/android/camera/encoder/MediaMuxerWrapper;->getCaptureFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mOutputPath:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    :cond_1
    new-instance p1, Landroid/media/MediaMuxer;

    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mOutputPath:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mMediaMuxer:Landroid/media/MediaMuxer;

    const/16 v0, 0xb4

    .line 46
    invoke-virtual {p1, v0}, Landroid/media/MediaMuxer;->setOrientationHint(I)V

    .line 47
    iput v1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mStatredCount:I

    iput v1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mEncoderCount:I

    .line 48
    iput-boolean v1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mIsStarted:Z

    return-void

    .line 43
    :catch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "This app has no permission of writing external storage"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final getCaptureFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 165
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "SenseMeEffects"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 166
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "path="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "MOTOCAM_MediaMuxerWrapper"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 168
    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 169
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/camera/encoder/MediaMuxerWrapper;->getDateTimeString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static final getDateTimeString()Ljava/lang/String;
    .locals 2

    .line 179
    new-instance v0, Ljava/util/GregorianCalendar;

    invoke-direct {v0}, Ljava/util/GregorianCalendar;-><init>()V

    .line 180
    sget-object v1, Lcom/android/camera/encoder/MediaMuxerWrapper;->mDateTimeFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method addEncoder(Lcom/android/camera/encoder/MediaEncoder;)V
    .locals 3

    .line 89
    instance-of v0, p1, Lcom/android/camera/encoder/MediaVideoEncoder;

    const-string v1, "Video encoder already added."

    if-eqz v0, :cond_1

    .line 90
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-nez v0, :cond_0

    .line 92
    iput-object p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    goto :goto_0

    .line 91
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 93
    :cond_1
    instance-of v0, p1, Lcom/android/camera/encoder/MediaAudioEncoder;

    if-eqz v0, :cond_5

    .line 94
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-nez v0, :cond_4

    .line 96
    iput-object p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    .line 99
    :goto_0
    iget-object p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    move p1, v0

    goto :goto_1

    :cond_2
    move p1, v1

    :goto_1
    iget-object v2, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mEncoderCount:I

    return-void

    .line 95
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 98
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "unsupported encoder"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method declared-synchronized addTrack(Landroid/media/MediaFormat;)I
    .locals 1

    monitor-enter p0

    .line 138
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mIsStarted:Z

    if-nez v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mMediaMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    monitor-exit p0

    return p1

    .line 139
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "muxer already started"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 0

    .line 184
    iget-object p0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mOutputPath:Ljava/lang/String;

    return-object p0
.end method

.method public getOutputPath()Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mOutputPath:Ljava/lang/String;

    return-object p0
.end method

.method public declared-synchronized isStarted()Z
    .locals 1

    monitor-enter p0

    .line 79
    :try_start_0
    iget-boolean v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mIsStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public prepare()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lcom/android/camera/encoder/MediaEncoder;->prepare()V

    .line 58
    :cond_0
    iget-object p0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz p0, :cond_1

    .line 59
    invoke-virtual {p0}, Lcom/android/camera/encoder/MediaEncoder;->prepare()V

    :cond_1
    return-void
.end method

.method declared-synchronized start()Z
    .locals 3

    monitor-enter p0

    .line 108
    :try_start_0
    iget v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mStatredCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mStatredCount:I

    .line 109
    iget v2, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mEncoderCount:I

    if-lez v2, :cond_0

    if-ne v0, v2, :cond_0

    .line 110
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mMediaMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->start()V

    .line 111
    iput-boolean v1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mIsStarted:Z

    .line 112
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 115
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mIsStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public startRecording()V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0}, Lcom/android/camera/encoder/MediaEncoder;->startRecording()V

    .line 65
    :cond_0
    iget-object p0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz p0, :cond_1

    .line 66
    invoke-virtual {p0}, Lcom/android/camera/encoder/MediaEncoder;->startRecording()V

    :cond_1
    return-void
.end method

.method declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    .line 123
    :try_start_0
    iget v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mStatredCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mStatredCount:I

    .line 124
    iget v1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mEncoderCount:I

    if-lez v1, :cond_0

    if-gtz v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mMediaMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V

    .line 126
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mMediaMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V

    const/4 v0, 0x0

    .line 127
    iput-boolean v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mIsStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public stopRecording()V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {v0}, Lcom/android/camera/encoder/MediaEncoder;->stopRecording()V

    :cond_0
    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mVideoEncoder:Lcom/android/camera/encoder/MediaEncoder;

    .line 73
    iget-object v1, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    if-eqz v1, :cond_1

    .line 74
    invoke-virtual {v1}, Lcom/android/camera/encoder/MediaEncoder;->stopRecording()V

    .line 75
    :cond_1
    iput-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mAudioEncoder:Lcom/android/camera/encoder/MediaEncoder;

    return-void
.end method

.method declared-synchronized writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    monitor-enter p0

    .line 152
    :try_start_0
    iget v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mStatredCount:I

    if-lez v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/android/camera/encoder/MediaMuxerWrapper;->mMediaMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
