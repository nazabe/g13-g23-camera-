.class public Lcom/android/camera/panorama/PanoThumbView;
.super Landroid/view/TextureView;
.source "PanoThumbView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static final STOP_CAPTURE:I = 0x1

.field private static TAG:Ljava/lang/String; = "PanoThumbView"


# instance fields
.field private final ERROR_LINE_LTR:I

.field private final ERROR_LINE_RTL:I

.field private final STARTING_LINE_LTR:I

.field private final STARTING_LINE_RTL:I

.field private isDestroyed:Z

.field private leftArrowBitmap:Landroid/graphics/Bitmap;

.field private mAnchorRect:Landroid/graphics/Rect;

.field private mBitmapPanoArrow:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private mDirection:I

.field private mDrawPanoThumbRunnable:Ljava/lang/Runnable;

.field private mDrawPanoThumbThread:Ljava/lang/Thread;

.field private mFrameNum:I

.field private mIfDraw:Z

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

.field private mSmallArchWithHalf:I

.field private mSmallArrowSpace:I

.field private mSmallPreviewHeight:I

.field private mSmallPreviewWidth:I

.field private mStartTime:J

.field private mThumb:Landroid/graphics/Bitmap;

.field private mThumbBuffer:Landroid/graphics/Bitmap;

.field private mUiHandler:Landroid/os/Handler;

.field private oldOrientation:I

.field private radius:I

.field private rightArrowBitmap:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 183
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 34
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumbBuffer:Landroid/graphics/Bitmap;

    .line 36
    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mLock:Ljava/lang/Object;

    const/4 p2, 0x0

    .line 37
    iput-boolean p2, p0, Lcom/android/camera/panorama/PanoThumbView;->isDestroyed:Z

    .line 39
    iput p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mFrameNum:I

    const-wide/16 v0, 0x0

    .line 40
    iput-wide v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mStartTime:J

    const/16 v0, 0x3e8

    .line 47
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPortMax_Width:I

    const/16 v0, 0xa0

    .line 48
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallPreviewHeight:I

    const/16 v0, 0x78

    .line 49
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallPreviewWidth:I

    const/16 v0, 0x3c

    .line 50
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    const/16 v0, 0x14

    .line 51
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArrowSpace:I

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mIfDraw:Z

    .line 88
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mDrawPanoThumbThread:Ljava/lang/Thread;

    .line 89
    new-instance v0, Lcom/android/camera/panorama/PanoThumbView$1;

    invoke-direct {v0, p0}, Lcom/android/camera/panorama/PanoThumbView$1;-><init>(Lcom/android/camera/panorama/PanoThumbView;)V

    iput-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDrawPanoThumbRunnable:Ljava/lang/Runnable;

    const/16 v0, 0x118

    .line 234
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->STARTING_LINE_LTR:I

    const/16 v0, 0x64

    .line 235
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->ERROR_LINE_LTR:I

    const/16 v0, 0x320

    .line 236
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->STARTING_LINE_RTL:I

    const/16 v0, 0x3d4

    .line 237
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->ERROR_LINE_RTL:I

    .line 238
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 240
    iput p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    const/4 v0, -0x1

    .line 241
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    .line 242
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->oldOrientation:I

    .line 243
    iput p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mMiddleLine:I

    .line 244
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mAnchorRect:Landroid/graphics/Rect;

    .line 247
    iget p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->radius:I

    .line 185
    invoke-virtual {p0}, Landroid/view/TextureView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08018c

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->rightArrowBitmap:Landroid/graphics/Bitmap;

    .line 187
    invoke-virtual {p0}, Landroid/view/TextureView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08018a

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->leftArrowBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/panorama/PanoThumbView;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/android/camera/panorama/PanoThumbView;->isDestroyed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumbBuffer:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/panorama/PanoThumbView;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoThumbView;->drawArrow()V

    return-void
.end method

.method static synthetic access$102(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumbBuffer:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/panorama/PanoThumbView;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mIfDraw:Z

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/panorama/PanoThumbView;)Ljava/lang/Object;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/PanoThumbView;->checkBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/camera/panorama/PanoThumbView;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/panorama/PanoThumbView;)Landroid/graphics/Canvas;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mCanvas:Landroid/graphics/Canvas;

    return-object p0
.end method

.method static synthetic access$702(Lcom/android/camera/panorama/PanoThumbView;Landroid/graphics/Canvas;)Landroid/graphics/Canvas;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mCanvas:Landroid/graphics/Canvas;

    return-object p1
.end method

.method static synthetic access$800(Lcom/android/camera/panorama/PanoThumbView;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoThumbView;->fps()V

    return-void
.end method

.method static synthetic access$900(Lcom/android/camera/panorama/PanoThumbView;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoThumbView;->drawThumb()V

    return-void
.end method

.method private checkBitmap(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 148
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 149
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 150
    iget v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mOffsetH:I

    mul-int/lit8 v3, v2, 0x2

    sub-int/2addr v1, v3

    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    return-void
.end method

.method private drawArrow()V
    .locals 6

    .line 271
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->oldOrientation:I

    iget v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    if-eq v0, v2, :cond_2

    .line 272
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    if-ne v0, v1, :cond_1

    .line 273
    iget-object v2, p0, Lcom/android/camera/panorama/PanoThumbView;->rightArrowBitmap:Landroid/graphics/Bitmap;

    iput-object v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 275
    :cond_1
    iget-object v2, p0, Lcom/android/camera/panorama/PanoThumbView;->leftArrowBitmap:Landroid/graphics/Bitmap;

    iput-object v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 278
    :goto_0
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->oldOrientation:I

    .line 280
    :cond_2
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 283
    :cond_3
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v1, :cond_7

    .line 285
    sget-object v0, Lcom/android/camera/panorama/PanoThumbView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "drawArrow mShakeX :"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    sget-object v0, Lcom/android/camera/panorama/PanoThumbView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "drawArrow mRight :"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    sget-object v0, Lcom/android/camera/panorama/PanoThumbView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "drawArrow mMiddleLine :"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mMiddleLine:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    sget-object v0, Lcom/android/camera/panorama/PanoThumbView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "drawArrow Arrow.getHeight :"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    const/16 v1, -0x2f0

    if-ge v0, v1, :cond_4

    .line 290
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    goto :goto_1

    :cond_4
    const/16 v1, 0x2f0

    if-le v0, v1, :cond_5

    .line 292
    iput v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    .line 294
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 295
    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

    const/high16 v5, 0x42c80000    # 100.0f

    cmpl-float v5, v4, v5

    if-nez v5, :cond_6

    const/high16 v4, 0x438c0000    # 280.0f

    :cond_6
    iget v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArrowSpace:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    .line 296
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    .line 295
    invoke-direct {p0, v4, v5, v2}, Lcom/android/camera/panorama/PanoThumbView;->getLimitedValue(FFF)F

    move-result v2

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mMiddleLine:I

    iget-object v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 296
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/2addr v5, v3

    sub-int/2addr v4, v5

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    div-int/lit8 v3, v3, 0x8

    add-int/2addr v4, v3

    add-int/lit8 v4, v4, -0xa

    int-to-float v3, v4

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPaint:Landroid/graphics/Paint;

    .line 294
    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_7
    if-ne v0, v3, :cond_9

    .line 298
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 299
    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    const/high16 v5, 0x44750000    # 980.0f

    cmpl-float v5, v4, v5

    if-nez v5, :cond_8

    const/high16 v4, 0x44480000    # 800.0f

    :cond_8
    iget v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArrowSpace:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 300
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    .line 299
    invoke-direct {p0, v4, v5, v2}, Lcom/android/camera/panorama/PanoThumbView;->getLimitedValue(FFF)F

    move-result v2

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mMiddleLine:I

    iget-object v5, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    .line 300
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/2addr v5, v3

    sub-int/2addr v4, v5

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    div-int/lit8 v3, v3, 0x8

    add-int/2addr v4, v3

    add-int/lit8 v4, v4, -0xa

    int-to-float v3, v4

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPaint:Landroid/graphics/Paint;

    .line 298
    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_9
    :goto_2
    return-void
.end method

.method private drawThumb()V
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 141
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v2, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 143
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    iget v4, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3, v2, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private fps()V
    .locals 4

    .line 73
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mFrameNum:I

    if-nez v0, :cond_0

    .line 74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mStartTime:J

    .line 77
    :cond_0
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mFrameNum:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mFrameNum:I

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mStartTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 79
    sget-object v0, Lcom/android/camera/panorama/PanoThumbView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FrameCount pano thumb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mFrameNum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mFrameNum:I

    :cond_1
    return-void
.end method

.method private getLimitedValue(FFF)F
    .locals 2

    .line 329
    iget v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 330
    iget p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPortMax_Width:I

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
    const/4 p0, 0x2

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

    .line 129
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 131
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 132
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public init(Lcom/android/camera/panorama/PanoHolder;Landroid/os/Handler;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    .line 193
    iput-object p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mUiHandler:Landroid/os/Handler;

    .line 194
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPaint:Landroid/graphics/Paint;

    .line 195
    invoke-virtual {p0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    const/4 p1, 0x0

    .line 196
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setOpaque(Z)V

    return-void
.end method

.method public initPanoPie(Landroid/graphics/Rect;)V
    .locals 1

    .line 250
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mAnchorRect:Landroid/graphics/Rect;

    .line 251
    iget v0, p1, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

    .line 252
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    .line 253
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iput p1, p0, Landroid/view/TextureView;->mBottom:I

    return-void
.end method

.method public offsetH(I)V
    .locals 0

    .line 85
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mOffsetH:I

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const/4 p1, 0x0

    .line 160
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoThumbView;->isDestroyed:Z

    .line 161
    iget-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {p1}, Lcom/android/camera/panorama/PanoHolder;->getDirection()I

    move-result p1

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    .line 162
    iget-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mDrawPanoThumbThread:Ljava/lang/Thread;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_1

    .line 163
    :cond_0
    new-instance p1, Ljava/lang/Thread;

    iget-object p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mDrawPanoThumbRunnable:Ljava/lang/Runnable;

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mDrawPanoThumbThread:Ljava/lang/Thread;

    .line 164
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x1

    .line 170
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoThumbView;->isDestroyed:Z

    const/4 p1, 0x0

    .line 171
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumbBuffer:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    .line 172
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mBitmapPanoArrow:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 173
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    .line 174
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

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

.method public refreshArrowPosition()V
    .locals 4

    .line 200
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoHolder;->getShakeX()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    .line 201
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    invoke-virtual {v0}, Lcom/android/camera/panorama/PanoHolder;->getDirection()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    .line 204
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumb:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 205
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 206
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallPreviewWidth:I

    if-ge v0, v1, :cond_0

    move v0, v1

    .line 210
    :cond_0
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPortMax_Width:I

    if-lt v0, v1, :cond_1

    .line 211
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mUiHandler:Landroid/os/Handler;

    invoke-static {v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;)Landroid/os/Message;

    move-result-object v1

    const/4 v2, 0x1

    .line 212
    iput v2, v1, Landroid/os/Message;->what:I

    .line 213
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 216
    :cond_1
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/android/camera/panorama/PanoHolder;->isDirection(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 217
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    sub-int v2, v0, v1

    int-to-float v2, v2

    iput v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 218
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

    goto :goto_0

    .line 219
    :cond_2
    iget-object v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPanoHolder:Lcom/android/camera/panorama/PanoHolder;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/android/camera/panorama/PanoHolder;->isDirection(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 220
    iget v1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPortMax_Width:I

    sub-int v2, v1, v0

    iget v3, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iput v2, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    sub-int/2addr v1, v0

    add-int/2addr v1, v3

    int-to-float v0, v1

    .line 221
    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

    :cond_3
    :goto_0
    return-void
.end method

.method public refreshPanoPie(Lcom/android/camera/panorama/PanoHolder;FF)V
    .locals 1

    .line 258
    invoke-virtual {p1}, Lcom/android/camera/panorama/PanoHolder;->getShakeX()I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mShakeX:I

    .line 259
    invoke-virtual {p1}, Lcom/android/camera/panorama/PanoHolder;->getDirection()I

    move-result p1

    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mDirection:I

    .line 261
    iput p2, p0, Lcom/android/camera/panorama/PanoThumbView;->mRight:F

    .line 262
    iput p3, p0, Lcom/android/camera/panorama/PanoThumbView;->mLeft:F

    return-void
.end method

.method public refreshThumb(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumbBuffer:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/panorama/PanoThumbView;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 228
    iget-object v0, p0, Lcom/android/camera/panorama/PanoThumbView;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 229
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mThumbBuffer:Landroid/graphics/Bitmap;

    .line 230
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

.method public setMiddleLine(I)V
    .locals 0

    .line 266
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mMiddleLine:I

    return-void
.end method

.method public setScreenWidth(IIIIII)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mScreenWidthPano:I

    .line 59
    iput p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mPortMax_Width:I

    .line 61
    iput p3, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallPreviewHeight:I

    .line 62
    iput p4, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallPreviewWidth:I

    .line 63
    iput p5, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArchWithHalf:I

    .line 64
    iput p6, p0, Lcom/android/camera/panorama/PanoThumbView;->mSmallArrowSpace:I

    return-void
.end method

.method public whetherDraw(Z)V
    .locals 2

    .line 68
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoThumbView;->mIfDraw:Z

    .line 69
    sget-object p1, Lcom/android/camera/panorama/PanoThumbView;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hsh 111 mIfDraw = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/camera/panorama/PanoThumbView;->mIfDraw:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
