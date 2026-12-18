.class Lcom/android/camera/ui/SeekBarControlUI$11;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->showWithAnim(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SeekBarControlUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SeekBarControlUI;)V
    .locals 0

    .line 378
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$11;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 386
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$11;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 387
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$11;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLongExpBtn:Lcom/android/camera/ui/RotateButton;

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setClickable(Z)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 381
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$11;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method
