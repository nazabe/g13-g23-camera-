.class Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$5;
.super Ljava/lang/Object;
.source "DecodeResultAnimationView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startNextArgbAnimation()V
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

    .line 307
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$5;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 310
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 311
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p1, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 313
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$5;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-static {p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->access$300(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 314
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$5;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
