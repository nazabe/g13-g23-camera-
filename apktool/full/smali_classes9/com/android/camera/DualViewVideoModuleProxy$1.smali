.class Lcom/android/camera/DualViewVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "DualViewVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewVideoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewVideoModuleProxy;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy$1;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 131
    iget-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy$1;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy$1;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isVideoSnapDisable()Z

    move-result p1

    if-nez p1, :cond_0

    .line 132
    iget-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy$1;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy$1;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoModuleProxy;->access$000(Lcom/android/camera/DualViewVideoModuleProxy;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/AnimationManager;->startFlashAnimation(Landroid/view/View;)V

    .line 134
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy$1;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/DualViewVideoModuleProxy;->captureDualVideoSnapshot()V

    .line 135
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_ruler_view_key"

    const-string v0, "off"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method
