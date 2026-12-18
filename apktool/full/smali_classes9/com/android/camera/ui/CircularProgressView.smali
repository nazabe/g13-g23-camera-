.class public Lcom/android/camera/ui/CircularProgressView;
.super Landroid/view/View;
.source "CircularProgressView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_CircularProgressView"


# instance fields
.field private mAnimator:Landroid/animation/ValueAnimator;

.field private mBackPaint:Landroid/graphics/Paint;

.field private mColorArray:[I

.field private mCurProgress:I

.field private mInProgress:Z

.field private mInterval:I

.field private mMaxProgress:I

.field private mMaxTime:I

.field private mProgPaint:Landroid/graphics/Paint;

.field private mProgressHandler:Landroid/os/Handler;

.field private mProgressThread:Landroid/os/HandlerThread;

.field private mRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x61

    .line 28
    iput p1, p0, Lcom/android/camera/ui/CircularProgressView;->mMaxProgress:I

    const/16 p1, 0x46

    .line 29
    iput p1, p0, Lcom/android/camera/ui/CircularProgressView;->mInterval:I

    const/16 p1, 0x1964

    .line 30
    iput p1, p0, Lcom/android/camera/ui/CircularProgressView;->mMaxTime:I

    const/4 p1, 0x0

    .line 32
    iput-boolean p1, p0, Lcom/android/camera/ui/CircularProgressView;->mInProgress:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/CircularProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x61

    .line 28
    iput p3, p0, Lcom/android/camera/ui/CircularProgressView;->mMaxProgress:I

    const/16 p3, 0x46

    .line 29
    iput p3, p0, Lcom/android/camera/ui/CircularProgressView;->mInterval:I

    const/16 p3, 0x1964

    .line 30
    iput p3, p0, Lcom/android/camera/ui/CircularProgressView;->mMaxTime:I

    const/4 p3, 0x0

    .line 32
    iput-boolean p3, p0, Lcom/android/camera/ui/CircularProgressView;->mInProgress:Z

    .line 46
    sget-object v0, Lcom/motorola/odm/camera3/R$styleable;->CircularProgressView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 48
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    .line 49
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 50
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 51
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 52
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 53
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 54
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    .line 57
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 58
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 59
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 60
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 61
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    const/4 v0, 0x5

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    const/4 v0, 0x2

    const v2, -0xda7406

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p2, 0x4

    .line 64
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    const/4 v0, 0x3

    .line 65
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    if-eq p2, v1, :cond_0

    if-eq v0, v1, :cond_0

    .line 66
    filled-new-array {p2, v0}, [I

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mColorArray:[I

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 67
    iput-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mColorArray:[I

    .line 69
    :goto_0
    iput p3, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    .line 70
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 71
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "circleProgressThread"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressThread:Landroid/os/HandlerThread;

    .line 72
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 73
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressThread:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/CircularProgressView;)I
    .locals 0

    .line 22
    iget p0, p0, Lcom/android/camera/ui/CircularProgressView;->mMaxProgress:I

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/CircularProgressView;)I
    .locals 0

    .line 22
    iget p0, p0, Lcom/android/camera/ui/CircularProgressView;->mMaxTime:I

    return p0
.end method


# virtual methods
.method public getProgress()I
    .locals 0

    .line 102
    iget p0, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 94
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 95
    iget-object v1, p0, Lcom/android/camera/ui/CircularProgressView;->mRectF:Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 96
    iget-object v7, p0, Lcom/android/camera/ui/CircularProgressView;->mRectF:Landroid/graphics/RectF;

    const/high16 v8, -0x3d4c0000    # -90.0f

    iget v0, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    mul-int/lit16 v0, v0, 0x168

    div-int/lit8 v0, v0, 0x64

    int-to-float v9, v0

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 78
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 79
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 80
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    sub-int/2addr p1, p2

    .line 81
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    sub-int/2addr p2, v0

    if-le p1, p2, :cond_0

    move v0, p2

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    int-to-float v0, v0

    .line 82
    iget-object v1, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    iget-object v2, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    .line 83
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x2

    add-int/2addr v1, p1

    .line 84
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    sub-int/2addr p2, v0

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    .line 85
    new-instance p2, Landroid/graphics/RectF;

    int-to-float v2, v1

    int-to-float v3, p1

    add-int/2addr v1, v0

    int-to-float v1, v1

    add-int/2addr p1, v0

    int-to-float p1, p1

    invoke-direct {p2, v2, v3, v1, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/android/camera/ui/CircularProgressView;->mRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public setBackColor(I)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 175
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setBackWidth(I)V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mBackPaint:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 170
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setProgColor(I)V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 185
    iget-object p1, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 186
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setProgColor(II)V
    .locals 1

    .line 190
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    filled-new-array {p1, p2}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/CircularProgressView;->mColorArray:[I

    .line 192
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setProgColor([I)V
    .locals 4

    if-eqz p1, :cond_2

    .line 196
    array-length v0, p1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    array-length v0, p1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mColorArray:[I

    const/4 v0, 0x0

    .line 198
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 199
    iget-object v1, p0, Lcom/android/camera/ui/CircularProgressView;->mColorArray:[I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    aget v3, p1, v0

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 201
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2
    :goto_1
    return-void
.end method

.method public setProgWidth(I)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mProgPaint:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 180
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setProgress(I)V
    .locals 0

    .line 132
    iput p1, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    .line 133
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setProgress(IJ)V
    .locals 4

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget v2, p0, Lcom/android/camera/ui/CircularProgressView;->mInterval:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p2, p2, v2

    if-gtz p2, :cond_0

    .line 139
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/CircularProgressView;->setProgress(I)V

    goto :goto_1

    .line 141
    :cond_0
    :goto_0
    iget-boolean p2, p0, Lcom/android/camera/ui/CircularProgressView;->mInProgress:Z

    if-eqz p2, :cond_2

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, v0

    iget v2, p0, Lcom/android/camera/ui/CircularProgressView;->mInterval:I

    int-to-long v2, v2

    cmp-long p2, p2, v2

    if-gez p2, :cond_1

    goto :goto_0

    .line 143
    :cond_1
    iget p2, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    .line 145
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 147
    iget p2, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    if-lt p2, p1, :cond_0

    :cond_2
    :goto_1
    return-void
.end method

.method public startProgress()V
    .locals 2

    const-string v0, "CAM_CircularProgressView"

    const-string v1, "startProgress"

    .line 106
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 107
    iput v0, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    const/4 v0, 0x1

    .line 108
    iput-boolean v0, p0, Lcom/android/camera/ui/CircularProgressView;->mInProgress:Z

    .line 109
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    if-ne v1, v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/camera/ui/CircularProgressView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/CircularProgressView$1;-><init>(Lcom/android/camera/ui/CircularProgressView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopProgress()V
    .locals 2

    const-string v0, "CAM_CircularProgressView"

    const-string v1, "stopProgress"

    .line 121
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lcom/android/camera/ui/CircularProgressView;->mAnimator:Landroid/animation/ValueAnimator;

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lcom/android/camera/ui/CircularProgressView;->mInProgress:Z

    .line 124
    iget-object v1, p0, Lcom/android/camera/ui/CircularProgressView;->mProgressThread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_0

    .line 125
    invoke-virtual {v1}, Landroid/os/HandlerThread;->interrupt()V

    .line 127
    :cond_0
    iput v0, p0, Lcom/android/camera/ui/CircularProgressView;->mCurProgress:I

    return-void
.end method
