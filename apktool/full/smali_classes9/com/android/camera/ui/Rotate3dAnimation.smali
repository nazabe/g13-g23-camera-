.class public Lcom/android/camera/ui/Rotate3dAnimation;
.super Landroid/view/animation/Animation;
.source "Rotate3dAnimation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_Rotate3dAnimation"


# instance fields
.field private mCamera:Landroid/graphics/Camera;

.field private final mCenterX:F

.field private final mCenterY:F

.field private final mDepthZ:F

.field private final mFromDegrees:F

.field private final mReverse:Z

.field private final mToDegrees:F


# direct methods
.method public constructor <init>(FFFFFZ)V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    .line 24
    iput p1, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mFromDegrees:F

    .line 25
    iput p2, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mToDegrees:F

    .line 26
    iput p3, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mCenterX:F

    .line 27
    iput p4, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mCenterY:F

    .line 28
    iput p5, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mDepthZ:F

    .line 29
    iput-boolean p6, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mReverse:Z

    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 6

    .line 41
    iget v0, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mFromDegrees:F

    .line 43
    iget v1, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mToDegrees:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 46
    iget v1, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mCenterX:F

    .line 47
    iget v2, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mCenterY:F

    .line 48
    iget-object v3, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mCamera:Landroid/graphics/Camera;

    .line 50
    invoke-virtual {p2}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    .line 52
    invoke-virtual {v3}, Landroid/graphics/Camera;->save()V

    .line 53
    iget-boolean v4, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mReverse:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    .line 54
    iget p0, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mDepthZ:F

    mul-float/2addr p0, p1

    invoke-virtual {v3, v5, v5, p0}, Landroid/graphics/Camera;->translate(FFF)V

    goto :goto_0

    .line 56
    :cond_0
    iget p0, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mDepthZ:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, p1

    mul-float/2addr p0, v4

    invoke-virtual {v3, v5, v5, p0}, Landroid/graphics/Camera;->translate(FFF)V

    .line 58
    :goto_0
    invoke-virtual {v3, v0}, Landroid/graphics/Camera;->rotateY(F)V

    .line 60
    invoke-virtual {v3, p2}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    .line 61
    invoke-virtual {v3}, Landroid/graphics/Camera;->restore()V

    neg-float p0, v1

    neg-float p1, v2

    .line 63
    invoke-virtual {p2, p0, p1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 64
    invoke-virtual {p2, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public initialize(IIII)V
    .locals 0

    .line 35
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/animation/Animation;->initialize(IIII)V

    .line 36
    new-instance p1, Landroid/graphics/Camera;

    invoke-direct {p1}, Landroid/graphics/Camera;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/Rotate3dAnimation;->mCamera:Landroid/graphics/Camera;

    return-void
.end method
