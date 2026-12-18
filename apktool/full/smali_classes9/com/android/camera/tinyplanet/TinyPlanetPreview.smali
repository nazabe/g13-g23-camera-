.class public Lcom/android/camera/tinyplanet/TinyPlanetPreview;
.super Landroid/view/View;
.source "TinyPlanetPreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;
    }
.end annotation


# instance fields
.field private mLock:Ljava/util/concurrent/locks/Lock;

.field private mPaint:Landroid/graphics/Paint;

.field private mPreview:Landroid/graphics/Bitmap;

.field private mPreviewSizeListener:Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;

.field private mSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mSize:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mSize:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mSize:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 81
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 82
    iget-object v0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mLock:Ljava/util/concurrent/locks/Lock;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 84
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPreview:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPreview:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    :cond_0
    iget-object p0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 89
    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 105
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    .line 106
    iget-object p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPreviewSizeListener:Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;

    if-eqz p1, :cond_0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 112
    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_0

    .line 115
    iget-object p0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPreviewSizeListener:Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;

    if-eqz p0, :cond_0

    .line 116
    invoke-interface {p0, p1}, Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;->onSizeChanged(I)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 95
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 96
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 99
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 100
    invoke-virtual {p0, p1, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;Ljava/util/concurrent/locks/Lock;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPreview:Landroid/graphics/Bitmap;

    .line 68
    iput-object p2, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mLock:Ljava/util/concurrent/locks/Lock;

    .line 69
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setPreviewSizeChangeListener(Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mPreviewSizeListener:Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;

    .line 74
    iget p0, p0, Lcom/android/camera/tinyplanet/TinyPlanetPreview;->mSize:I

    if-lez p0, :cond_0

    .line 75
    invoke-interface {p1, p0}, Lcom/android/camera/tinyplanet/TinyPlanetPreview$PreviewSizeListener;->onSizeChanged(I)V

    :cond_0
    return-void
.end method
