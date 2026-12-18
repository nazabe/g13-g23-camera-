.class Lcom/android/camera/AnimationManager$22;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startFlashAnimation(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$flashOverlay:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2605
    iput-object p1, p0, Lcom/android/camera/AnimationManager$22;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$22;->val$flashOverlay:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 2613
    iget-object p1, p0, Lcom/android/camera/AnimationManager$22;->val$flashOverlay:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 2614
    iget-object p1, p0, Lcom/android/camera/AnimationManager$22;->val$flashOverlay:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2615
    iget-object p1, p0, Lcom/android/camera/AnimationManager$22;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$2700(Lcom/android/camera/AnimationManager;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 2616
    iget-object p0, p0, Lcom/android/camera/AnimationManager$22;->this$0:Lcom/android/camera/AnimationManager;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/AnimationManager;->access$2702(Lcom/android/camera/AnimationManager;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 2608
    iget-object p0, p0, Lcom/android/camera/AnimationManager$22;->val$flashOverlay:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
