.class Lcom/android/camera/ui/TimeLapsButtonView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "TimeLapsButtonView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/TimeLapsButtonView;->startAnim2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/TimeLapsButtonView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/TimeLapsButtonView;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 189
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 190
    iget-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/TimeLapsButtonView;->access$302(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z

    .line 191
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 174
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 175
    iget-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-static {p1}, Lcom/android/camera/ui/TimeLapsButtonView;->access$300(Lcom/android/camera/ui/TimeLapsButtonView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 176
    iget-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/TimeLapsButtonView;->access$302(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z

    .line 177
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-static {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->access$400(Lcom/android/camera/ui/TimeLapsButtonView;)V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 183
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 184
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$4;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/camera/ui/TimeLapsButtonView;->access$302(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z

    return-void
.end method
