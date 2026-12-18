.class Lcom/android/camera/DualViewVideoModuleProxy$2;
.super Ljava/lang/Object;
.source "DualViewVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewVideoModuleProxy;->removePrivateUI()V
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

    .line 149
    iput-object p1, p0, Lcom/android/camera/DualViewVideoModuleProxy$2;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy$2;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoModuleProxy;->access$100(Lcom/android/camera/DualViewVideoModuleProxy;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/android/camera/DualViewVideoModuleProxy$2;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoModuleProxy;->access$100(Lcom/android/camera/DualViewVideoModuleProxy;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 154
    :cond_0
    iget-object p0, p0, Lcom/android/camera/DualViewVideoModuleProxy$2;->this$0:Lcom/android/camera/DualViewVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    return-void
.end method
