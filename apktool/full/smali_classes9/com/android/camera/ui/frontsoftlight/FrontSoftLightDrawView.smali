.class public abstract Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;
.super Landroid/view/View;
.source "FrontSoftLightDrawView.java"


# instance fields
.field private isFullWhiteSoftLight:Z

.field private isWHSameCenterSize:Z

.field private mBackgroundRectColor:I

.field private mCenterHeight:I

.field private mCenterRectRoundRadius:I

.field private mCenterRectTopOffset:I

.field private mCenterWidth:I

.field private mDstPaint:Landroid/graphics/Paint;

.field private mHeightRatio:F

.field private mPorterDuffXfermode:Landroid/graphics/PorterDuffXfermode;

.field private mPreviewHeight:I

.field private mPreviewRatio:F

.field private mPreviewWidth:I

.field private mSrcPaint:Landroid/graphics/Paint;

.field private mViewHeight:I

.field private mViewWidth:I

.field private mWidthRatio:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 15
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mBackgroundRectColor:I

    const/high16 p1, 0x3f000000    # 0.5f

    .line 20
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mWidthRatio:F

    .line 21
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mHeightRatio:F

    const/4 p1, 0x0

    .line 27
    iput-boolean p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isWHSameCenterSize:Z

    const/16 p2, 0x1e

    .line 29
    iput p2, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectRoundRadius:I

    const/high16 p2, 0x3f400000    # 0.75f

    .line 30
    iput p2, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewRatio:F

    .line 31
    iput-boolean p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isFullWhiteSoftLight:Z

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 43
    invoke-virtual {p0, p2, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 44
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mDstPaint:Landroid/graphics/Paint;

    const-string p3, "#fef8e0"

    .line 45
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 47
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mSrcPaint:Landroid/graphics/Paint;

    .line 48
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPorterDuffXfermode:Landroid/graphics/PorterDuffXfermode;

    return-void
.end method


# virtual methods
.method public getBackgroundRectAlpha()I
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mDstPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/graphics/Paint;->getAlpha()I

    move-result p0

    return p0
.end method

.method public getCenterRectRoundRadius()I
    .locals 0

    .line 88
    iget p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectRoundRadius:I

    return p0
.end method

.method public getCenterRectTopOffset()I
    .locals 0

    .line 79
    iget p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectTopOffset:I

    return p0
.end method

.method public isFullWhiteSoftLight()Z
    .locals 0

    .line 101
    iget-boolean p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isFullWhiteSoftLight:Z

    return p0
.end method

.method public isWHSameCenterSize()Z
    .locals 0

    .line 71
    iget-boolean p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isWHSameCenterSize:Z

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 126
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 127
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 128
    iget v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mViewWidth:I

    int-to-float v3, v0

    iget v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mViewHeight:I

    int-to-float v4, v0

    iget-object v5, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mDstPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 130
    invoke-virtual {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isFullWhiteSoftLight()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mSrcPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPorterDuffXfermode:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 140
    iget-boolean v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isWHSameCenterSize:Z

    if-eqz v0, :cond_1

    .line 141
    iget v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewWidth:I

    iget v1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterWidth:I

    sub-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 142
    iget v3, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewHeight:I

    sub-int v4, v3, v1

    div-int/lit8 v4, v4, 0x2

    iget v5, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectTopOffset:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    add-int/2addr v0, v1

    .line 143
    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-int/2addr v3, v1

    .line 144
    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v5

    int-to-float v1, v3

    goto :goto_0

    .line 146
    :cond_1
    iget v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewWidth:I

    iget v1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterWidth:I

    sub-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 147
    iget v3, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewHeight:I

    iget v4, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterHeight:I

    sub-int v5, v3, v4

    div-int/lit8 v5, v5, 0x2

    iget v6, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectTopOffset:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    add-int/2addr v0, v1

    .line 148
    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-int/2addr v3, v4

    .line 149
    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v6

    int-to-float v1, v3

    move v4, v5

    .line 151
    :goto_0
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v2, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sub-float/2addr v0, v2

    float-to-int v0, v0

    .line 153
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectRoundRadius:I

    int-to-float v1, v0

    int-to-float v0, v0

    .line 154
    iget-object v2, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mSrcPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 155
    iget-object p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mSrcPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 156
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 110
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 111
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 112
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mViewWidth:I

    .line 113
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mViewHeight:I

    .line 114
    iget p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mViewWidth:I

    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewWidth:I

    int-to-float p2, p1

    .line 115
    iget v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewRatio:F

    mul-float/2addr p2, v0

    float-to-int p2, p2

    iput p2, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewHeight:I

    int-to-float p1, p1

    .line 120
    iget v0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mWidthRatio:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterWidth:I

    int-to-float p1, p2

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 121
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterHeight:I

    return-void
.end method

.method public setBackgroundRectAlpha(I)V
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mDstPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setBackgroundRectColor(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mBackgroundRectColor:I

    .line 54
    iget-object p0, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mDstPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setCenterRectRoundRadius(I)V
    .locals 0

    .line 92
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectRoundRadius:I

    return-void
.end method

.method public setCenterRectTopOffset(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mCenterRectTopOffset:I

    .line 84
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setFullWhiteSoftLight(Z)V
    .locals 0

    .line 105
    iput-boolean p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isFullWhiteSoftLight:Z

    return-void
.end method

.method public setPreviewScale(F)V
    .locals 0

    .line 96
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mPreviewRatio:F

    .line 97
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setWHCenterRatio(FF)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mWidthRatio:F

    .line 67
    iput p2, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->mHeightRatio:F

    return-void
.end method

.method public setWHSameCenterSize(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->isWHSameCenterSize:Z

    return-void
.end method
