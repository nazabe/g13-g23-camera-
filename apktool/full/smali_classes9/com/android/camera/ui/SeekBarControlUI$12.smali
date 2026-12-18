.class Lcom/android/camera/ui/SeekBarControlUI$12;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->hideWithAnim(I)V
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

    .line 452
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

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
    .locals 2

    .line 460
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 461
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 462
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->buttonFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 463
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v1, 0xc

    if-eq p1, v1, :cond_0

    .line 464
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 465
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setTranslationY(F)V

    .line 467
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarControlVisibility(Z)V

    .line 468
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setExposureTimeVisibility(Z)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 455
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$12;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method
