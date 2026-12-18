.class Lcom/android/camera/AnimationManager$21;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startCaptureAnimation(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2561
    iput-object p1, p0, Lcom/android/camera/AnimationManager$21;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 2581
    iget-object p0, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 2570
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 2571
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 2572
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 2573
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 2574
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2575
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$2600(Lcom/android/camera/AnimationManager;)Landroid/animation/AnimatorSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 2576
    iget-object p0, p0, Lcom/android/camera/AnimationManager$21;->this$0:Lcom/android/camera/AnimationManager;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/AnimationManager;->access$2602(Lcom/android/camera/AnimationManager;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 2564
    iget-object p1, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 2565
    iget-object p0, p0, Lcom/android/camera/AnimationManager$21;->val$view:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
