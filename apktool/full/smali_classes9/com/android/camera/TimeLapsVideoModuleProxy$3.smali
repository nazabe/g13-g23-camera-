.class Lcom/android/camera/TimeLapsVideoModuleProxy$3;
.super Ljava/lang/Object;
.source "TimeLapsVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/TimeLapsVideoModuleProxy;->initPrivateUI()V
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

    .line 292
    iput-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$3;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 295
    iget-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$3;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$3;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isVideoSnapDisable()Z

    move-result p1

    if-nez p1, :cond_0

    .line 296
    iget-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$3;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$3;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/TimeLapsVideoModuleProxy;->access$100(Lcom/android/camera/TimeLapsVideoModuleProxy;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/AnimationManager;->startFlashAnimation(Landroid/view/View;)V

    .line 297
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$3;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureVideoSnapshot()V

    .line 298
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_ruler_view_key"

    const-string v0, "off"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method
