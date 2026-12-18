.class Lcom/android/camera/CaptureModule$79$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$79;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$79;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$79;)V
    .locals 0

    .line 8787
    iput-object p1, p0, Lcom/android/camera/CaptureModule$79$1;->this$1:Lcom/android/camera/CaptureModule$79;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 8790
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79$1;->this$1:Lcom/android/camera/CaptureModule$79;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->onVideoRecordingStop()V

    .line 8791
    iget-object v0, p0, Lcom/android/camera/CaptureModule$79$1;->this$1:Lcom/android/camera/CaptureModule$79;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    .line 8793
    iget-object p0, p0, Lcom/android/camera/CaptureModule$79$1;->this$1:Lcom/android/camera/CaptureModule$79;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->cancelFlickerRocordingTime()V

    return-void
.end method
