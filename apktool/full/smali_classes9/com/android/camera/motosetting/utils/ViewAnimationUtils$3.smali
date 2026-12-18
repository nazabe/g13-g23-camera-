.class Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;
.super Landroid/view/animation/Animation;
.source "ViewAnimationUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/utils/ViewAnimationUtils;->collapse(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$initialHeight:I

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;I)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;->val$v:Landroid/view/View;

    iput p2, p0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;->val$initialHeight:I

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p2, p1, p2

    if-nez p2, :cond_0

    .line 66
    iget-object p0, p0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;->val$v:Landroid/view/View;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 68
    :cond_0
    iget-object p2, p0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;->val$v:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget v0, p0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;->val$initialHeight:I

    int-to-float v1, v0

    mul-float/2addr v1, p1

    float-to-int p1, v1

    sub-int/2addr v0, p1

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 69
    iget-object p0, p0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;->val$v:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :goto_0
    return-void
.end method

.method public willChangeBounds()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method
