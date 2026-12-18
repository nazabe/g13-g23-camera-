.class Lcom/android/camera/AnimationManager$7;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->startCameraSwitchAnimation2(ILandroid/widget/ImageView;Landroid/widget/ImageView;Landroid/graphics/Bitmap;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$imageView2:Landroid/widget/ImageView;

.field final synthetic val$mRotateAngle:F


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;FLandroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 718
    iput-object p1, p0, Lcom/android/camera/AnimationManager$7;->this$0:Lcom/android/camera/AnimationManager;

    iput p2, p0, Lcom/android/camera/AnimationManager$7;->val$mRotateAngle:F

    iput-object p3, p0, Lcom/android/camera/AnimationManager$7;->val$imageView2:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/android/camera/AnimationManager$7;->val$imageView:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 721
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 722
    iget v0, p0, Lcom/android/camera/AnimationManager$7;->val$mRotateAngle:F

    div-float v0, p1, v0

    .line 723
    iget-object v1, p0, Lcom/android/camera/AnimationManager$7;->val$imageView2:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setPivotY(F)V

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p1

    const/high16 v2, -0x3d4c0000    # -90.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_0

    .line 725
    iget-object v2, p0, Lcom/android/camera/AnimationManager$7;->val$imageView2:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setRotationX(F)V

    goto :goto_0

    .line 727
    :cond_0
    iget-object v1, p0, Lcom/android/camera/AnimationManager$7;->val$imageView2:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 728
    :goto_0
    iget-object v1, p0, Lcom/android/camera/AnimationManager$7;->val$imageView2:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/AnimationManager$7;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, v2, Lcom/android/camera/AnimationManager;->mTempLastHeight:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 730
    iget-object v1, p0, Lcom/android/camera/AnimationManager$7;->val$imageView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/AnimationManager$7;->this$0:Lcom/android/camera/AnimationManager;

    iget v2, v2, Lcom/android/camera/AnimationManager;->mTempLastHeight:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setPivotY(F)V

    .line 731
    iget-object v1, p0, Lcom/android/camera/AnimationManager$7;->val$imageView:Landroid/widget/ImageView;

    const/high16 v2, 0x42b40000    # 90.0f

    add-float/2addr p1, v2

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setRotationX(F)V

    .line 732
    iget-object p1, p0, Lcom/android/camera/AnimationManager$7;->val$imageView:Landroid/widget/ImageView;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$7;->this$0:Lcom/android/camera/AnimationManager;

    iget p0, p0, Lcom/android/camera/AnimationManager;->mTempLastHeight:I

    int-to-float v1, p0

    mul-float/2addr v1, v0

    int-to-float p0, p0

    sub-float/2addr v1, p0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setTranslationY(F)V

    return-void
.end method
