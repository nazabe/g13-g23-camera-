.class public Lcom/android/camera/ui/tabedit/CameraTabEditDraw;
.super Ljava/lang/Object;
.source "CameraTabEditDraw.java"


# instance fields
.field private mBitmapPaint:Landroid/graphics/Paint;

.field private mContext:Landroid/content/Context;

.field private mDrawImageSize:I

.field private mIsBlank:Z

.field private mTabModeBean:Lcom/android/camera/ui/tabedit/CameraTabModeBean;

.field private mTabModeRect:Landroid/graphics/RectF;

.field private mTabModeTextRect:Landroid/graphics/RectF;

.field private mTextPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mIsBlank:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/ui/tabedit/CameraTabModeBean;Landroid/graphics/Paint;Landroid/graphics/Paint;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    .line 29
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mContext:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeBean:Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    .line 31
    iput-object p3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mBitmapPaint:Landroid/graphics/Paint;

    .line 32
    iput-object p4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTextPaint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public getBitmapPaint()Landroid/graphics/Paint;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mBitmapPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public getTabModeBean()Lcom/android/camera/ui/tabedit/CameraTabModeBean;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeBean:Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    return-object p0
.end method

.method public getTabModeRect()Landroid/graphics/RectF;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeRect:Landroid/graphics/RectF;

    return-object p0
.end method

.method public getTabModeTextRect()Landroid/graphics/RectF;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeTextRect:Landroid/graphics/RectF;

    return-object p0
.end method

.method public getTextPaint()Landroid/graphics/Paint;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTextPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public isBlank()Z
    .locals 0

    .line 106
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mIsBlank:Z

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 40
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeBean:Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    invoke-virtual {v1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeIcon()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/camera/ui/tabedit/ImageUtils;->getVectorBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 41
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeRect:Landroid/graphics/RectF;

    .line 42
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeRect:Landroid/graphics/RectF;

    .line 43
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeRect:Landroid/graphics/RectF;

    .line 44
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget v6, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    .line 54
    iget-object v3, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeTextRect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->bottom:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    .line 61
    iget-object v1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeTextRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    float-to-int v1, v1

    .line 62
    iget-object v2, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeBean:Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    invoke-virtual {v2}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeName()Ljava/lang/String;

    move-result-object v2

    int-to-float v1, v1

    int-to-float v0, v0

    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setBitmapPaint(Landroid/graphics/Paint;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mBitmapPaint:Landroid/graphics/Paint;

    return-void
.end method

.method public setImageDrawWidth(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mDrawImageSize:I

    return-void
.end method

.method public setTabModeBean(Lcom/android/camera/ui/tabedit/CameraTabModeBean;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeBean:Lcom/android/camera/ui/tabedit/CameraTabModeBean;

    return-void
.end method

.method public setTabModeRect(Landroid/graphics/RectF;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeRect:Landroid/graphics/RectF;

    return-void
.end method

.method public setTabModeTextRect(Landroid/graphics/RectF;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTabModeTextRect:Landroid/graphics/RectF;

    return-void
.end method

.method public setTextPaint(Landroid/graphics/Paint;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabEditDraw;->mTextPaint:Landroid/graphics/Paint;

    return-void
.end method
