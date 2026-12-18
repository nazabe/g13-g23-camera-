.class Lcom/android/camera/CaptureModule$77;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->stopRecordingVideo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 8737
    iput-object p1, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "CAM_CaptureModule"

    const/4 v1, 0x0

    .line 8741
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$13200(Lcom/android/camera/CaptureModule;)Landroid/media/MediaRecorder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    .line 8742
    iget-object v2, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$13200(Lcom/android/camera/CaptureModule;)Landroid/media/MediaRecorder;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    .line 8743
    iget-object v2, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$13200(Lcom/android/camera/CaptureModule;)Landroid/media/MediaRecorder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->stop()V

    const-string v2, "stopRecordingVideo done."

    .line 8744
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_1

    :catch_0
    move-exception v2

    .line 8750
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MediaRecoder stop fail mVideoFilename = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$13300(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8751
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$13300(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$13300(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/CaptureModule;->access$13400(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    .line 8752
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$13502(Lcom/android/camera/CaptureModule;Z)Z

    goto :goto_0

    :catch_1
    const-string v2, "MediaRecoder stop fail IllegalStateException: "

    .line 8746
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8747
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$13300(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$13300(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/CaptureModule;->access$13400(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    .line 8748
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$13502(Lcom/android/camera/CaptureModule;Z)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8755
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$13602(Lcom/android/camera/CaptureModule;Z)Z

    .line 8758
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$13500(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getIsVideoError()Z

    move-result v0

    if-nez v0, :cond_2

    .line 8759
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->saveVideo()V

    .line 8761
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$13502(Lcom/android/camera/CaptureModule;Z)Z

    .line 8765
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$13700(Lcom/android/camera/CaptureModule;)V

    .line 8766
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->releaseAudioFocus()V

    .line 8767
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$1502(Lcom/android/camera/CaptureModule;Z)Z

    .line 8768
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/CaptureModule;->access$13800()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 8769
    iget-object v0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$13902(Lcom/android/camera/CaptureModule;Z)Z

    .line 8770
    iget-object p0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$14000(Lcom/android/camera/CaptureModule;)V

    return-void

    .line 8755
    :goto_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$77;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v1}, Lcom/android/camera/CaptureModule;->access$13602(Lcom/android/camera/CaptureModule;Z)Z

    .line 8756
    throw v0
.end method
