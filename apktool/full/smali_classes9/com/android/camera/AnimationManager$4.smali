.class Lcom/android/camera/AnimationManager$4;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$nextModuleIndex:I

.field final synthetic val$previewBlur:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 487
    iput-object p1, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/android/camera/AnimationManager$4;->val$previewBlur:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/android/camera/AnimationManager$4;->val$nextModuleIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 490
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$600(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 491
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->val$previewBlur:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 492
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, p0, Lcom/android/camera/AnimationManager$4;->val$nextModuleIndex:I

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 493
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    sget v2, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget v3, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iget v4, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 494
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->getNextTopMargin(F)I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 495
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getNextBottomMargin()I

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 496
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getAnimationScaleValue()F

    move-result v2

    iput v2, v0, Lcom/android/camera/AnimationManager;->mScaleValue:F

    .line 497
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getPivotYValue()F

    move-result v0

    .line 498
    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v2, v2, Lcom/android/camera/AnimationManager;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 499
    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v3, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v2, v3}, Lcom/android/camera/AnimationManager;->access$702(Lcom/android/camera/AnimationManager;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;

    .line 500
    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget v4, v3, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 501
    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    sget v3, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 502
    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget v3, v3, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 504
    iget-object v2, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v3, v1

    iget-object v4, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget v4, v4, Lcom/android/camera/AnimationManager;->mScaleValue:F

    const/4 v5, 0x1

    aput v4, v3, v5

    const-string v4, "scaleY"

    invoke-static {v2, v4, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 505
    iget-object v3, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setPivotY(F)V

    .line 506
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 507
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$900(Lcom/android/camera/AnimationManager;)Landroid/animation/Animator$AnimatorListener;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 508
    iget-object v0, p0, Lcom/android/camera/AnimationManager$4;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 509
    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    .line 521
    iget-object p0, p0, Lcom/android/camera/AnimationManager$4;->this$0:Lcom/android/camera/AnimationManager;

    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 522
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 523
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    return-void
.end method
