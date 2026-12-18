.class Lcom/android/camera/ui/CircleRotateView$1;
.super Ljava/lang/Object;
.source "CircleRotateView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CircleRotateView;->startCircleAnimator()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CircleRotateView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CircleRotateView;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/android/camera/ui/CircleRotateView;->access$002(Lcom/android/camera/ui/CircleRotateView;F)F

    .line 68
    iget-object p1, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-static {p1}, Lcom/android/camera/ui/CircleRotateView;->access$000(Lcom/android/camera/ui/CircleRotateView;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/ui/CircleRotateView;->access$102(Lcom/android/camera/ui/CircleRotateView;F)F

    .line 69
    iget-object p1, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-static {p1}, Lcom/android/camera/ui/CircleRotateView;->access$000(Lcom/android/camera/ui/CircleRotateView;)F

    move-result p1

    const/high16 v0, 0x43b40000    # 360.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    .line 70
    iget-object p1, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-static {p1}, Lcom/android/camera/ui/CircleRotateView;->access$000(Lcom/android/camera/ui/CircleRotateView;)F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {p1, v1}, Lcom/android/camera/ui/CircleRotateView;->access$002(Lcom/android/camera/ui/CircleRotateView;F)F

    .line 71
    iget-object p1, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-static {p1}, Lcom/android/camera/ui/CircleRotateView;->access$000(Lcom/android/camera/ui/CircleRotateView;)F

    move-result v1

    invoke-static {p1, v1}, Lcom/android/camera/ui/CircleRotateView;->access$202(Lcom/android/camera/ui/CircleRotateView;F)F

    .line 72
    iget-object p1, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-static {p1}, Lcom/android/camera/ui/CircleRotateView;->access$000(Lcom/android/camera/ui/CircleRotateView;)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Lcom/android/camera/ui/CircleRotateView;->access$002(Lcom/android/camera/ui/CircleRotateView;F)F

    .line 74
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/CircleRotateView$1;->this$0:Lcom/android/camera/ui/CircleRotateView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
