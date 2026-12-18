.class Lcom/android/camera/Camera2GraphView;
.super Landroid/view/View;
.source "CaptureModule.java"


# static fields
.field private static final STATS_SIZE:I = 0x100

.field private static final TAG:Ljava/lang/String; = "GraphView"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private mCaptureModule:Lcom/android/camera/CaptureModule;

.field private mEnd:I

.field private mHeight:F

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintRect:Landroid/graphics/Paint;

.field private mScale:F

.field private mStart:I

.field private mWidth:F

.field private scaled:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 12703
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 12689
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/Camera2GraphView;->mPaint:Landroid/graphics/Paint;

    .line 12690
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/Camera2GraphView;->mPaintRect:Landroid/graphics/Paint;

    .line 12691
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    iput-object p1, p0, Lcom/android/camera/Camera2GraphView;->mCanvas:Landroid/graphics/Canvas;

    const/high16 p1, 0x40400000    # 3.0f

    .line 12692
    iput p1, p0, Lcom/android/camera/Camera2GraphView;->mScale:F

    .line 12705
    iget-object p1, p0, Lcom/android/camera/Camera2GraphView;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFlags(I)V

    .line 12706
    iget-object p1, p0, Lcom/android/camera/Camera2GraphView;->mPaintRect:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 12707
    iget-object p0, p0, Lcom/android/camera/Camera2GraphView;->mPaintRect:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public PreviewChanged()V
    .locals 0

    .line 12774
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 12725
    iget-object v1, v0, Lcom/android/camera/Camera2GraphView;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-nez v1, :cond_0

    iget-boolean v1, v1, Lcom/android/camera/CaptureModule;->mHiston:Z

    if-nez v1, :cond_0

    const-string v0, "GraphView"

    const-string v1, "returning as histogram is off "

    .line 12726
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 12730
    :cond_0
    iget-object v1, v0, Lcom/android/camera/Camera2GraphView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_7

    .line 12731
    iget-object v1, v0, Lcom/android/camera/Camera2GraphView;->mPaint:Landroid/graphics/Paint;

    .line 12732
    iget-object v8, v0, Lcom/android/camera/Camera2GraphView;->mCanvas:Landroid/graphics/Canvas;

    .line 12734
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->mHeight:F

    const/high16 v3, 0x41200000    # 10.0f

    sub-float v9, v2, v3

    .line 12735
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->mWidth:F

    sub-float v10, v2, v3

    const/high16 v11, 0x43800000    # 256.0f

    div-float v12, v10, v11

    const v2, -0x555556

    .line 12740
    invoke-virtual {v8, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    const/high16 v2, -0x1000000

    .line 12741
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v13, 0x0

    move v14, v13

    :goto_0
    int-to-float v2, v14

    const/high16 v15, 0x42000000    # 32.0f

    div-float v3, v9, v15

    cmpg-float v2, v2, v3

    const/high16 v16, 0x40a00000    # 5.0f

    if-gtz v2, :cond_1

    mul-int/lit8 v2, v14, 0x20

    int-to-float v2, v2

    add-float v6, v2, v16

    const/high16 v3, 0x40a00000    # 5.0f

    add-float v5, v10, v16

    move-object v2, v8

    move v4, v6

    move-object v7, v1

    .line 12745
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    int-to-float v2, v13

    div-float v3, v10, v15

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_2

    mul-int/lit8 v2, v13, 0x20

    int-to-float v2, v2

    add-float v5, v2, v16

    const/high16 v4, 0x40a00000    # 5.0f

    add-float v6, v9, v16

    move-object v2, v8

    move v3, v5

    move-object v7, v1

    .line 12749
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 12751
    :cond_2
    sget-object v1, Lcom/android/camera/CaptureModule;->statsdata:[I

    monitor-enter v1

    .line 12753
    :try_start_0
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->mStart:I

    const/high16 v3, -0x80000000

    :goto_2
    iget v4, v0, Lcom/android/camera/Camera2GraphView;->mEnd:I

    if-ge v2, v4, :cond_4

    .line 12754
    sget-object v4, Lcom/android/camera/CaptureModule;->statsdata:[I

    aget v4, v4, v2

    if-ge v3, v4, :cond_3

    move v3, v4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    int-to-float v2, v3

    .line 12758
    iput v2, v0, Lcom/android/camera/Camera2GraphView;->mScale:F

    .line 12759
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->mStart:I

    move v10, v2

    :goto_3
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->mEnd:I

    const/4 v3, 0x0

    if-ge v10, v2, :cond_6

    .line 12760
    sget-object v2, Lcom/android/camera/CaptureModule;->statsdata:[I

    aget v2, v2, v10

    int-to-float v2, v2

    iget v4, v0, Lcom/android/camera/Camera2GraphView;->mScale:F

    div-float/2addr v2, v4

    mul-float/2addr v2, v11

    iput v2, v0, Lcom/android/camera/Camera2GraphView;->scaled:F

    cmpl-float v2, v2, v11

    if-ltz v2, :cond_5

    .line 12762
    iput v11, v0, Lcom/android/camera/Camera2GraphView;->scaled:F

    .line 12763
    :cond_5
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->mStart:I

    sub-int v4, v10, v2

    add-int/lit8 v4, v4, 0x1

    int-to-float v4, v4

    mul-float/2addr v3, v4

    sub-int v2, v10, v2

    int-to-float v2, v2

    mul-float/2addr v2, v12

    add-float/2addr v3, v2

    add-float v3, v3, v16

    add-float v4, v9, v16

    add-float v5, v3, v12

    .line 12766
    iget v2, v0, Lcom/android/camera/Camera2GraphView;->scaled:F

    sub-float v6, v4, v2

    .line 12767
    iget-object v7, v0, Lcom/android/camera/Camera2GraphView;->mPaintRect:Landroid/graphics/Paint;

    move-object v2, v8

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 12769
    :cond_6
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12770
    iget-object v0, v0, Lcom/android/camera/Camera2GraphView;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    move-object/from16 v2, p1

    invoke-virtual {v2, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_4

    :catchall_0
    move-exception v0

    .line 12769
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_7
    :goto_4
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 12717
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/Camera2GraphView;->mBitmap:Landroid/graphics/Bitmap;

    .line 12718
    iget-object v1, p0, Lcom/android/camera/Camera2GraphView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    int-to-float v0, p1

    .line 12719
    iput v0, p0, Lcom/android/camera/Camera2GraphView;->mWidth:F

    int-to-float v0, p2

    .line 12720
    iput v0, p0, Lcom/android/camera/Camera2GraphView;->mHeight:F

    .line 12721
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    return-void
.end method

.method public setCaptureModuleObject(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 12778
    iput-object p1, p0, Lcom/android/camera/Camera2GraphView;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-void
.end method
