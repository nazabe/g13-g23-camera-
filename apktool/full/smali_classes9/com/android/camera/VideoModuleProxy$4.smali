.class Lcom/android/camera/VideoModuleProxy$4;
.super Ljava/lang/Object;
.source "VideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/VideoModuleProxy;->onVideoRecordingStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/VideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/VideoModuleProxy;)V
    .locals 0

    .line 536
    iput-object p1, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 541
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getIsVideoError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 542
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/camera/VideoModuleProxy$4$1;

    invoke-direct {v1, p0}, Lcom/android/camera/VideoModuleProxy$4$1;-><init>(Lcom/android/camera/VideoModuleProxy$4;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 548
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setIsVideoError(Z)V

    .line 553
    :cond_0
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 554
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/VideoModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_video_flashmode_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 555
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/VideoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFlashSupported(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    :cond_1
    return-void
.end method
