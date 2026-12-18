.class Lcom/android/camera/ui/ControlPanel$3;
.super Ljava/lang/Object;
.source "ControlPanel.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ControlPanel;->showMenu(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ControlPanel;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$3;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 348
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel$3;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p1}, Lcom/android/camera/ui/ControlPanel;->access$200(Lcom/android/camera/ui/ControlPanel;)Landroid/animation/AnimatorSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 349
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$3;->this$0:Lcom/android/camera/ui/ControlPanel;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/ControlPanel;->access$202(Lcom/android/camera/ui/ControlPanel;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 342
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel$3;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p1}, Lcom/android/camera/ui/ControlPanel;->access$200(Lcom/android/camera/ui/ControlPanel;)Landroid/animation/AnimatorSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 343
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$3;->this$0:Lcom/android/camera/ui/ControlPanel;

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
