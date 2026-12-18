.class public Lcom/android/camera/soundrecorder/Recorder;
.super Ljava/lang/Object;
.source "Recorder.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;
    }
.end annotation


# static fields
.field public static final IDLE_STATE:I = 0x0

.field public static final INTERNAL_ERROR:I = 0x2

.field public static final IN_CALL_RECORD_ERROR:I = 0x3

.field public static final NO_ERROR:I = 0x0

.field public static final PLAYING_STATE:I = 0x2

.field public static final RECORDING_STATE:I = 0x1

.field public static final SDCARD_ACCESS_ERROR:I = 0x1

.field public static final UNSUPPORTED_FORMAT:I = 0x4


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;

.field public mChannels:I

.field mOnStateChangedListener:Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;

.field mPlayer:Landroid/media/MediaPlayer;

.field mRecorder:Landroid/media/MediaRecorder;

.field mSampleFile:Ljava/io/File;

.field mSampleLength:I

.field mSampleStart:J

.field mState:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    .line 48
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mChannels:I

    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mOnStateChangedListener:Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;

    const-wide/16 v2, 0x0

    .line 64
    iput-wide v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleStart:J

    .line 65
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    .line 66
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    .line 67
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 68
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 4

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    .line 48
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mChannels:I

    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mOnStateChangedListener:Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;

    const-wide/16 v2, 0x0

    .line 64
    iput-wide v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleStart:J

    .line 65
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    .line 66
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    .line 67
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 68
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    .line 73
    iput-object p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method private setError(I)V
    .locals 0

    .line 305
    iget-object p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mOnStateChangedListener:Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;

    if-eqz p0, :cond_0

    .line 306
    invoke-interface {p0, p1}, Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;->onError(I)V

    :cond_0
    return-void
.end method

.method private setState(I)V
    .locals 1

    .line 294
    iget v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    if-ne p1, v0, :cond_0

    return-void

    .line 296
    :cond_0
    iput p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    .line 297
    invoke-direct {p0, p1}, Lcom/android/camera/soundrecorder/Recorder;->signalStateChanged(I)V

    return-void
.end method

.method private signalStateChanged(I)V
    .locals 0

    .line 301
    iget-object p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mOnStateChangedListener:Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;

    if-eqz p0, :cond_0

    .line 302
    invoke-interface {p0, p1}, Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;->onStateChanged(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public SetChannelsCount(I)V
    .locals 0

    .line 51
    iput p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mChannels:I

    return-void
.end method

.method public clear()V
    .locals 1

    .line 138
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stop()V

    const/4 v0, 0x0

    .line 139
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    .line 141
    invoke-direct {p0, v0}, Lcom/android/camera/soundrecorder/Recorder;->signalStateChanged(I)V

    return-void
.end method

.method public delete()V
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stop()V

    .line 126
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    const/4 v0, 0x0

    .line 129
    iput-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    const/4 v0, 0x0

    .line 130
    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    .line 131
    invoke-direct {p0, v0}, Lcom/android/camera/soundrecorder/Recorder;->signalStateChanged(I)V

    return-void
.end method

.method public getMaxAmplitude()I
    .locals 2

    .line 80
    iget v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 82
    :cond_0
    iget-object p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p0}, Landroid/media/MediaRecorder;->getMaxAmplitude()I

    move-result p0

    return p0
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 291
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stop()V

    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 285
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stop()V

    const/4 p1, 0x1

    .line 286
    invoke-direct {p0, p1}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    return p1
.end method

.method public progress()I
    .locals 4

    .line 110
    iget v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 111
    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public restoreState(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "sample_path"

    .line 85
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "sample_length"

    const/4 v2, -0x1

    .line 88
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v2, :cond_1

    return-void

    .line 91
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 94
    :cond_2
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    if-eqz v0, :cond_3

    .line 95
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 97
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->delete()V

    .line 98
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    .line 99
    iput p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    const/4 p1, 0x0

    .line 101
    invoke-direct {p0, p1}, Lcom/android/camera/soundrecorder/Recorder;->signalStateChanged(I)V

    return-void
.end method

.method public sampleFile()Ljava/io/File;
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    return-object p0
.end method

.method public sampleLength()I
    .locals 0

    .line 115
    iget p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    return p0
.end method

.method public saveState(Landroid/os/Bundle;)V
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sample_path"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sample_length"

    .line 77
    iget p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setOnStateChangedListener(Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mOnStateChangedListener:Lcom/android/camera/soundrecorder/Recorder$OnStateChangedListener;

    return-void
.end method

.method public startPlayback()V
    .locals 4

    .line 250
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stop()V

    .line 251
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 253
    :try_start_0
    iget-object v3, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 255
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 256
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 257
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleStart:J

    .line 268
    invoke-direct {p0, v2}, Lcom/android/camera/soundrecorder/Recorder;->setState(I)V

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 263
    invoke-direct {p0, v0}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    .line 264
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    return-void

    .line 259
    :catch_1
    invoke-direct {p0, v2}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    .line 260
    iput-object v1, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    return-void
.end method

.method public startRecording(ILjava/lang/String;Landroid/content/Context;II)Ljava/lang/String;
    .locals 4

    .line 144
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stop()V

    .line 145
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 151
    invoke-static {}, Lcom/android/camera/Storage;->isSaveSDCard()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/android/camera/Storage;->getExternalDirectory()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 154
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/android/camera/Storage;->getPhoneDirectory()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 156
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :try_start_0
    const-string v3, "recording"

    .line 158
    invoke-static {v3, p2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 160
    :catch_0
    invoke-direct {p0, v1}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    return-object v2

    .line 164
    :cond_1
    :goto_1
    new-instance p2, Landroid/media/MediaRecorder;

    invoke-direct {p2}, Landroid/media/MediaRecorder;-><init>()V

    iput-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 165
    invoke-virtual {p2, p4}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 166
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    const/16 v0, 0x3e8

    invoke-virtual {p2, v0}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 168
    :cond_2
    iget p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mChannels:I

    if-lez p2, :cond_3

    .line 169
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, p2}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 172
    :cond_3
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p2, p1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    const/4 p1, 0x0

    .line 175
    :try_start_1
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p2, p5}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_3

    .line 188
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "(mSampleFile.getAbsolutePath())="

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p5, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    invoke-virtual {p5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p5, "Recorder"

    invoke-static {p5, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 191
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->requestAudioFocus()Z

    const/4 p2, 0x2

    .line 194
    :try_start_2
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "audiosourcetype "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p5, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    :try_start_3
    iget-object p4, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p4}, Landroid/media/MediaRecorder;->start()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    .line 227
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleStart:J

    .line 228
    invoke-direct {p0, v1}, Lcom/android/camera/soundrecorder/Recorder;->setState(I)V

    .line 229
    iget-object p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    if-eqz p0, :cond_4

    .line 230
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v2

    :catch_1
    const-string p4, "audio"

    .line 213
    invoke-virtual {p3, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/media/AudioManager;

    .line 214
    invoke-virtual {p3}, Landroid/media/AudioManager;->getMode()I

    move-result p4

    const/4 p5, 0x3

    if-eq p4, p2, :cond_6

    .line 215
    invoke-virtual {p3}, Landroid/media/AudioManager;->getMode()I

    move-result p3

    if-ne p3, p5, :cond_5

    goto :goto_2

    :cond_5
    move v1, p1

    :cond_6
    :goto_2
    if-eqz v1, :cond_7

    .line 217
    invoke-direct {p0, p5}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    goto :goto_3

    .line 219
    :cond_7
    invoke-direct {p0, p2}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    .line 221
    :goto_3
    iget-object p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->releaseAudioFocus()V

    .line 222
    iget-object p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->reset()V

    .line 223
    iget-object p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->release()V

    .line 224
    iput-object v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    return-object v2

    .line 196
    :catch_2
    invoke-direct {p0, p2}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    .line 197
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->releaseAudioFocus()V

    .line 198
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p2}, Landroid/media/MediaRecorder;->reset()V

    .line 199
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p2}, Landroid/media/MediaRecorder;->release()V

    .line 200
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    if-eqz p2, :cond_8

    .line 201
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 202
    :cond_8
    iput-object v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    .line 203
    iput p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    .line 204
    iput-object v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    return-object v2

    :catch_3
    const/4 p2, 0x4

    .line 177
    invoke-direct {p0, p2}, Lcom/android/camera/soundrecorder/Recorder;->setError(I)V

    .line 178
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p2}, Landroid/media/MediaRecorder;->reset()V

    .line 179
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p2}, Landroid/media/MediaRecorder;->release()V

    .line 180
    iget-object p2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    if-eqz p2, :cond_9

    .line 181
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 182
    :cond_9
    iput-object v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleFile:Ljava/io/File;

    .line 183
    iput p1, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    .line 184
    iput-object v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    return-object v2
.end method

.method public state()I
    .locals 0

    .line 107
    iget p0, p0, Lcom/android/camera/soundrecorder/Recorder;->mState:I

    return p0
.end method

.method public stop()V
    .locals 0

    .line 280
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stopRecording()V

    .line 281
    invoke-virtual {p0}, Lcom/android/camera/soundrecorder/Recorder;->stopPlayback()V

    return-void
.end method

.method public stopPlayback()V
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 274
    :cond_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 275
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 276
    iput-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    .line 277
    invoke-direct {p0, v0}, Lcom/android/camera/soundrecorder/Recorder;->setState(I)V

    return-void
.end method

.method public stopRecording()V
    .locals 4

    .line 237
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    if-nez v0, :cond_0

    return-void

    .line 240
    :cond_0
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 241
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 242
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mRecorder:Landroid/media/MediaRecorder;

    .line 244
    iget-object v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->releaseAudioFocus()V

    .line 246
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Lcom/android/camera/soundrecorder/Recorder;->mSampleLength:I

    const/4 v0, 0x0

    .line 247
    invoke-direct {p0, v0}, Lcom/android/camera/soundrecorder/Recorder;->setState(I)V

    return-void
.end method
