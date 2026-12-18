.class Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$6;
.super Ljava/lang/Object;
.source "DecodeResultAnimationView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startNextAlphaAnimation()V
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

    .line 325
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$6;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 328
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 329
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$6;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-static {v0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->access$300(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 330
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$6;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
