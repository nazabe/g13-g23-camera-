.class Lcom/android/camera/AnimationManager$2;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 403
    iput-object p1, p0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 436
    iget-object p1, p0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance v0, Lcom/android/camera/AnimationManager$2$2;

    invoke-direct {v0, p0}, Lcom/android/camera/AnimationManager$2$2;-><init>(Lcom/android/camera/AnimationManager$2;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string p1, "CAM_AnimationManager"

    const-string v0, "hidePreviewBlurWidthAnim : onAnimationEnd"

    .line 411
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    iget-object p1, p0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance v0, Lcom/android/camera/AnimationManager$2$1;

    invoke-direct {v0, p0}, Lcom/android/camera/AnimationManager$2$1;-><init>(Lcom/android/camera/AnimationManager$2;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method
