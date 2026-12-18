.class Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;
.super Ljava/lang/Thread;
.source "MediaAudioEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/encoder/MediaAudioEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/encoder/MediaAudioEncoder;


# direct methods
.method private constructor <init>(Lcom/android/camera/encoder/MediaAudioEncoder;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/encoder/MediaAudioEncoder;Lcom/android/camera/encoder/MediaAudioEncoder$1;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;-><init>(Lcom/android/camera/encoder/MediaAudioEncoder;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    const-string v0, "IRVISIBLE_MediaAudioEncoder"

    const/16 v1, -0x13

    .line 96
    invoke-static {v1}, Landroid/os/Process;->setThreadPriority(I)V

    const v1, 0xac44

    const/16 v2, 0x10

    const/4 v3, 0x2

    .line 98
    :try_start_0
    invoke-static {v1, v2, v3}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v1

    const/4 v2, 0x1

    const/16 v4, 0x400

    const/16 v5, 0x6400

    if-ge v5, v1, :cond_0

    .line 103
    div-int/2addr v1, v4

    add-int/2addr v1, v2

    mul-int/2addr v1, v4

    mul-int/lit8 v5, v1, 0x2

    :cond_0
    move v1, v5

    .line 106
    invoke-static {}, Lcom/android/camera/encoder/MediaAudioEncoder;->access$100()[I

    move-result-object v3

    array-length v11, v3

    const/4 v12, 0x0

    const/4 v5, 0x0

    move v13, v5

    move-object v5, v12

    :goto_0
    if-ge v13, v11, :cond_3

    aget v6, v3, v13
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 108
    :try_start_1
    new-instance v14, Landroid/media/AudioRecord;

    const v7, 0xac44

    const/16 v8, 0x10

    const/4 v9, 0x2

    move-object v5, v14

    move v10, v1

    invoke-direct/range {v5 .. v10}, Landroid/media/AudioRecord;-><init>(IIIII)V

    .line 111
    invoke-virtual {v14}, Landroid/media/AudioRecord;->getState()I

    move-result v5

    if-eq v5, v2, :cond_1

    .line 112
    invoke-virtual {v14}, Landroid/media/AudioRecord;->stop()V

    .line 113
    invoke-virtual {v14}, Landroid/media/AudioRecord;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v14, v12

    :cond_1
    move-object v5, v14

    goto :goto_1

    :catch_0
    move-object v5, v12

    :goto_1
    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    if-eqz v5, :cond_7

    .line 123
    :try_start_2
    iget-object v1, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    iget-boolean v1, v1, Lcom/android/camera/encoder/MediaEncoder;->mIsCapturing:Z

    if-eqz v1, :cond_6

    const-string v1, "AudioThread:start audio recording"

    .line 124
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 127
    invoke-virtual {v5}, Landroid/media/AudioRecord;->startRecording()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 129
    :cond_4
    :goto_3
    :try_start_3
    iget-object v2, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    iget-boolean v2, v2, Lcom/android/camera/encoder/MediaEncoder;->mIsCapturing:Z

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    iget-boolean v2, v2, Lcom/android/camera/encoder/MediaEncoder;->mRequestStop:Z

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    iget-boolean v2, v2, Lcom/android/camera/encoder/MediaEncoder;->mIsEOS:Z

    if-nez v2, :cond_5

    .line 131
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 132
    invoke-virtual {v5, v1, v4}, Landroid/media/AudioRecord;->read(Ljava/nio/ByteBuffer;I)I

    move-result v2

    if-lez v2, :cond_4

    .line 135
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 136
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 137
    iget-object v3, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    invoke-virtual {v3}, Lcom/android/camera/encoder/MediaEncoder;->getPTSUs()J

    move-result-wide v6

    invoke-virtual {v3, v1, v2, v6, v7}, Lcom/android/camera/encoder/MediaEncoder;->encode(Ljava/nio/ByteBuffer;IJ)V

    .line 138
    iget-object v2, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    invoke-virtual {v2}, Lcom/android/camera/encoder/MediaEncoder;->frameAvailableSoon()Z

    goto :goto_3

    .line 141
    :cond_5
    iget-object p0, p0, Lcom/android/camera/encoder/MediaAudioEncoder$AudioThread;->this$0:Lcom/android/camera/encoder/MediaAudioEncoder;

    invoke-virtual {p0}, Lcom/android/camera/encoder/MediaEncoder;->frameAvailableSoon()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 143
    :try_start_4
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V

    goto :goto_4

    :catchall_0
    move-exception p0

    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V

    .line 144
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 147
    :cond_6
    :goto_4
    :try_start_5
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V

    goto :goto_5

    :catchall_1
    move-exception p0

    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V

    .line 148
    throw p0

    :cond_7
    const-string p0, "failed to initialize AudioRecord"

    .line 150
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_5

    :catch_1
    move-exception p0

    const-string v1, "AudioThread#run"

    .line 153
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5
    const-string p0, "AudioThread:finished"

    .line 155
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
