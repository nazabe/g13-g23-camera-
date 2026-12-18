.class public Lcom/android/camera/ui/BalloonSeekBar;
.super Landroid/view/View;
.source "BalloonSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;
    }
.end annotation


# instance fields
.field private mAnimatRunning:Z

.field private mAnimatScale:F

.field private mBackgroundPaint:Landroid/graphics/Paint;

.field private mBalloonBitmap:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mBalloonHeight:F

.field private mBalloonWidth:F

.field private mCircleBitmap:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mCircleRadius:F

.field private mColor:I

.field private mContext:Landroid/content/Context;

.field private mData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mHeightCenter:F

.field private mLineLength:F

.field private mLineMargin:F

.field private mLineSegmentLength:F

.field private mMarkPaint:Landroid/graphics/Paint;

.field private mMarkRadius:F

.field private mMarkSize:I

.field private mMaxTextOffset:F

.field private mOnSelectListener:Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mPressed:Z

.field private mScaledBitmap:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectedPoint:I

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextSize:I

.field private mValueAnimator:Landroid/animation/ValueAnimator;

.field private mViewHeight:F

.field private mViewWidth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 63
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    const/4 p2, 0x0

    .line 37
    iput-boolean p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPressed:Z

    .line 38
    iput-boolean p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    const p2, 0x3dcccccd    # 0.1f

    .line 56
    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    .line 64
    iput-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mContext:Landroid/content/Context;

    .line 66
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0602b7

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mColor:I

    const/16 p2, 0xa

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BalloonSeekBar;->dp2px(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextSize:I

    const/16 p2, 0x23

    .line 68
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BalloonSeekBar;->dp2px(Landroid/content/Context;I)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMaxTextOffset:F

    .line 70
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40a00000    # 5.0f

    .line 71
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 72
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mColor:I

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 74
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBackgroundPaint:Landroid/graphics/Paint;

    .line 75
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 76
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBackgroundPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mColor:I

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 77
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBackgroundPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 78
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBackgroundPaint:Landroid/graphics/Paint;

    const/16 v2, 0x50

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 80
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkPaint:Landroid/graphics/Paint;

    .line 81
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 82
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mColor:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 84
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkPaint:Landroid/graphics/Paint;

    const/16 v0, 0x5a

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 86
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextPaint:Landroid/graphics/Paint;

    const/high16 v0, -0x1000000

    .line 87
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 88
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 89
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 91
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    const-string v0, "4x"

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    const-string v0, "8x"

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    const-string v0, "16x"

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    const-string v0, "32x"

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    iget-object p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkSize:I

    .line 98
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getBalloonBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonWidth:F

    .line 99
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getBalloonBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonHeight:F

    .line 100
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getCircleBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleRadius:F

    .line 101
    iget p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonWidth:F

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    iput p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    .line 102
    invoke-direct {p0, p1, v1}, Lcom/android/camera/ui/BalloonSeekBar;->dp2px(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkRadius:F

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/BalloonSeekBar;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    return p0
.end method

.method static synthetic access$002(Lcom/android/camera/ui/BalloonSeekBar;F)F
    .locals 0

    .line 25
    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    return p1
.end method

.method static synthetic access$100(Lcom/android/camera/ui/BalloonSeekBar;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/ui/BalloonSeekBar;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$202(Lcom/android/camera/ui/BalloonSeekBar;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    return p1
.end method

.method private dp2px(Landroid/content/Context;I)I
    .locals 2

    .line 278
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p2

    mul-float/2addr p0, p1

    float-to-double p0, p0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, v0

    double-to-int p0, p0

    return p0
.end method

.method private drawBackground(Landroid/graphics/Canvas;)V
    .locals 6

    .line 138
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineLength:F

    add-float v3, v1, v0

    iget-object v5, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBackgroundPaint:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawBalloon(Landroid/graphics/Canvas;)V
    .locals 11

    .line 154
    iget-boolean v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPressed:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    if-eqz v0, :cond_4

    .line 155
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    if-nez v2, :cond_1

    .line 156
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getBalloonBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    int-to-float v2, v2

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    .line 157
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getBalloonBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    .line 158
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getBalloonBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleRadius:F

    add-float/2addr v2, v4

    iget-object v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPaint:Landroid/graphics/Paint;

    .line 156
    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    const v2, 0x3dcccccd    # 0.1f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_3

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 160
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 161
    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonWidth:F

    div-float/2addr v1, v3

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonHeight:F

    div-float/2addr v2, v3

    invoke-virtual {v9, v0, v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 162
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mScaledBitmap:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    .line 163
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 165
    :cond_2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getBalloonBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonWidth:F

    float-to-int v7, v1

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonHeight:F

    float-to-int v8, v1

    const/4 v10, 0x1

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mScaledBitmap:Ljava/lang/ref/WeakReference;

    .line 167
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    int-to-float v2, v2

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mScaledBitmap:Ljava/lang/ref/WeakReference;

    .line 168
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    iget-object v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mScaledBitmap:Ljava/lang/ref/WeakReference;

    .line 169
    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleRadius:F

    add-float/2addr v2, v4

    iget-object v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPaint:Landroid/graphics/Paint;

    .line 167
    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 172
    :cond_3
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    float-to-double v1, v0

    const-wide v4, 0x3fd999999999999aL    # 0.4

    cmpl-double v1, v1, v4

    if-lez v1, :cond_4

    .line 173
    iget-object v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextSize:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 174
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 175
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    int-to-float v2, v2

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    iget v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMaxTextOffset:F

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 180
    :cond_4
    invoke-direct {p0}, Lcom/android/camera/ui/BalloonSeekBar;->getCircleBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    int-to-float v2, v2

    iget v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleRadius:F

    sub-float/2addr v1, v2

    iget v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    sub-float/2addr v3, v2

    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawMark(Landroid/graphics/Canvas;)V
    .locals 12

    const/4 v0, 0x0

    .line 142
    :goto_0
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkSize:I

    if-ge v0, v1, :cond_0

    .line 143
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    int-to-float v2, v0

    iget v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    mul-float v4, v2, v3

    add-float/2addr v4, v1

    iget v5, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkRadius:F

    sub-float v7, v4, v5

    iget v10, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    add-float v9, v1, v5

    iget-object v11, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkPaint:Landroid/graphics/Paint;

    move-object v6, p1

    move v8, v10

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private drawProgress(Landroid/graphics/Canvas;)V
    .locals 6

    .line 149
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineMargin:F

    iget v4, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    int-to-float v0, v0

    iget v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    mul-float/2addr v0, v2

    add-float v3, v1, v0

    iget-object v5, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private getBalloonBitmap()Landroid/graphics/Bitmap;
    .locals 3

    .line 296
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonBitmap:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 297
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mContext:Landroid/content/Context;

    const v2, 0x7f08057f

    invoke-static {v1, v2}, Lcom/android/camera/ui/BalloonSeekBar;->getBitmapFromVectorDrawable(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonBitmap:Ljava/lang/ref/WeakReference;

    .line 299
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonBitmap:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static getBitmapFromVectorDrawable(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 4

    .line 282
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 286
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    .line 287
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 286
    invoke-static {p1, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 288
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 289
    invoke-virtual {v0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 290
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object p1
.end method

.method private getCircleBitmap()Landroid/graphics/Bitmap;
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleBitmap:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 304
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mContext:Landroid/content/Context;

    const v2, 0x7f0803e2

    invoke-static {v1, v2}, Lcom/android/camera/ui/BalloonSeekBar;->getBitmapFromVectorDrawable(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleBitmap:Ljava/lang/ref/WeakReference;

    .line 306
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mCircleBitmap:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0
.end method


# virtual methods
.method public hideBalloon()V
    .locals 4

    .line 244
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    if-eqz v0, :cond_1

    .line 245
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 246
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    const/4 v0, 0x0

    .line 247
    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 248
    iput-boolean v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    .line 251
    :cond_1
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0xc8

    .line 252
    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 253
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v2, 0x2

    new-array v2, v2, [F

    iget v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    aput v3, v2, v1

    const v1, 0x3dcccccd    # 0.1f

    const/4 v3, 0x1

    aput v1, v2, v3

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 254
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/BalloonSeekBar$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/BalloonSeekBar$2;-><init>(Lcom/android/camera/ui/BalloonSeekBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 270
    iput-boolean v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    .line 271
    iget v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2

    .line 272
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x320

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 274
    :cond_2
    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 123
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    .line 125
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    .line 126
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkSize:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    .line 128
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BalloonSeekBar;->drawBackground(Landroid/graphics/Canvas;)V

    .line 130
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BalloonSeekBar;->drawMark(Landroid/graphics/Canvas;)V

    .line 132
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BalloonSeekBar;->drawProgress(Landroid/graphics/Canvas;)V

    .line 134
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BalloonSeekBar;->drawBalloon(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 107
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 108
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 109
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mViewWidth:F

    .line 110
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mViewHeight:F

    const/high16 p2, 0x42200000    # 40.0f

    sub-float/2addr p1, p2

    .line 112
    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mHeightCenter:F

    .line 113
    iget p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mViewWidth:F

    iget p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonWidth:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineLength:F

    .line 114
    iget p2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkSize:I

    add-int/lit8 p2, p2, -0x1

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineSegmentLength:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 186
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 187
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mBalloonWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkSize:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mLineLength:F

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 188
    iget v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    if-eq v1, v0, :cond_0

    .line 189
    iput v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    .line 190
    iget-object v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mOnSelectListener:Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;

    if-eqz v1, :cond_0

    .line 191
    invoke-interface {v1, v0}, Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;->onSelect(I)V

    .line 195
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_3

    if-eq p1, v2, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 203
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 198
    iput-boolean p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPressed:Z

    .line 199
    invoke-virtual {p0}, Lcom/android/camera/ui/BalloonSeekBar;->hideBalloon()V

    .line 200
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 206
    :cond_3
    iput-boolean v2, p0, Lcom/android/camera/ui/BalloonSeekBar;->mPressed:Z

    .line 207
    invoke-virtual {p0}, Lcom/android/camera/ui/BalloonSeekBar;->showBalloon()V

    .line 208
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return v2
.end method

.method public setData(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 311
    iput-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mData:Ljava/util/ArrayList;

    .line 312
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mMarkSize:I

    :cond_0
    return-void
.end method

.method public setOnSelectListener(Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mOnSelectListener:Lcom/android/camera/ui/BalloonSeekBar$OnSelectListener;

    return-void
.end method

.method public setProgress(I)V
    .locals 0

    .line 118
    iput p1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mSelectedPoint:I

    return-void
.end method

.method public showBalloon()V
    .locals 4

    .line 217
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    if-eqz v0, :cond_1

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 219
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 220
    iput-boolean v1, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatRunning:Z

    const/4 v0, 0x0

    .line 221
    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 224
    :cond_1
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x12c

    .line 225
    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 226
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v2, 0x2

    new-array v2, v2, [F

    iget v3, p0, Lcom/android/camera/ui/BalloonSeekBar;->mAnimatScale:F

    aput v3, v2, v1

    const/4 v1, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v2, v1

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 227
    iget-object v0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/BalloonSeekBar$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/BalloonSeekBar$1;-><init>(Lcom/android/camera/ui/BalloonSeekBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 240
    iget-object p0, p0, Lcom/android/camera/ui/BalloonSeekBar;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
