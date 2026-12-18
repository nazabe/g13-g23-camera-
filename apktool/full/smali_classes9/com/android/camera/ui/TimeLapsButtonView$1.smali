.class Lcom/android/camera/ui/TimeLapsButtonView$1;
.super Ljava/lang/Object;
.source "TimeLapsButtonView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

    .line 119
    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView$1;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 122
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 123
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView$1;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-static {v0, p1}, Lcom/android/camera/ui/TimeLapsButtonView;->access$002(Lcom/android/camera/ui/TimeLapsButtonView;I)I

    .line 124
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView$1;->this$0:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
