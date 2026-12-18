.class Lcom/android/camera/VideoModuleProxy$2;
.super Ljava/lang/Object;
.source "VideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/VideoModuleProxy;->initPrivateUI()V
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

    .line 255
    iput-object p1, p0, Lcom/android/camera/VideoModuleProxy$2;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 258
    iget-object p1, p0, Lcom/android/camera/VideoModuleProxy$2;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/VideoModuleProxy$2;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isVideoSnapDisable()Z

    move-result p1

    if-nez p1, :cond_0

    .line 259
    iget-object p1, p0, Lcom/android/camera/VideoModuleProxy$2;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy$2;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/VideoModuleProxy;->access$000(Lcom/android/camera/VideoModuleProxy;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/AnimationManager;->startFlashAnimation(Landroid/view/View;)V

    .line 260
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy$2;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureVideoSnapshot()V

    .line 261
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_ruler_view_key"

    const-string v0, "off"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method
