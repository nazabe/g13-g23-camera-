.class Lcom/android/camera/ui/ControlPanel$4;
.super Ljava/lang/Object;
.source "ControlPanel.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ControlPanel;->hideMenu(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;

.field final synthetic val$parent:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 383
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$4;->this$0:Lcom/android/camera/ui/ControlPanel;

    iput-object p2, p0, Lcom/android/camera/ui/ControlPanel$4;->val$parent:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 402
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel$4;->val$parent:Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 403
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel$4;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p1}, Lcom/android/camera/ui/ControlPanel;->access$200(Lcom/android/camera/ui/ControlPanel;)Landroid/animation/AnimatorSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 404
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$4;->this$0:Lcom/android/camera/ui/ControlPanel;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/ControlPanel;->access$202(Lcom/android/camera/ui/ControlPanel;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 395
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel$4;->val$parent:Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 396
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel$4;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p1}, Lcom/android/camera/ui/ControlPanel;->access$200(Lcom/android/camera/ui/ControlPanel;)Landroid/animation/AnimatorSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 397
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$4;->this$0:Lcom/android/camera/ui/ControlPanel;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/ControlPanel;->access$202(Lcom/android/camera/ui/ControlPanel;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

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
