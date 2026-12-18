.class public Lcom/android/camera/ui/PointToLineRotate;
.super Landroid/view/View;
.source "PointToLineRotate.java"


# static fields
.field private static final ONE_ROUND_RUNNING_TIME:I = 0x2bc


# instance fields
.field private addAngle:F

.field private angle:F

.field private bgPaint:Landroid/graphics/Paint;

.field private circleR:F

.field private endValue:Landroid/animation/ValueAnimator;

.field private mContext:Landroid/content/Context;

.field private mIsLoading:Z

.field private mRadius:I

.field private mUserSetStop:Z

.field private paint:Landroid/graphics/Paint;

.field private pi:F

.field private startAngle:F

.field private startValue:Landroid/animation/ValueAnimator;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p1, 0x40490fdb    # (float)Math.PI

    .line 21
    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->pi:F

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->startAngle:F

    .line 23
    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->angle:F

    .line 24
    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->addAngle:F

    const/4 p1, 0x0

    .line 25
    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->mRadius:I

    const/4 p1, 0x5

    .line 28
    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->width:I

    const/4 p1, 0x1

    .line 29
    iput-boolean p1, p0, Lcom/android/camera/ui/PointToLineRotate;->mIsLoading:Z

    .line 34
    iput-boolean p1, p0, Lcom/android/camera/ui/PointToLineRotate;->mUserSetStop:Z

    .line 38
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->paint:Landroid/graphics/Paint;

    .line 39
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->paint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/android/camera/ui/PointToLineRotate;->width:I

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 41
    iget-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 42
    iget-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->paint:Landroid/graphics/Paint;

    const-string v0, "#ffffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->bgPaint:Landroid/graphics/Paint;

    const v0, 0x696969

    .line 45
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    iget-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->bgPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    iget-object p2, p0, Lcom/android/camera/ui/PointToLineRotate;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 48
    iget-object p1, p0, Lcom/android/camera/ui/PointToLineRotate;->bgPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/android/camera/ui/PointToLineRotate;->width:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 49
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070067

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/PointToLineRotate;->mRadius:I

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/PointToLineRotate;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/android/camera/ui/PointToLineRotate;->loading()V

    return-void
.end method

.method private loading()V
    .locals 3

    .line 102
    iget-boolean v0, p0, Lcom/android/camera/ui/PointToLineRotate;->mIsLoading:Z

    if-nez v0, :cond_0

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 106
    fill-array-data v0, :array_0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/PointToLineRotate;->makeValueAnimator([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    goto :goto_0

    .line 108
    :cond_1
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 110
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->endValue:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_2

    const/4 v0, 0x6

    new-array v0, v0, [F

    .line 111
    fill-array-data v0, :array_1

    invoke-direct {p0, v0}, Lcom/android/camera/ui/PointToLineRotate;->makeEndValueAnimator([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->endValue:Landroid/animation/ValueAnimator;

    goto :goto_1

    .line 113
    :cond_2
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 115
    :goto_1
    new-instance v0, Lcom/android/camera/ui/PointToLineRotate$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/PointToLineRotate$1;-><init>(Lcom/android/camera/ui/PointToLineRotate;)V

    iget-object v1, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    .line 121
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v1

    .line 115
    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data

    :array_1
    .array-data 4
        0x41f00000    # 30.0f
        0x42700000    # 60.0f
        0x42f00000    # 120.0f
        0x42b40000    # 90.0f
        0x42700000    # 60.0f
        0x0
    .end array-data
.end method

.method private makeCircleData([F[FI)Landroid/animation/ValueAnimator;
    .locals 9

    const/4 v0, 0x0

    .line 145
    aget v1, p1, v0

    const/4 v2, 0x1

    .line 146
    aget p1, p1, v2

    .line 147
    aget v3, p2, v0

    .line 148
    aget p2, p2, v2

    sub-float v4, v1, v3

    mul-float/2addr v4, v4

    sub-float v5, p1, p2

    mul-float v6, v5, v5

    add-float/2addr v4, v6

    float-to-double v6, v4

    .line 150
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v4, v6

    iput v4, p0, Lcom/android/camera/ui/PointToLineRotate;->circleR:F

    .line 151
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/android/camera/ui/PointToLineRotate;->circleR:F

    div-float/2addr v4, v5

    float-to-double v5, v4

    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    cmpg-double v7, v5, v7

    if-gez v7, :cond_0

    const/high16 v4, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v5, v5, v7

    if-lez v5, :cond_1

    const/high16 v4, 0x3f800000    # 1.0f

    :cond_1
    :goto_0
    float-to-double v4, v4

    .line 157
    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    double-to-float v4, v4

    cmpl-float v5, v1, v3

    const/high16 v6, 0x40000000    # 2.0f

    if-ltz v5, :cond_2

    cmpl-float v5, p1, p2

    if-ltz v5, :cond_2

    goto :goto_2

    :cond_2
    cmpg-float v1, v1, v3

    if-gez v1, :cond_3

    cmpl-float v3, p1, p2

    if-ltz v3, :cond_3

    .line 161
    iget p1, p0, Lcom/android/camera/ui/PointToLineRotate;->pi:F

    goto :goto_1

    :cond_3
    if-gez v1, :cond_4

    cmpg-float p1, p1, p2

    if-gez p1, :cond_4

    .line 163
    iget p1, p0, Lcom/android/camera/ui/PointToLineRotate;->pi:F

    add-float/2addr v4, p1

    goto :goto_2

    .line 165
    :cond_4
    iget p1, p0, Lcom/android/camera/ui/PointToLineRotate;->pi:F

    mul-float/2addr p1, v6

    :goto_1
    sub-float v4, p1, v4

    :goto_2
    const/4 p1, 0x2

    new-array p1, p1, [F

    aput v4, p1, v0

    .line 167
    iget p0, p0, Lcom/android/camera/ui/PointToLineRotate;->pi:F

    mul-float/2addr p0, v6

    add-float/2addr v4, p0

    aput v4, p1, v2

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    const-wide/16 p1, 0x5dc

    .line 168
    invoke-virtual {p0, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 169
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long p1, p3

    .line 170
    invoke-virtual {p0, p1, p2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 171
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-object p0
.end method

.method private varargs makeEndValueAnimator([F)Landroid/animation/ValueAnimator;
    .locals 2

    .line 134
    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 135
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v0, 0x2bc

    .line 136
    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 137
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-object p0
.end method

.method private varargs makeValueAnimator([F)Landroid/animation/ValueAnimator;
    .locals 2

    .line 126
    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 127
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v0, 0x2bc

    .line 128
    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 129
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-object p0
.end method


# virtual methods
.method public isLoading()Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/android/camera/ui/PointToLineRotate;->mIsLoading:Z

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 79
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 80
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 81
    iget v0, p0, Lcom/android/camera/ui/PointToLineRotate;->mRadius:I

    int-to-float v2, v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    iget v4, p0, Lcom/android/camera/ui/PointToLineRotate;->mRadius:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/android/camera/ui/PointToLineRotate;->mRadius:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 82
    iget-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    .line 83
    invoke-direct {p0}, Lcom/android/camera/ui/PointToLineRotate;->loading()V

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startAngle:F

    const/high16 v0, -0x3d100000    # -120.0f

    .line 86
    iput v0, p0, Lcom/android/camera/ui/PointToLineRotate;->angle:F

    .line 88
    iget-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/ui/PointToLineRotate;->mUserSetStop:Z

    if-eqz v0, :cond_1

    return-void

    .line 93
    :cond_1
    iget v2, p0, Lcom/android/camera/ui/PointToLineRotate;->startAngle:F

    iget v3, p0, Lcom/android/camera/ui/PointToLineRotate;->angle:F

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/android/camera/ui/PointToLineRotate;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 94
    iget-object p1, p0, Lcom/android/camera/ui/PointToLineRotate;->endValue:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 95
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    const/4 p1, 0x0

    .line 96
    iput-boolean p1, p0, Lcom/android/camera/ui/PointToLineRotate;->mUserSetStop:Z

    :cond_3
    return-void
.end method

.method public setBgColor(I)V
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/camera/ui/PointToLineRotate;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setColor(I)V
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/camera/ui/PointToLineRotate;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public startLoading()V
    .locals 1

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lcom/android/camera/ui/PointToLineRotate;->mIsLoading:Z

    .line 55
    invoke-direct {p0}, Lcom/android/camera/ui/PointToLineRotate;->loading()V

    return-void
.end method

.method public stopLoading()V
    .locals 1

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/android/camera/ui/PointToLineRotate;->mIsLoading:Z

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/android/camera/ui/PointToLineRotate;->startValue:Landroid/animation/ValueAnimator;

    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/android/camera/ui/PointToLineRotate;->mUserSetStop:Z

    return-void
.end method
