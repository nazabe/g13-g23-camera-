.class Lcom/android/camera/AnimationManager$10;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startPicsizeSwitchAnimation2(Landroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V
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

.field final synthetic val$previewBlur:Landroid/graphics/Bitmap;

.field final synthetic val$topBlocker:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 915
    iput-object p1, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/android/camera/AnimationManager$10;->val$previewBlur:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/android/camera/AnimationManager$10;->val$topBlocker:Landroid/view/View;

    iput-object p5, p0, Lcom/android/camera/AnimationManager$10;->val$bottomBlocker:Landroid/view/View;

    iput-object p6, p0, Lcom/android/camera/AnimationManager$10;->val$navigationBlocker:Landroid/view/View;

    iput p7, p0, Lcom/android/camera/AnimationManager$10;->val$cameraId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 918
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->val$previewBlur:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 919
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 920
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 921
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result v0

    const/16 v1, 0x33

    if-ne v0, v1, :cond_1

    .line 922
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    goto :goto_0

    .line 924
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getNextModulePreviewRatio(I)F

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    .line 926
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startPicsizeSwitchAnimation2========>>mCameraId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$500(Lcom/android/camera/AnimationManager;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; mAspectRatio = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v1, v1, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_AnimationManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    sget v1, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    sget v2, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iget v3, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/camera/AnimationManager;->getModuleTextureViewHeight(IIF)I

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    .line 928
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v1, v0, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getNextTopMargin(F)I

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    .line 929
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getNextBottomMargin()I

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    .line 930
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getNextNavigationMargin()I

    move-result v1

    iput v1, v0, Lcom/android/camera/AnimationManager;->mNextNavigationMargin:I

    .line 931
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v1, v0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    int-to-float v1, v1

    iget v2, v0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/AnimationManager;->getTopScaleValue(FF)F

    move-result v0

    .line 932
    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, v1, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    int-to-float v2, v2

    iget v3, v1, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/AnimationManager;->getBottomScaleValue(FF)F

    move-result v1

    .line 933
    iget-object v2, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v3, v2, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/android/camera/AnimationManager;->getTopBlockerAlpha(F)F

    move-result v2

    .line 934
    iget-object v3, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v4, v3, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lcom/android/camera/AnimationManager;->getBottomBlockerAlpha(F)F

    move-result v3

    .line 935
    iget-object v4, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v5, v4, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lcom/android/camera/AnimationManager;->getNavigationBlockerAlpha(F)F

    move-result v4

    .line 936
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v6, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v5, v6}, Lcom/android/camera/AnimationManager;->access$702(Lcom/android/camera/AnimationManager;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;

    .line 937
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v5}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    sget v6, Lcom/android/camera/AnimationManager;->mScreenHeight:I

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 938
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v5}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    sget v6, Lcom/android/camera/AnimationManager;->mScreenWidth:I

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 939
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 940
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v7}, Lcom/android/camera/AnimationManager;->access$700(Lcom/android/camera/AnimationManager;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 941
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 943
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    new-instance v8, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;

    iget-object v9, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    const/high16 v10, 0x41c00000    # 24.0f

    invoke-direct {v8, v9, v10}, Lcom/android/camera/AnimationManager$PreviewCoverViewOutlineProvider;-><init>(Lcom/android/camera/AnimationManager;F)V

    invoke-virtual {v5, v8}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 945
    iget-object v5, p0, Lcom/android/camera/AnimationManager$10;->val$imageView:Landroid/widget/ImageView;

    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    new-array v5, v8, [F

    aput v0, v5, v7

    const-string v0, "scaleY"

    .line 947
    invoke-static {v0, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    new-array v9, v8, [F

    aput v2, v9, v7

    const-string v2, "alpha"

    .line 948
    invoke-static {v2, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    .line 949
    iget-object v10, p0, Lcom/android/camera/AnimationManager$10;->val$topBlocker:Landroid/view/View;

    filled-new-array {v5, v9}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    invoke-static {v10, v5}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 950
    iget-object v9, p0, Lcom/android/camera/AnimationManager$10;->val$topBlocker:Landroid/view/View;

    invoke-virtual {v9, v6}, Landroid/view/View;->setPivotY(F)V

    new-array v6, v8, [F

    aput v1, v6, v7

    .line 952
    invoke-static {v0, v6}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    new-array v1, v8, [F

    aput v3, v1, v7

    .line 953
    invoke-static {v2, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 954
    iget-object v3, p0, Lcom/android/camera/AnimationManager$10;->val$bottomBlocker:Landroid/view/View;

    filled-new-array {v0, v1}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 955
    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->val$bottomBlocker:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setPivotY(F)V

    .line 957
    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->val$navigationBlocker:Landroid/view/View;

    new-array v3, v8, [F

    aput v4, v3, v7

    invoke-static {v1, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 959
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    .line 960
    filled-new-array {v5, v0, v1}, [Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 961
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {v2, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 962
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$900(Lcom/android/camera/AnimationManager;)Landroid/animation/Animator$AnimatorListener;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 963
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    .line 964
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 965
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v1, v1, Lcom/android/camera/AnimationManager;->mAspectRatio:F

    iget v2, p0, Lcom/android/camera/AnimationManager$10;->val$cameraId:I

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/ui/RoundTextureView;->changeRoundSize(FI)V

    .line 968
    :cond_2
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 969
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 971
    :cond_3
    iget-object v0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 972
    iget-object v1, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v1

    const-wide/16 v2, 0x1770

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 974
    iget-object p0, p0, Lcom/android/camera/AnimationManager$10;->this$0:Lcom/android/camera/AnimationManager;

    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTextureViewHeight:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    .line 975
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextTopMargin:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastTopMargin:I

    .line 976
    iget v0, p0, Lcom/android/camera/AnimationManager;->mNextBottomMargin:I

    iput v0, p0, Lcom/android/camera/AnimationManager;->mLastBottomMargin:I

    return-void
.end method
