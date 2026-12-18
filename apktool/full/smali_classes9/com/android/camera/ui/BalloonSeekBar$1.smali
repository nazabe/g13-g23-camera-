.class Lcom/android/camera/ui/BalloonSeekBar$1;
.super Ljava/lang/Object;
.source "BalloonSeekBar.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/BalloonSeekBar;->showBalloon()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/BalloonSeekBar;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/BalloonSeekBar;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/android/camera/ui/BalloonSeekBar;->access$002(Lcom/android/camera/ui/BalloonSeekBar;F)F

    .line 232
    iget-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 233
    iget-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    invoke-static {p1}, Lcom/android/camera/ui/BalloonSeekBar;->access$000(Lcom/android/camera/ui/BalloonSeekBar;)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_0

    .line 234
    iget-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    invoke-static {p1}, Lcom/android/camera/ui/BalloonSeekBar;->access$100(Lcom/android/camera/ui/BalloonSeekBar;)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 235
    iget-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    invoke-static {p1}, Lcom/android/camera/ui/BalloonSeekBar;->access$100(Lcom/android/camera/ui/BalloonSeekBar;)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 236
    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar$1;->this$0:Lcom/android/camera/ui/BalloonSeekBar;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/BalloonSeekBar;->access$102(Lcom/android/camera/ui/BalloonSeekBar;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method
