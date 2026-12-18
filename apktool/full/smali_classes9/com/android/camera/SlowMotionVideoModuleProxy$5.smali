.class Lcom/android/camera/SlowMotionVideoModuleProxy$5;
.super Ljava/lang/Object;
.source "SlowMotionVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/SlowMotionVideoModuleProxy;->showCloseButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$5;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 399
    iget-object p1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$5;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 400
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$5;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method
