.class Lcom/android/camera/MacroDistanceVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "MacroDistanceVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/MacroDistanceVideoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/MacroDistanceVideoModuleProxy;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 108
    iget-object p1, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isVideoSnapDisable()Z

    move-result p1

    if-nez p1, :cond_0

    .line 109
    iget-object p1, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->access$000(Lcom/android/camera/MacroDistanceVideoModuleProxy;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/AnimationManager;->startFlashAnimation(Landroid/view/View;)V

    .line 110
    iget-object p0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureVideoSnapshot()V

    :cond_0
    return-void
.end method
