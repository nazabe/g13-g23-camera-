.class Lcom/android/camera/AutoVideoModuleProxy$2;
.super Ljava/lang/Object;
.source "AutoVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoVideoModuleProxy;->onVideoRecordingStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/AutoVideoModuleProxy;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy$2;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 216
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$2;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$200(Lcom/android/camera/AutoVideoModuleProxy;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 217
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$2;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setParentViewVisibility(Z)V

    .line 218
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 220
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$2;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 221
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$2;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 222
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy$2;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    :cond_0
    return-void
.end method
