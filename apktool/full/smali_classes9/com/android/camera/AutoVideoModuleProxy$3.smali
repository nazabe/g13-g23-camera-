.class Lcom/android/camera/AutoVideoModuleProxy$3;
.super Ljava/lang/Object;
.source "AutoVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoVideoModuleProxy;->onVideoRecordingStop()V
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

    .line 232
    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy$3;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$3;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$200(Lcom/android/camera/AutoVideoModuleProxy;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 235
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$3;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$3;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->getSeekBarUIVisibility()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    .line 239
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$3;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setParentViewVisibility(Z)V

    .line 240
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy$3;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    :cond_1
    return-void
.end method
