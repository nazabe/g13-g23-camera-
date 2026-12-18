.class Lcom/android/camera/Camera2BEBitMap;
.super Landroid/view/View;
.source "CaptureModule.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BGGraphView"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private mCaptureModule:Lcom/android/camera/CaptureModule;

.field private mHeight:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintRect:Landroid/graphics/Paint;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 12852
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 12842
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mPaint:Landroid/graphics/Paint;

    .line 12843
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mPaintRect:Landroid/graphics/Paint;

    .line 12844
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    iput-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mCanvas:Landroid/graphics/Canvas;

    const/16 p1, 0x1e0

    .line 12853
    iput p1, p0, Lcom/android/camera/Camera2BEBitMap;->mWidth:I

    const/16 p2, 0x280

    .line 12854
    iput p2, p0, Lcom/android/camera/Camera2BEBitMap;->mHeight:I

    .line 12855
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mBitmap:Landroid/graphics/Bitmap;

    .line 12856
    iget-object p2, p0, Lcom/android/camera/Camera2BEBitMap;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 12857
    iget-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFlags(I)V

    .line 12858
    iget-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mPaintRect:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 12859
    iget-object p0, p0, Lcom/android/camera/Camera2BEBitMap;->mPaintRect:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public PreviewChanged()V
    .locals 0

    .line 12889
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 12873
    iget-object v0, p0, Lcom/android/camera/Camera2BEBitMap;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-nez v0, :cond_0

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mBEStatson:Z

    if-nez v0, :cond_0

    const-string p0, "BGGraphView"

    const-string p1, "returning as BE stats is off"

    .line 12874
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 12878
    :cond_0
    iget-object v0, p0, Lcom/android/camera/Camera2BEBitMap;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 12879
    iget-object v0, p0, Lcom/android/camera/Camera2BEBitMap;->mCanvas:Landroid/graphics/Canvas;

    const v1, -0x555556

    .line 12880
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 12882
    sget-object v0, Lcom/android/camera/CaptureModule;->be_statsdata:[I

    monitor-enter v0

    .line 12883
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/Camera2BEBitMap;->mBitmap:Landroid/graphics/Bitmap;

    sget-object v2, Lcom/android/camera/CaptureModule;->be_statsdata:[I

    const/4 v3, 0x0

    const/16 v4, 0x1e0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1e0

    const/16 v8, 0x280

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 12884
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12885
    iget-object p0, p0, Lcom/android/camera/Camera2BEBitMap;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 12884
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 12864
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 12865
    iget v1, p0, Lcom/android/camera/Camera2BEBitMap;->mWidth:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 12866
    iget v1, p0, Lcom/android/camera/Camera2BEBitMap;->mHeight:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 12867
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 12868
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    return-void
.end method

.method public setCaptureModuleObject(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 12893
    iput-object p1, p0, Lcom/android/camera/Camera2BEBitMap;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-void
.end method
