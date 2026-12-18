.class Lcom/android/camera/ui/TimeLapsButtonView$2;
.super Ljava/lang/Object;
.source "TimeLapsButtonView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/TimeLapsButtonView;->startAnim1()V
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

    .line 127
    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 143
    iget-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/TimeLapsButtonView;->access$102(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z

    .line 144
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 135
    iget-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-static {p1}, Lcom/android/camera/ui/TimeLapsButtonView;->access$100(Lcom/android/camera/ui/TimeLapsButtonView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 136
    iget-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/ui/TimeLapsButtonView;->access$102(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z

    .line 137
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-static {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->access$200(Lcom/android/camera/ui/TimeLapsButtonView;)V

    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$2;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/camera/ui/TimeLapsButtonView;->access$102(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z

    return-void
.end method
