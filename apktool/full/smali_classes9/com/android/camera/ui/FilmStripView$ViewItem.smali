.class Lcom/android/camera/ui/FilmStripView$ViewItem;
.super Ljava/lang/Object;
.source "FilmStripView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilmStripView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewItem"
.end annotation


# instance fields
.field private mDataId:I

.field private mLeftPosition:I

.field private mTranslationXAnimator:Landroid/animation/ValueAnimator;

.field private mView:Landroid/view/View;

.field private mViewArea:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(ILandroid/view/View;Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 471
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 472
    invoke-virtual {p2, v0}, Landroid/view/View;->setPivotX(F)V

    .line 473
    invoke-virtual {p2, v0}, Landroid/view/View;->setPivotY(F)V

    .line 474
    iput p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mDataId:I

    .line 475
    iput-object p2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    const/4 p1, -0x1

    .line 476
    iput p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mLeftPosition:I

    .line 477
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mViewArea:Landroid/graphics/RectF;

    .line 478
    new-instance p1, Landroid/animation/ValueAnimator;

    invoke-direct {p1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    .line 479
    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method private layoutAt(II)V
    .locals 2

    .line 583
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int/2addr v1, p1

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 584
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    add-int/2addr p0, p2

    .line 583
    invoke-virtual {v0, p1, p2, v1, p0}, Landroid/view/View;->layout(IIII)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "CAM_FilmStripView"

    const-string p1, "One of the view children is removed"

    .line 586
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public animateTranslationX(FJLandroid/animation/TimeInterpolator;)V
    .locals 1

    .line 547
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 548
    iget-object p4, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p4, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 549
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    const/4 p3, 0x2

    new-array p3, p3, [F

    iget-object p4, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getTranslationX()F

    move-result p4

    const/4 v0, 0x0

    aput p4, p3, v0

    const/4 p4, 0x1

    aput p1, p3, p4

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 550
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public areaContains(FF)Z
    .locals 0

    .line 630
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mViewArea:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    return p0
.end method

.method public copyGeometry(Lcom/android/camera/ui/FilmStripView$ViewItem;)V
    .locals 2

    .line 641
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getLeftPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->setLeftPosition(I)V

    .line 642
    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getView()Landroid/view/View;

    move-result-object p1

    .line 643
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 644
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public getCenterX()I
    .locals 1

    .line 559
    iget v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mLeftPosition:I

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr v0, p0

    return v0
.end method

.method public getId()I
    .locals 0

    .line 484
    iget p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mDataId:I

    return p0
.end method

.method public getLeftPosition()I
    .locals 0

    .line 499
    iget p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mLeftPosition:I

    return p0
.end method

.method public getScaledTranslationX(F)F
    .locals 0

    .line 509
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p0

    div-float/2addr p0, p1

    return p0
.end method

.method public getScaledTranslationY(F)F
    .locals 0

    .line 504
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result p0

    div-float/2addr p0, p1

    return p0
.end method

.method public getTranslationX()F
    .locals 0

    .line 520
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p0

    return p0
.end method

.method public getTranslationY()F
    .locals 0

    .line 532
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result p0

    return p0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    .line 564
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    return-object p0
.end method

.method public getViewRect()Landroid/graphics/RectF;
    .locals 4

    .line 594
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 595
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 596
    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 597
    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getScaleX()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 598
    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result p0

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    return-object v0
.end method

.method public getWidth()I
    .locals 0

    .line 637
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    return p0
.end method

.method public getX()F
    .locals 0

    .line 571
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result p0

    return p0
.end method

.method public getY()F
    .locals 0

    .line 578
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result p0

    return p0
.end method

.method public layoutIn(Landroid/graphics/Rect;IF)V
    .locals 3

    .line 612
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 613
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mTranslationXAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 614
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mLeftPosition:I

    sub-int/2addr v2, p2

    int-to-float p2, v2

    add-float/2addr p2, v0

    mul-float/2addr p2, p3

    add-float/2addr v1, p2

    float-to-int p2, v1

    .line 615
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p3

    sub-float/2addr p1, v0

    float-to-int p1, p1

    .line 616
    invoke-direct {p0, p2, p1}, Lcom/android/camera/ui/FilmStripView$ViewItem;->layoutAt(II)V

    .line 617
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setScaleX(F)V

    .line 618
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setScaleY(F)V

    .line 621
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    .line 622
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    .line 623
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mViewArea:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 624
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 625
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, p3

    add-float/2addr p0, p2

    .line 623
    invoke-virtual {v0, p1, p2, v1, p0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method postScale(FFFII)V
    .locals 10

    .line 653
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getTranslationX()F

    move-result v0

    .line 654
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getTranslationY()F

    move-result v1

    .line 657
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getX()F

    move-result v2

    sub-float/2addr p1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, p3, v2

    mul-float/2addr p1, v2

    sub-float v4, v0, p1

    .line 658
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    mul-float/2addr p2, v2

    sub-float v5, v1, p2

    .line 659
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    mul-float v6, p1, p3

    .line 660
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    mul-float v7, p1, p3

    move-object v3, p0

    move v8, p4

    move v9, p5

    .line 661
    invoke-virtual/range {v3 .. v9}, Lcom/android/camera/ui/FilmStripView$ViewItem;->updateTransform(FFFFII)V

    return-void
.end method

.method resetTransform()V
    .locals 2

    .line 682
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 683
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 684
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 685
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 489
    iput p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mDataId:I

    return-void
.end method

.method public setLeftPosition(I)V
    .locals 0

    .line 494
    iput p1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mLeftPosition:I

    return-void
.end method

.method public setTranslationX(FF)V
    .locals 0

    .line 542
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    mul-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public setTranslationY(FF)V
    .locals 0

    .line 537
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    mul-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 690
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataID = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mDataId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n\t left = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mLeftPosition:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n\t viewArea = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mViewArea:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\n\t centerX = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView$ViewItem;->getCenterX()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n\t view MeasuredSize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 694
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n\t view Size = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 695
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n\t view scale = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 696
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public translateXBy(FF)V
    .locals 1

    .line 555
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method updateTransform(FFFFII)V
    .locals 3

    .line 667
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p1, v0

    .line 668
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p2, v0

    .line 669
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 670
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    iget-object v2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    .line 671
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p4

    add-float/2addr v2, p2

    invoke-direct {v0, p1, p2, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 669
    invoke-static {v0, p5, p6}, Lcom/android/camera/ui/ZoomView;->adjustToFitInBounds(Landroid/graphics/RectF;II)Landroid/graphics/RectF;

    move-result-object p1

    .line 673
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p2, p3}, Landroid/view/View;->setScaleX(F)V

    .line 674
    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p2, p4}, Landroid/view/View;->setScaleY(F)V

    .line 675
    iget p2, p1, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p2, p3

    .line 676
    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getTop()I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p1, p3

    .line 677
    iget-object p3, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p3, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 678
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$ViewItem;->mView:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
