.class public Lcom/android/camera/panorama/PanoThumbLandView;
.super Landroid/view/TextureView;
.source "PanoThumbLandView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static final STOP_CAPTURE:I = 0x1

.field private static TAG:Ljava/lang/String; = "PanoThumbLandView"


# instance fields
.field private final ERROR_LINE_LTR:I

.field private final ERROR_LINE_RTL:I

.field private final STARTING_LINE_LTR:I

.field private final STARTING_LINE_RTL:I

.field private downArrowBitmap:Landroid/graphics/Bitmap;

.field private isDestroyed:Z

.field private mAnchorRect:Landroid/graphics/Rect;

.field private mBitmapPanoArrow:Landroid/graphics/Bitmap;

.field private mBottom:I

.field private mCanvas:Landroid/graphics/Canvas;

.field private mDirection:I

.field private mDrawPanoThumbRunnable:Ljava/lang/Runnable;

.field private mDrawPanoThumbThread:Ljava/lang/Thread;

.field private mFrameNum:I

.field private mIfDraw:Z

.field private mLandArchWithHalf:I

.field private mLandArrowSpace:I

.field private mLandMaxHeight:I

.field private mLandMaxOffset:I

.field private mLandPreviewHeight:I

.field private mLandPreviewWidth:I

.field private mLandThumbnail_Height:I

.field private mLandThumbnail_Width:I

.field private mLeft:F

.field private final mLock:Ljava/lang/Object;

.field private mMiddleLine:I

.field private mOffsetH:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

.field private mPortMax_Width:I

.field private mRight:F

.field private mScreenWidthPano:I

.field private mShakeX:I

.field private mShakeY:I

.field private mStartTime:J

.field private mThumb:Landroid/graphics/Bitmap;

.field private mThumbBuffer:Landroid/graphics/Bitmap;

.field private mTop:I

.field private mUiHandler:Landroid/os/Handler;

.field private oldOrientation:I

.field private radius:I

.field private upArrowBitmap:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 190
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 31
    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumbBuffer:Landroid/graphics/Bitmap;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->isDestroyed:Z

    .line 36
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mFrameNum:I

    const-wide/16 v1, 0x0

    .line 37
    iput-wide v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mStartTime:J

    const/16 v1, 0x64

    .line 43
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    .line 44
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    const/16 v2, 0xc8

    .line 45
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandThumbnail_Width:I

    .line 46
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandThumbnail_Height:I

    .line 47
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    .line 48
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxHeight:I

    .line 49
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPortMax_Width:I

    const/16 v2, 0xa0

    .line 52
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandPreviewHeight:I

    const/16 v2, 0x78

    .line 53
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandPreviewWidth:I

    const/16 v2, 0x3c

    .line 54
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    const/16 v2, 0x14

    .line 55
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArrowSpace:I

    .line 57
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxOffset:I

    const/4 v2, 0x1

    .line 60
    iput-boolean v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mIfDraw:Z

    .line 91
    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDrawPanoThumbThread:Ljava/lang/Thread;

    .line 92
    new-instance v2, Lcom/android/camera/panorama/PanoThumbLandView$1;

    invoke-direct {v2, p0}, Lcom/android/camera/panorama/PanoThumbLandView$1;-><init>(Lcom/android/camera/panorama/PanoThumbLandView;)V

    iput-object v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDrawPanoThumbRunnable:Ljava/lang/Runnable;

    const/16 v2, 0x118

    .line 217
    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->STARTING_LINE_LTR:I

    .line 218
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->ERROR_LINE_LTR:I

    const/16 v1, 0x320

    .line 219
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->STARTING_LINE_RTL:I

    const/16 v1, 0x3d4

    .line 220
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->ERROR_LINE_RTL:I

    .line 221
    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 222
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeX:I

    const/4 v1, -0x1

    .line 223
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    .line 224
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->oldOrientation:I

    .line 225
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mMiddleLine:I

    .line 226
    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mAnchorRect:Landroid/graphics/Rect;

    .line 229
    iget p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    iput p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->radius:I

    .line 191
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0703a5

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxOffset:I

    .line 192
    invoke-virtual {p0}, Landroid/view/TextureView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f080188

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->downArrowBitmap:Landroid/graphics/Bitmap;

    .line 194
    invoke-virtual {p0}, Landroid/view/TextureView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08018e

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->upArrowBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/panorama/PanoThumbLandView;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->isDestroyed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumbBuffer:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumbBuffer:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/panorama/PanoThumbLandView;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mIfDraw:Z

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/panorama/PanoThumbLandView;)Ljava/lang/Object;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/PanoThumbLandView;->checkBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/camera/panorama/PanoThumbLandView;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/panorama/PanoThumbLandView;)Landroid/graphics/Canvas;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    return-object p0
.end method

.method static synthetic access$702(Lcom/android/camera/panorama/PanoThumbLandView;Landroid/graphics/Canvas;)Landroid/graphics/Canvas;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    return-object p1
.end method

.method static synthetic access$800(Lcom/android/camera/panorama/PanoThumbLandView;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoThumbLandView;->drawThumb()V

    return-void
.end method

.method static synthetic access$900(Lcom/android/camera/panorama/PanoThumbLandView;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoThumbLandView;->drawLandArrow()V

    return-void
.end method

.method private checkBitmap(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 156
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 157
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 158
    iget v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mOffsetH:I

    mul-int/lit8 v3, v2, 0x2

    sub-int/2addr v0, v3

    const/4 v3, 0x0

    invoke-static {p1, v2, v3, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    return-void
.end method

.method private drawLandArrow()V
    .locals 7

    .line 292
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->oldOrientation:I

    iget v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    if-eq v0, v1, :cond_2

    .line 293
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    if-nez v0, :cond_1

    .line 294
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->downArrowBitmap:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 297
    :cond_1
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->upArrowBitmap:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 301
    :goto_0
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->oldOrientation:I

    .line 304
    :cond_2
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    const/16 v1, -0x2f0

    if-ge v0, v1, :cond_3

    .line 305
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    goto :goto_1

    :cond_3
    const/16 v1, 0x2f0

    if-le v0, v1, :cond_4

    .line 307
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    .line 309
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 312
    :cond_5
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 313
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    const/16 v2, 0x118

    const/16 v3, 0x64

    if-ne v0, v3, :cond_6

    move v0, v2

    :cond_6
    iget v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArrowSpace:I

    add-int/2addr v0, v4

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    sub-int/2addr v0, v4

    int-to-float v0, v0

    iget-object v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 314
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    .line 313
    invoke-direct {p0, v0, v4, v1}, Lcom/android/camera/panorama/PanoThumbLandView;->getLandLimitedValue(FFF)F

    .line 315
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    div-int/lit8 v0, v0, 0x8

    .line 316
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    iget v5, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mMiddleLine:I

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    div-int/lit8 v6, v6, 0x8

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0xa

    int-to-float v5, v5

    .line 317
    iget v6, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    if-ne v6, v3, :cond_7

    goto :goto_2

    :cond_7
    move v2, v6

    :goto_2
    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArrowSpace:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 318
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 317
    invoke-direct {p0, v2, v3, v1}, Lcom/android/camera/panorama/PanoThumbLandView;->getLandLimitedValue(FFF)F

    move-result v1

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    .line 316
    invoke-virtual {v0, v4, v5, v1, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_8
    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    .line 321
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    div-int/lit8 v0, v0, 0x8

    .line 322
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    const/16 v2, 0x320

    const/16 v3, 0x3d4

    if-ne v0, v3, :cond_9

    move v0, v2

    :cond_9
    iget v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArrowSpace:I

    sub-int/2addr v0, v4

    iget-object v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sub-int/2addr v0, v4

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    add-int/2addr v0, v4

    int-to-float v0, v0

    iget-object v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 323
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    .line 322
    invoke-direct {p0, v0, v4, v1}, Lcom/android/camera/panorama/PanoThumbLandView;->getLandLimitedValue(FFF)F

    .line 324
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    iget v5, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mMiddleLine:I

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    div-int/lit8 v6, v6, 0x8

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0xa

    int-to-float v5, v5

    .line 325
    iget v6, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    if-ne v6, v3, :cond_a

    goto :goto_3

    :cond_a
    move v2, v6

    :goto_3
    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArrowSpace:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x28

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 326
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    .line 325
    invoke-direct {p0, v2, v3, v1}, Lcom/android/camera/panorama/PanoThumbLandView;->getLandLimitedValue(FFF)F

    move-result v1

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    .line 324
    invoke-virtual {v0, v4, v5, v1, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_b
    :goto_4
    return-void
.end method

.method private drawThumb()V
    .locals 5

    .line 140
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 144
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v2, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 146
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLeft:F

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3, v2, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    .line 148
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v2, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 151
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private fps()V
    .locals 4

    .line 76
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mFrameNum:I

    if-nez v0, :cond_0

    .line 77
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mStartTime:J

    .line 80
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mFrameNum:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mFrameNum:I

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mStartTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 82
    sget-object v0, Lcom/android/camera/panorama/PanoThumbLandView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FrameCount pano thumb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mFrameNum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mFrameNum:I

    :cond_1
    return-void
.end method

.method private getLandLimitedValue(FFF)F
    .locals 1

    .line 332
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    if-nez v0, :cond_1

    .line 333
    iget p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxHeight:I

    int-to-float v0, p0

    sub-float/2addr v0, p3

    sub-float/2addr v0, p2

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    int-to-float p0, p0

    sub-float/2addr p0, p3

    sub-float p1, p0, p2

    :cond_0
    return p1

    :cond_1
    const/4 p0, 0x1

    if-ne v0, p0, :cond_3

    cmpg-float p0, p1, p3

    if-gez p0, :cond_2

    move p1, p3

    :cond_2
    return p1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public clearScreen()V
    .locals 3

    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 134
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 135
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public init(Lcom/android/camera/panorama/PanoHolder;Landroid/os/Handler;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    .line 203
    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mUiHandler:Landroid/os/Handler;

    .line 204
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPaint:Landroid/graphics/Paint;

    .line 205
    invoke-virtual {p0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    const/4 p1, 0x0

    .line 206
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setOpaque(Z)V

    return-void
.end method

.method public initPanoPie(Landroid/graphics/Rect;)V
    .locals 1

    .line 232
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mAnchorRect:Landroid/graphics/Rect;

    .line 233
    iget v0, p1, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mRight:F

    .line 234
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLeft:F

    .line 235
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    return-void
.end method

.method public offsetH(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mOffsetH:I

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const/4 p1, 0x0

    .line 168
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->isDestroyed:Z

    .line 169
    iget-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {p1}, Lcom/android/camera/panorama/PanoHolder;->getDirection()I

    move-result p1

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    .line 170
    iget-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDrawPanoThumbThread:Ljava/lang/Thread;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_1

    .line 171
    :cond_0
    new-instance p1, Ljava/lang/Thread;

    iget-object p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDrawPanoThumbRunnable:Ljava/lang/Runnable;

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDrawPanoThumbThread:Ljava/lang/Thread;

    .line 172
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x0

    .line 178
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumbBuffer:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    const/4 p1, 0x1

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->isDestroyed:Z

    const/4 p1, 0x0

    .line 180
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLeft:F

    .line 181
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mRight:F

    const/4 p0, 0x0

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 0
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    return-void
.end method

.method public refreshArrowLandPosition()V
    .locals 5

    .line 261
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoHolder;->getShakeX()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeX:I

    .line 262
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoHolder;->getDirection()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    .line 263
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoHolder;->getShakeY()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeY:I

    .line 264
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumb:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    .line 266
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 268
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandThumbnail_Height:I

    if-ge v0, v1, :cond_0

    move v0, v1

    .line 272
    :cond_0
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxOffset:I

    add-int/2addr v1, v0

    iget v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxHeight:I

    const/4 v3, 0x1

    if-lt v1, v2, :cond_1

    .line 273
    sget-object v1, Lcom/android/camera/panorama/PanoThumbLandView;->TAG:Ljava/lang/String;

    const-string v2, "refreshArrowLandPosition stop"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mUiHandler:Landroid/os/Handler;

    invoke-static {v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;)Landroid/os/Message;

    move-result-object v1

    .line 275
    iput v3, v1, Landroid/os/Message;->what:I

    .line 276
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 278
    :cond_1
    sget-object v1, Lcom/android/camera/panorama/PanoThumbLandView;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "landview get real length : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/camera/panorama/PanoHolder;->isDirection(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 280
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    sub-int v2, v0, v1

    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    add-int/2addr v0, v1

    .line 281
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    goto :goto_0

    .line 282
    :cond_2
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {v1, v3}, Lcom/android/camera/panorama/PanoHolder;->isDirection(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 283
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxHeight:I

    sub-int v2, v1, v0

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    sub-int/2addr v1, v0

    add-int/2addr v1, v3

    .line 284
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    .line 286
    :cond_3
    :goto_0
    sget-object v0, Lcom/android/camera/panorama/PanoThumbLandView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "landview arraw mTop:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mTop:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mBottom:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mBottom:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method

.method public refreshPanoPie(Lcom/android/camera/panorama/PanoHolder;FF)V
    .locals 1

    .line 240
    invoke-virtual {p1}, Lcom/android/camera/panorama/PanoHolder;->getShakeX()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mShakeX:I

    .line 241
    invoke-virtual {p1}, Lcom/android/camera/panorama/PanoHolder;->getDirection()I

    move-result p1

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mDirection:I

    .line 243
    iput p2, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mRight:F

    .line 244
    iput p3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLeft:F

    return-void
.end method

.method public refreshThumb(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumbBuffer:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 212
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mThumbBuffer:Landroid/graphics/Bitmap;

    .line 213
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    :goto_0
    return-void
.end method

.method public restoreAccelIcon()V
    .locals 0

    .line 0
    return-void
.end method

.method public setAccelIcon()V
    .locals 0

    .line 0
    return-void
.end method

.method public setLandMaxWidth(I)V
    .locals 0

    .line 198
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandMaxHeight:I

    return-void
.end method

.method public setMiddleLine(I)V
    .locals 0

    .line 248
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mMiddleLine:I

    return-void
.end method

.method public setScreenSize(IIIIII)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mScreenWidthPano:I

    .line 65
    iput p3, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandPreviewHeight:I

    .line 66
    iput p4, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandPreviewWidth:I

    .line 67
    iput p5, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArchWithHalf:I

    .line 68
    iput p6, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mLandArrowSpace:I

    return-void
.end method

.method public whetherDraw(Z)V
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoThumbLandView;->mIfDraw:Z

    return-void
.end method
