.class Lcom/android/camera/ui/tabedit/ModeAction$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ModeAction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/tabedit/ModeAction;->translateAnimatorDraws(Z[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/tabedit/ModeAction;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/tabedit/ModeAction;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/ModeAction$2;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 153
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 154
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction$2;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$102(Lcom/android/camera/ui/tabedit/ModeAction;Z)Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 159
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 160
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/ModeAction$2;->this$0:Lcom/android/camera/ui/tabedit/ModeAction;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/tabedit/ModeAction;->access$102(Lcom/android/camera/ui/tabedit/ModeAction;Z)Z

    return-void
.end method

.method public onAnimationPause(Landroid/animation/Animator;)V
    .locals 0

    .line 175
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationPause(Landroid/animation/Animator;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 165
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationRepeat(Landroid/animation/Animator;)V

    return-void
.end method

.method public onAnimationResume(Landroid/animation/Animator;)V
    .locals 0

    .line 180
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationResume(Landroid/animation/Animator;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 170
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void
.end method
