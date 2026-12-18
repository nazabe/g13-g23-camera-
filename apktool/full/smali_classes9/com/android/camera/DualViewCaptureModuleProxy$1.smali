.class Lcom/android/camera/DualViewCaptureModuleProxy$1;
.super Ljava/lang/Object;
.source "DualViewCaptureModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewCaptureModuleProxy;->removePrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewCaptureModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewCaptureModuleProxy;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureModuleProxy$1;->this$0:Lcom/android/camera/DualViewCaptureModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy$1;->this$0:Lcom/android/camera/DualViewCaptureModuleProxy;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureModuleProxy;->access$000(Lcom/android/camera/DualViewCaptureModuleProxy;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureModuleProxy$1;->this$0:Lcom/android/camera/DualViewCaptureModuleProxy;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureModuleProxy;->access$000(Lcom/android/camera/DualViewCaptureModuleProxy;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 115
    :cond_0
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureModuleProxy$1;->this$0:Lcom/android/camera/DualViewCaptureModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    return-void
.end method
