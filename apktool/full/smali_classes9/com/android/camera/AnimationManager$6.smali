.class Lcom/android/camera/AnimationManager$6;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startCameraSwitchAnimation(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$bottomBlocker:Landroid/view/View;

.field final synthetic val$cameraId:I

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$navigationBlocker:Landroid/view/View;

.field final synthetic val$nextModuleIndex:I

.field final synthetic val$previewBlur:Landroid/graphics/Bitmap;

.field final synthetic val$topBlocker:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 619
    iput-object p1, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iput p2, p0, Lcom/android/camera/AnimationManager$6;->val$cameraId:I

    iput-object p3, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/android/camera/AnimationManager$6;->val$previewBlur:Landroid/graphics/Bitmap;

    iput p5, p0, Lcom/android/camera/AnimationManager$6;->val$nextModuleIndex:I

    iput-object p6, p0, Lcom/android/camera/AnimationManager$6;->val$topBlocker:Landroid/view/View;

    iput-object p7, p0, Lcom/android/camera/AnimationManager$6;->val$bottomBlocker:Landroid/view/View;

    iput-object p8, p0, Lcom/android/camera/AnimationManager$6;->val$navigationBlocker:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 622
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$600(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 623
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, p0, Lcom/android/camera/AnimationManager$6;->val$cameraId:I

    invoke-static {v0, v2}, Lcom/android/camera/AnimationManager;->access$502(Lcom/android/camera/AnimationManager;I)I

    .line 624
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->val$previewBlur:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 625
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, p0, Lcom/android/camera/AnimationManager$6;->val$nextModuleIndex:I

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 626
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    sget v2, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget v3, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iget v4, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 627
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->getNextTopMargin(F)I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 628
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getNextBottomMargin()I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 629
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getNextNavigationMargin()I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextNavigationMargin:I

    .line 630
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, v0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    int-to-float v2, v2

    iget v3, v0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/AnimationManager;->getTopScaleValue(FF)F

    move-result v0

    .line 631
    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v3, v2, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    int-to-float v3, v3

    iget v4, v2, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Lcom/android/camera/AnimationManager;->getBottomScaleValue(FF)F

    move-result v2

    .line 632
    iget-object v3, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v4, v3, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lcom/android/camera/AnimationManager;->getTopBlockerAlpha(F)F

    move-result v3

    .line 633
    iget-object v4, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v5, v4, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lcom/android/camera/AnimationManager;->getBottomBlockerAlpha(F)F

    move-result v4

    .line 634
    iget-object v5, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v6, v5, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Lcom/android/camera/AnimationManager;->getNavigationBlockerAlpha(F)F

    move-result v5

    .line 635
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v7, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v6, v7}, Lcom/android/camera/AnimationManager;->access$702(Lcom/android/camera/AnimationManager;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;

    .line 636
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v6}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    sget v7, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 637
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v6}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    sget v7, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 638
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v6, v6, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 639
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 640
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    iget-object v8, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v8}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 641
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 642
    iget-object v6, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v6, 0x1

    new-array v8, v6, [F

    aput v0, v8, v1

    const-string v0, "scaleY"

    .line 644
    invoke-static {v0, v8}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    new-array v9, v6, [F

    aput v3, v9, v1

    const-string v3, "alpha"

    .line 645
    invoke-static {v3, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    .line 646
    iget-object v10, p0, Lcom/android/camera/AnimationManager$6;->val$topBlocker:Landroid/view/View;

    filled-new-array {v8, v9}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    invoke-static {v10, v8}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 647
    iget-object v9, p0, Lcom/android/camera/AnimationManager$6;->val$topBlocker:Landroid/view/View;

    invoke-virtual {v9, v7}, Landroid/view/View;->setPivotY(F)V

    .line 648
    iget-object v7, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v7}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result v7

    int-to-long v9, v7

    invoke-virtual {v8, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-array v7, v6, [F

    aput v2, v7, v1

    .line 650
    invoke-static {v0, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    new-array v2, v6, [F

    aput v4, v2, v1

    .line 651
    invoke-static {v3, v2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 652
    iget-object v4, p0, Lcom/android/camera/AnimationManager$6;->val$bottomBlocker:Landroid/view/View;

    filled-new-array {v0, v2}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 653
    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->val$bottomBlocker:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setPivotY(F)V

    .line 654
    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result v2

    int-to-long v9, v2

    invoke-virtual {v0, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 656
    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->val$navigationBlocker:Landroid/view/View;

    new-array v4, v6, [F

    aput v5, v4, v1

    invoke-static {v2, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 657
    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result v2

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 659
    iget-object v2, p0, Lcom/android/camera/AnimationManager$6;->val$imageView:Landroid/widget/ImageView;

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-static {v2, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v3, 0xc8

    .line 660
    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 662
    new-instance v3, Landroid/animation/AnimatorSet;

    invoke-direct {v3}, Landroid/animation/AnimatorSet;-><init>()V

    .line 663
    filled-new-array {v8, v0, v1, v2}, [Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 665
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$900(Lcom/android/camera/AnimationManager;)Landroid/animation/Animator$AnimatorListener;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 666
    invoke-virtual {v3}, Landroid/animation/AnimatorSet;->start()V

    .line 668
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    const/16 v1, 0xcb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 669
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 671
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 672
    iget-object v1, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v1

    const-wide/16 v2, 0x1770

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 674
    iget-object p0, p0, Lcom/android/camera/AnimationManager$6;->this$0:Lcom/android/camera/AnimationManager;

    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 675
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 676
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
