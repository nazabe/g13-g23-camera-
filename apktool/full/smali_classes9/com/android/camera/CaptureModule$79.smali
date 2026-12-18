.class Lcom/android/camera/CaptureModule$79;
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

    .line 8784
    iput-object p1, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 8787
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureModule$79$1;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureModule$79$1;-><init>(Lcom/android/camera/CaptureModule$79;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 8796
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$10300(Lcom/android/camera/CaptureModule;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 8797
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 8798
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    .line 8799
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isQuickCapture()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8800
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->onRecordingDone(Z)V

    goto :goto_0

    .line 8802
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 8803
    iget-object v1, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->showRecordVideoForReview(Landroid/graphics/Bitmap;)V

    .line 8804
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureModule$79$2;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureModule$79$2;-><init>(Lcom/android/camera/CaptureModule$79;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 8812
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->resetTrackingFocus()V

    return-void
.end method
