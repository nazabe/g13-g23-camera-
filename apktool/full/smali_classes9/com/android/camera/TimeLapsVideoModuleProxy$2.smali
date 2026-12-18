.class Lcom/android/camera/TimeLapsVideoModuleProxy$2;
.super Ljava/lang/Object;
.source "TimeLapsVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/TimeLapsVideoModuleProxy;->onVideoRecordingStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/TimeLapsVideoModuleProxy;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 153
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setIsRecordingVideo(Z)V

    .line 154
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/TimeLapsVideoModuleProxy;->access$000(Lcom/android/camera/TimeLapsVideoModuleProxy;)Ljava/util/List;

    move-result-object v0

    const/16 v2, 0x1f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 159
    :goto_0
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-virtual {v0, v2}, Lcom/android/camera/TimeLapsVideoModuleProxy;->setTimeLapseBtnVisibility(Z)V

    .line 160
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-boolean v1, v0, Lcom/android/camera/TimeLapsVideoModuleProxy;->showSeekBar:Z

    if-eqz v1, :cond_1

    .line 161
    invoke-virtual {v0, v2}, Lcom/android/camera/TimeLapsVideoModuleProxy;->setBallonBarVisibility(Z)V

    goto :goto_1

    .line 166
    :cond_1
    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setMacroViewVisibility(Z)V

    .line 167
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setWideZoomViewVisibility(Z)V

    .line 168
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomViewVisibility(Z)V

    .line 172
    :goto_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/VideoModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_video_flashmode_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 173
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/VideoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFlashSupported(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$2;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    :cond_2
    return-void
.end method
