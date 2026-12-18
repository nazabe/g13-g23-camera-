.class public Lcom/android/camera/ui/DotsView;
.super Landroid/view/View;
.source "DotsView.java"


# instance fields
.field private mItems:Lcom/android/camera/ui/DotsViewItem;

.field private mPosition:I

.field private mPositionOffset:F

.field private mTargetPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 47
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/DotsView;->mTargetPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    .line 48
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    iget-object p0, p0, Lcom/android/camera/ui/DotsView;->mTargetPaint:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private drawDot(Landroid/graphics/Canvas;FFFZ)V
    .locals 1

    if-eqz p5, :cond_0

    .line 91
    iget-object p5, p0, Lcom/android/camera/ui/DotsView;->mTargetPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 92
    iget-object p0, p0, Lcom/android/camera/ui/DotsView;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 94
    :cond_0
    iget-object p5, p0, Lcom/android/camera/ui/DotsView;->mTargetPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-object p0, p0, Lcom/android/camera/ui/DotsView;->mTargetPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 68
    iget-object v0, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    if-nez v0, :cond_0

    return-void

    .line 72
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v1}, Lcom/android/camera/ui/DotsViewItem;->getTotalItemNums()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    div-int/2addr v0, v1

    .line 73
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v2}, Lcom/android/camera/ui/DotsViewItem;->getTotalItemNums()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    div-int/2addr v1, v2

    .line 74
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    .line 75
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    const/4 v3, 0x0

    .line 76
    :goto_0
    iget-object v4, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v4}, Lcom/android/camera/ui/DotsViewItem;->getTotalItemNums()I

    move-result v4

    if-ge v3, v4, :cond_4

    add-int/lit8 v4, v3, -0x1

    .line 77
    iget v5, p0, Lcom/android/camera/ui/DotsView;->mPosition:I

    const/4 v6, 0x0

    if-ne v4, v5, :cond_1

    iget v4, p0, Lcom/android/camera/ui/DotsView;->mPositionOffset:F

    cmpl-float v7, v4, v6

    if-lez v7, :cond_1

    add-int/lit8 v5, v3, 0x1

    mul-int/2addr v5, v0

    int-to-float v8, v5

    int-to-float v9, v2

    mul-float/2addr v4, v1

    add-float v10, v1, v4

    .line 78
    iget-object v4, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v4, v3}, Lcom/android/camera/ui/DotsViewItem;->isChosen(I)Z

    move-result v11

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lcom/android/camera/ui/DotsView;->drawDot(Landroid/graphics/Canvas;FFFZ)V

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v3, 0x1

    if-ne v4, v5, :cond_2

    .line 79
    iget v7, p0, Lcom/android/camera/ui/DotsView;->mPositionOffset:F

    cmpg-float v6, v7, v6

    if-gez v6, :cond_2

    mul-int/2addr v4, v0

    int-to-float v10, v4

    int-to-float v11, v2

    mul-float/2addr v7, v1

    sub-float v12, v1, v7

    .line 80
    iget-object v4, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v4, v3}, Lcom/android/camera/ui/DotsViewItem;->isChosen(I)Z

    move-result v13

    move-object v8, p0

    move-object v9, p1

    invoke-direct/range {v8 .. v13}, Lcom/android/camera/ui/DotsView;->drawDot(Landroid/graphics/Canvas;FFFZ)V

    goto :goto_1

    :cond_2
    if-ne v3, v5, :cond_3

    mul-int/2addr v4, v0

    int-to-float v7, v4

    int-to-float v8, v2

    .line 82
    iget v4, p0, Lcom/android/camera/ui/DotsView;->mPositionOffset:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    mul-float/2addr v5, v1

    add-float v9, v1, v5

    iget-object v4, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v4, v3}, Lcom/android/camera/ui/DotsViewItem;->isChosen(I)Z

    move-result v10

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lcom/android/camera/ui/DotsView;->drawDot(Landroid/graphics/Canvas;FFFZ)V

    goto :goto_1

    :cond_3
    mul-int/2addr v4, v0

    int-to-float v6, v4

    int-to-float v7, v2

    .line 84
    iget-object v4, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    invoke-interface {v4, v3}, Lcom/android/camera/ui/DotsViewItem;->isChosen(I)Z

    move-result v9

    move-object v4, p0

    move-object v5, p1

    move v8, v1

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/ui/DotsView;->drawDot(Landroid/graphics/Canvas;FFFZ)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public setItems(Lcom/android/camera/ui/DotsViewItem;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/android/camera/ui/DotsView;->mItems:Lcom/android/camera/ui/DotsViewItem;

    return-void
.end method

.method public update()V
    .locals 0

    .line 63
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public update(IF)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/android/camera/ui/DotsView;->mPosition:I

    .line 54
    iput p2, p0, Lcom/android/camera/ui/DotsView;->mPositionOffset:F

    .line 55
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
