.class public Lcom/android/camera/ui/TimeLapsButtonView;
.super Landroid/view/View;
.source "TimeLapsButtonView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TAG_TimeLapsButtonView"


# instance fields
.field private final ANGLE_BETWEEN_SHORT_LINE:F

.field private final LONG_LINE_LENGTH:F

.field private final SHORT_LINE_LENGTH:F

.field private final SHORT_LINE_START:F

.field dm:Landroid/util/DisplayMetrics;

.field private isVideoMode:Z

.field private mAnim1Start:Z

.field private mAnim2Start:Z

.field private mCurrentSwepAngle:I

.field private mHeight:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPaint2:Landroid/graphics/Paint;

.field private mRotateAngle:I

.field private mValueAnimator:Landroid/animation/ValueAnimator;

.field private mValueAnimator2:Landroid/animation/ValueAnimator;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->dm:Landroid/util/DisplayMetrics;

    .line 20
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->LONG_LINE_LENGTH:F

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p2, p1

    .line 21
    iput p2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_LENGTH:F

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p2, p1

    .line 22
    iput p2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_START:F

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p1, p2

    .line 23
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->ANGLE_BETWEEN_SHORT_LINE:F

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    .line 27
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    .line 30
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    .line 31
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mCurrentSwepAngle:I

    .line 32
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim1Start:Z

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim2Start:Z

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->isVideoMode:Z

    .line 38
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->initPaint1()V

    .line 39
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->initPaint2()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 43
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 19
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->dm:Landroid/util/DisplayMetrics;

    .line 20
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->LONG_LINE_LENGTH:F

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p2, p1

    .line 21
    iput p2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_LENGTH:F

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p2, p1

    .line 22
    iput p2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_START:F

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p1, p2

    .line 23
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->ANGLE_BETWEEN_SHORT_LINE:F

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    .line 27
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    .line 30
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    .line 31
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mCurrentSwepAngle:I

    .line 32
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim1Start:Z

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim2Start:Z

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->isVideoMode:Z

    .line 44
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->initPaint1()V

    .line 45
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->initPaint2()V

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/ui/TimeLapsButtonView;I)I
    .locals 0

    .line 17
    iput p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mCurrentSwepAngle:I

    return p1
.end method

.method static synthetic access$100(Lcom/android/camera/ui/TimeLapsButtonView;)Z
    .locals 0

    .line 17
    iget-boolean p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim1Start:Z

    return p0
.end method

.method static synthetic access$102(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z
    .locals 0

    .line 17
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim1Start:Z

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/TimeLapsButtonView;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->startAnim2()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/camera/ui/TimeLapsButtonView;)Z
    .locals 0

    .line 17
    iget-boolean p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim2Start:Z

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/TimeLapsButtonView;Z)Z
    .locals 0

    .line 17
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim2Start:Z

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/TimeLapsButtonView;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->startAnim1()V

    return-void
.end method

.method private initPaint1()V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 51
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 52
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private initPaint2()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 58
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 59
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private startAnim1()V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x168

    .line 112
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 113
    iget-boolean v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->isVideoMode:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x1770

    .line 114
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1f4

    .line 116
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 118
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 119
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/TimeLapsButtonView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/TimeLapsButtonView$1;-><init>(Lcom/android/camera/ui/TimeLapsButtonView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 127
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/TimeLapsButtonView$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/TimeLapsButtonView$2;-><init>(Lcom/android/camera/ui/TimeLapsButtonView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 152
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private startAnim2()V
    .locals 3

    const/16 v0, -0x168

    const/4 v1, 0x0

    .line 156
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    .line 157
    iget-boolean v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->isVideoMode:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x3e8

    .line 158
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1f4

    .line 160
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 162
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 163
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/TimeLapsButtonView$3;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/TimeLapsButtonView$3;-><init>(Lcom/android/camera/ui/TimeLapsButtonView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 171
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/TimeLapsButtonView$4;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/TimeLapsButtonView$4;-><init>(Lcom/android/camera/ui/TimeLapsButtonView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 194
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public initPaintFront(Z)V
    .locals 4

    .line 63
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "#333333"

    const/4 v2, -0x1

    if-eqz p1, :cond_1

    .line 64
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    if-nez v0, :cond_2

    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 66
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    :cond_3
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 72
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 73
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    .line 74
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    .line 75
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->dm:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 76
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v2, 0x0

    .line 77
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v3, v1

    iget v4, p0, Lcom/android/camera/ui/TimeLapsButtonView;->LONG_LINE_LENGTH:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v5, v0

    iget-object v6, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 78
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    const/4 v4, 0x0

    .line 79
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v5, v1

    iget v6, p0, Lcom/android/camera/ui/TimeLapsButtonView;->LONG_LINE_LENGTH:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v7, v0

    iget-object v8, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 80
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 81
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v5, v1

    iget v6, p0, Lcom/android/camera/ui/TimeLapsButtonView;->LONG_LINE_LENGTH:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v7, v0

    iget-object v8, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 82
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 83
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v5, v1

    iget v6, p0, Lcom/android/camera/ui/TimeLapsButtonView;->LONG_LINE_LENGTH:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v7, v0

    iget-object v8, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 84
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    .line 86
    iget-boolean v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim1Start:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim2Start:Z

    if-nez v0, :cond_0

    .line 87
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    const/16 v1, 0x168

    if-gt v0, v1, :cond_0

    .line 88
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 89
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 90
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v3, v1

    iget v4, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_START:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v5, v0

    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_LENGTH:F

    add-float v6, v4, v0

    iget-object v7, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 91
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->ANGLE_BETWEEN_SHORT_LINE:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    .line 92
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_0

    .line 95
    :cond_0
    :goto_1
    iget-boolean v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim1Start:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mCurrentSwepAngle:I

    if-gt v0, v1, :cond_1

    .line 96
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 97
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 98
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v3, v1

    iget v4, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_START:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v5, v0

    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_LENGTH:F

    add-float v6, v4, v0

    iget-object v7, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 99
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->ANGLE_BETWEEN_SHORT_LINE:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    .line 100
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_1

    .line 102
    :cond_1
    :goto_2
    iget-boolean v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mAnim2Start:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mCurrentSwepAngle:I

    if-lt v0, v1, :cond_2

    .line 103
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 104
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 105
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mWidth:I

    div-int/lit8 v1, v0, 0x2

    int-to-float v3, v1

    iget v4, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_START:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v5, v0

    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->SHORT_LINE_LENGTH:F

    add-float v6, v4, v0

    iget-object v7, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mPaint2:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 106
    iget v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->ANGLE_BETWEEN_SHORT_LINE:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mRotateAngle:I

    .line 107
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_2

    :cond_2
    return-void
.end method

.method public startAnim(Z)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 202
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/ui/TimeLapsButtonView;->startAnim2()V

    .line 203
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeLapsButtonView;->isVideoMode:Z

    return-void
.end method

.method public stopAnim()V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    iget-object p0, p0, Lcom/android/camera/ui/TimeLapsButtonView;->mValueAnimator2:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    return-void
.end method
