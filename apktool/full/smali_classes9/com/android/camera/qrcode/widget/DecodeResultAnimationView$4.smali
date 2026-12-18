.class Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DecodeResultAnimationView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startAlphaAnimation()V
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

    .line 285
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$4;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 289
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$4;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    invoke-static {p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->access$400(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    .line 290
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$4;->this$0:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mOnAnimationEndListener:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;

    if-eqz p0, :cond_0

    .line 291
    invoke-interface {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;->onAnimationEnd()V

    :cond_0
    return-void
.end method
