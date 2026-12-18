.class public Lcom/android/camera/motosetting/utils/ViewAnimationUtils;
.super Ljava/lang/Object;
.source "ViewAnimationUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_ViewAnimationUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static collapse(Landroid/view/View;)V
    .locals 4

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    .line 61
    new-instance v1, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;

    invoke-direct {v1, p0, v0}, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$3;-><init>(Landroid/view/View;I)V

    .line 79
    new-instance v0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$4;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$4;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const-wide/16 v2, 0x12c

    .line 95
    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 v0, 0x1

    .line 96
    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 97
    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    .line 98
    invoke-virtual {p0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static expand(Landroid/view/View;)V
    .locals 4

    const/4 v0, -0x1

    const/4 v1, -0x2

    .line 13
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->measure(II)V

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    .line 15
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, 0x0

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 16
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 18
    new-instance v1, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$1;

    invoke-direct {v1, p0, v0}, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$1;-><init>(Landroid/view/View;I)V

    .line 34
    new-instance v0, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$2;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/utils/ViewAnimationUtils$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const-wide/16 v2, 0x12c

    .line 52
    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 v0, 0x1

    .line 53
    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 54
    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    .line 55
    invoke-virtual {p0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
