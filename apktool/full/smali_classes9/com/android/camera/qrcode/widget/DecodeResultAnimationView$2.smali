.class Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$2;
.super Ljava/lang/Object;
.source "DecodeResultAnimationView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startScaleAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$2;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$2;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->access$202(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;F)F

    .line 266
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$2;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
