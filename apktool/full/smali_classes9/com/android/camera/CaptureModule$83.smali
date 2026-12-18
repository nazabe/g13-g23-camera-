.class Lcom/android/camera/CaptureModule$83;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onVideoButtonClick()V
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

    .line 9380
    iput-object p1, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 9383
    iget-object v0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 9384
    iget-object v0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 9385
    iget-object v0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->checkAndPlayRecordSound(Z)V

    .line 9386
    iget-object v0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->startVideoBtnAnim()V

    .line 9387
    iget-object v0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->showRecordingUI()V

    .line 9388
    iget-object v0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    .line 9389
    iget-object p0, p0, Lcom/android/camera/CaptureModule$83;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->onVideoRecordingStart()V

    return-void
.end method
