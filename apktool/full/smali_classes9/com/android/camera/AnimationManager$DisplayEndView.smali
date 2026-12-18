.class final Lcom/android/camera/AnimationManager$DisplayEndView;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DisplayEndView"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method private constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 2688
    iput-object p1, p0, Lcom/android/camera/AnimationManager$DisplayEndView;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/AnimationManager;Lcom/android/camera/AnimationManager$1;)V
    .locals 0

    .line 2688
    invoke-direct {p0, p1}, Lcom/android/camera/AnimationManager$DisplayEndView;-><init>(Lcom/android/camera/AnimationManager;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 9

    .line 2695
    new-instance p1, Landroid/view/animation/ScaleAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v0, p0, Lcom/android/camera/AnimationManager$DisplayEndView;->this$0:Lcom/android/camera/AnimationManager;

    iget v4, v0, Lcom/android/camera/AnimationManager;->mScaleValue:F

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    iget v8, v0, Lcom/android/camera/AnimationManager;->mPivotValue:F

    iget v0, v0, Lcom/android/camera/AnimationManager;->mLastTextureViewHeight:I

    int-to-float v0, v0

    div-float/2addr v8, v0

    move-object v0, p1

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 2697
    iget-object v0, p0, Lcom/android/camera/AnimationManager$DisplayEndView;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$800(Lcom/android/camera/AnimationManager;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    const/4 v0, 0x0

    .line 2698
    invoke-virtual {p1, v0}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    .line 2700
    new-instance v0, Lcom/android/camera/AnimationManager$DisplayEndView$1;

    invoke-direct {v0, p0}, Lcom/android/camera/AnimationManager$DisplayEndView$1;-><init>(Lcom/android/camera/AnimationManager$DisplayEndView;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/ScaleAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 2717
    iget-object p0, p0, Lcom/android/camera/AnimationManager$DisplayEndView;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getPreviewCover()Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    .line 0
    return-void
.end method
