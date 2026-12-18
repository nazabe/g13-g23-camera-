.class Lcom/android/camera/CaptureModule$69;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onOrientationChanged(I)V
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

    .line 7591
    iput-object p1, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 7594
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1700(Lcom/android/camera/CaptureModule;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/camera/IModuleProxy;->onOrientationChanged(I)V

    .line 7596
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 7597
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1700(Lcom/android/camera/CaptureModule;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setOrientationToExposureIndicator(I)V

    .line 7598
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1700(Lcom/android/camera/CaptureModule;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->onOrientationChanged(I)V

    .line 7599
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/ManualPhotoModuleProxy;

    if-eqz v0, :cond_0

    .line 7600
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ManualPhotoModuleProxy;

    iget-object v1, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$1700(Lcom/android/camera/CaptureModule;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ManualPhotoModuleProxy;->onOrientationChanged(I)V

    .line 7602
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getNeedLockAFAE()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-nez v0, :cond_1

    .line 7603
    iget-object p0, p0, Lcom/android/camera/CaptureModule$69;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->clearFocusForExposurebar(Z)V

    :cond_1
    return-void
.end method
