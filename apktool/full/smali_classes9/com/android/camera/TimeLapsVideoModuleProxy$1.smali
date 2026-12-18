.class Lcom/android/camera/TimeLapsVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "TimeLapsVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/TimeLapsVideoModuleProxy;->onVideoRecordingStart()V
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

    .line 116
    iput-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 120
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setIsRecordingVideo(Z)V

    .line 121
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 122
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-virtual {v0, v1}, Lcom/android/camera/TimeLapsVideoModuleProxy;->setTimeLapseBtnVisibility(Z)V

    .line 123
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-virtual {v0, v1}, Lcom/android/camera/TimeLapsVideoModuleProxy;->setBallonBarVisibility(Z)V

    .line 126
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 127
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setMacroViewVisibility(Z)V

    .line 128
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setWideZoomViewVisibility(Z)V

    goto :goto_0

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v2

    if-ne v0, v2, :cond_1

    .line 130
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomViewVisibility(Z)V

    .line 131
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setWideZoomViewVisibility(Z)V

    goto :goto_0

    .line 132
    :cond_1
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v2

    if-ne v0, v2, :cond_2

    .line 133
    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomViewVisibility(Z)V

    .line 134
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$1;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setMacroViewVisibility(Z)V

    :cond_2
    :goto_0
    return-void
.end method
