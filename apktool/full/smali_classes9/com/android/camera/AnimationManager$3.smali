.class Lcom/android/camera/AnimationManager$3;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$alphaAnimator:Landroid/animation/ObjectAnimator;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/animation/ObjectAnimator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 450
    iput-object p1, p0, Lcom/android/camera/AnimationManager$3;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$3;->val$alphaAnimator:Landroid/animation/ObjectAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 453
    iget-object v0, p0, Lcom/android/camera/AnimationManager$3;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$000(Lcom/android/camera/AnimationManager;)Z

    move-result v0

    const-string v1, "CAM_AnimationManager"

    if-eqz v0, :cond_0

    const-string v0, "hidePreviewBlurWidthAnim() - should hide while the anim is end:"

    .line 454
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object p0, p0, Lcom/android/camera/AnimationManager$3;->this$0:Lcom/android/camera/AnimationManager;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/camera/AnimationManager;->access$202(Lcom/android/camera/AnimationManager;Z)Z

    goto :goto_0

    :cond_0
    const-string v0, "hidePreviewBlurWidthAnim"

    .line 457
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    iget-object p0, p0, Lcom/android/camera/AnimationManager$3;->val$alphaAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    :goto_0
    return-void
.end method
