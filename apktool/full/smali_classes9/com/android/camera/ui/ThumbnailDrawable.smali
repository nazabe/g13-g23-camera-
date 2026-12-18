.class Lcom/android/camera/ui/ThumbnailDrawable;
.super Landroid/graphics/drawable/BitmapDrawable;
.source "ThumbnailDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Animatable;


# instance fields
.field private final ALPHA_DURATION:I

.field private final SCALE_DURATION:I

.field private TAG:Ljava/lang/String;

.field private mAlpha:I

.field private mAlphaRatio:F

.field private mAlphaValueAnimator:Landroid/animation/ValueAnimator;

.field private mBeginAlpha:I

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mBitmapHeight:I

.field private mBitmapWidth:I

.field private mHeight:F

.field private mPaint:Landroid/graphics/Paint;

.field private mScaleAnimIsCanceled:Z

.field private mScaleAnimIsStarted:Z

.field private mScaleRatio:F

.field private mScaleValueAnimator:Landroid/animation/ValueAnimator;

.field private mWidth:F


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const-string p1, "CAM_ThumbnailDrawable"

    .line 21
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->TAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 29
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleAnimIsStarted:Z

    .line 30
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleAnimIsCanceled:Z

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleRatio:F

    .line 32
    iput v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlphaRatio:F

    .line 33
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlpha:I

    const/16 p1, 0x46

    .line 34
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBeginAlpha:I

    const/16 p1, 0x28

    .line 36
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->SCALE_DURATION:I

    .line 37
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->ALPHA_DURATION:I

    .line 40
    iput-object p2, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/ThumbnailDrawable;)F
    .locals 0

    .line 20
    iget p0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleRatio:F

    return p0
.end method

.method static synthetic access$002(Lcom/android/camera/ui/ThumbnailDrawable;F)F
    .locals 0

    .line 20
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleRatio:F

    return p1
.end method

.method static synthetic access$102(Lcom/android/camera/ui/ThumbnailDrawable;F)F
    .locals 0

    .line 20
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mWidth:F

    return p1
.end method

.method static synthetic access$202(Lcom/android/camera/ui/ThumbnailDrawable;F)F
    .locals 0

    .line 20
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mHeight:F

    return p1
.end method

.method static synthetic access$302(Lcom/android/camera/ui/ThumbnailDrawable;I)I
    .locals 0

    .line 20
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlpha:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/ThumbnailDrawable;)I
    .locals 0

    .line 20
    iget p0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBeginAlpha:I

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/ui/ThumbnailDrawable;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleAnimIsStarted:Z

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/ui/ThumbnailDrawable;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlphaValueAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$602(Lcom/android/camera/ui/ThumbnailDrawable;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlphaValueAnimator:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$700(Lcom/android/camera/ui/ThumbnailDrawable;)F
    .locals 0

    .line 20
    iget p0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlphaRatio:F

    return p0
.end method

.method static synthetic access$702(Lcom/android/camera/ui/ThumbnailDrawable;F)F
    .locals 0

    .line 20
    iput p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlphaRatio:F

    return p1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 3
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 120
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 121
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mPaint:Landroid/graphics/Paint;

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 123
    iget v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBitmapWidth:I

    div-int/lit8 v0, v0, 0x2

    .line 124
    iget v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBitmapHeight:I

    div-int/lit8 v0, v0, 0x2

    .line 125
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 126
    iget v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleRatio:F

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v0, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 127
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 128
    iget-object v0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 130
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 131
    iget p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleRatio:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_2

    iget p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mAlphaRatio:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 132
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleAnimIsStarted:Z

    :cond_2
    return-void
.end method

.method public getIsAnim()Z
    .locals 0

    .line 152
    iget-boolean p0, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleAnimIsStarted:Z

    return p0
.end method

.method public getOpacity()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isRunning()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 3

    .line 45
    invoke-super {p0, p1}, Landroid/graphics/drawable/BitmapDrawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 46
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 47
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    .line 48
    iget-object v1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 49
    iget-object v1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 51
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    .line 52
    new-instance v2, Lcom/android/camera/ui/ThumbnailDrawable$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/camera/ui/ThumbnailDrawable$1;-><init>(Lcom/android/camera/ui/ThumbnailDrawable;II)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 63
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x28

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 64
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 65
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    const/4 p1, 0x1

    .line 66
    iput-boolean p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleAnimIsStarted:Z

    .line 67
    iget-object p1, p0, Lcom/android/camera/ui/ThumbnailDrawable;->mScaleValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/camera/ui/ThumbnailDrawable$2;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ThumbnailDrawable$2;-><init>(Lcom/android/camera/ui/ThumbnailDrawable;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x42c80000    # 100.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 0

    .line 0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0
    .param p1    # Landroid/graphics/ColorFilter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method public start()V
    .locals 0

    .line 0
    return-void
.end method

.method public stop()V
    .locals 0

    .line 0
    return-void
.end method
