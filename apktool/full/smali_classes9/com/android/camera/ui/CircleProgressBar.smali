.class public Lcom/android/camera/ui/CircleProgressBar;
.super Landroid/view/View;
.source "CircleProgressBar.java"


# static fields
.field private static MAX_PROGRESS:I = 0x55

.field private static final TAG:Ljava/lang/String; = "CAM_CircleProgressBar"


# instance fields
.field private inRoundColor:I

.field private isBold:Z

.field private mAngle:I

.field private mContext:Landroid/content/Context;

.field private mPaint:Landroid/graphics/Paint;

.field private mProgress:I

.field private mText:Ljava/lang/String;

.field private outRoundColor:I

.field private progressBarColor:I

.field private roundWidth:I

.field private style:I

.field private textColor:I

.field private textSize:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 70
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/CircleProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/CircleProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 28
    iput p3, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    .line 79
    iput-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mContext:Landroid/content/Context;

    .line 80
    invoke-virtual {p0, p2}, Lcom/android/camera/ui/CircleProgressBar;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 85
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x0

    .line 28
    iput p3, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    .line 86
    iput-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mContext:Landroid/content/Context;

    .line 87
    invoke-virtual {p0, p2}, Lcom/android/camera/ui/CircleProgressBar;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/ui/CircleProgressBar;I)I
    .locals 0

    .line 24
    iput p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mAngle:I

    return p1
.end method

.method static synthetic access$100()I
    .locals 1

    .line 24
    sget v0, Lcom/android/camera/ui/CircleProgressBar;->MAX_PROGRESS:I

    return v0
.end method

.method static synthetic access$202(Lcom/android/camera/ui/CircleProgressBar;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mText:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public getmProgress()I
    .locals 0

    .line 165
    iget p0, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    return p0
.end method

.method public getmText()Ljava/lang/String;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/android/camera/ui/CircleProgressBar;->mText:Ljava/lang/String;

    return-object p0
.end method

.method public init(Landroid/util/AttributeSet;)V
    .locals 3

    .line 96
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    .line 97
    iget-object v0, p0, Lcom/android/camera/ui/CircleProgressBar;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/motorola/odm/camera3/R$styleable;->CircleProgressBar:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 98
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602c7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->outRoundColor:I

    .line 99
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060035

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->inRoundColor:I

    .line 100
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060321

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const/4 v2, 0x3

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->progressBarColor:I

    const/4 v0, 0x4

    .line 101
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/ui/CircleProgressBar;->isBold:Z

    const/4 v0, 0x5

    const v1, -0xff0100

    .line 102
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->textColor:I

    const/4 v0, 0x1

    const/16 v1, 0xa

    .line 103
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->roundWidth:I

    .line 104
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 112
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 113
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 114
    iget v1, p0, Lcom/android/camera/ui/CircleProgressBar;->roundWidth:I

    div-int/lit8 v1, v1, 0x2

    sub-int v1, v0, v1

    .line 115
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/android/camera/ui/CircleProgressBar;->outRoundColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 116
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/android/camera/ui/CircleProgressBar;->roundWidth:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 117
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 118
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 121
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/android/camera/ui/CircleProgressBar;->inRoundColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 122
    iget v2, p0, Lcom/android/camera/ui/CircleProgressBar;->roundWidth:I

    sub-int/2addr v1, v2

    .line 126
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/android/camera/ui/CircleProgressBar;->progressBarColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 127
    new-instance v5, Landroid/graphics/RectF;

    sub-int v2, v0, v1

    int-to-float v2, v2

    add-int v3, v0, v1

    int-to-float v3, v3

    invoke-direct {v5, v2, v2, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v6, -0x3d4c0000    # -90.0f

    .line 128
    iget v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mAngle:I

    int-to-float v7, v2

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 129
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 132
    iget-object v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float v0, v0

    .line 134
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 136
    iget v2, p0, Lcom/android/camera/ui/CircleProgressBar;->mAngle:I

    add-int/lit8 v2, v2, -0x5a

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    int-to-float v1, v1

    const/4 v2, 0x0

    .line 138
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 139
    iget v3, p0, Lcom/android/camera/ui/CircleProgressBar;->roundWidth:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 141
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 144
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 145
    iget-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 146
    iget-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/android/camera/ui/CircleProgressBar;->textColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    iget-boolean p1, p0, Lcom/android/camera/ui/CircleProgressBar;->isBold:Z

    if-eqz p1, :cond_0

    .line 149
    iget-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 155
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 156
    iput v1, p0, Lcom/android/camera/ui/CircleProgressBar;->textSize:F

    .line 157
    iget-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 159
    iget-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget-object p0, p0, Lcom/android/camera/ui/CircleProgressBar;->mText:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    return-void
.end method

.method public setAnimProgress(I)V
    .locals 2

    .line 202
    sget v0, Lcom/android/camera/ui/CircleProgressBar;->MAX_PROGRESS:I

    if-le p1, v0, :cond_0

    .line 203
    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    goto :goto_0

    .line 205
    :cond_0
    iput p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    .line 208
    :goto_0
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    const/4 v0, 0x0

    filled-new-array {v0, p1}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 210
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v0, 0x5dc

    .line 211
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 213
    new-instance v0, Lcom/android/camera/ui/CircleProgressBar$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/CircleProgressBar$1;-><init>(Lcom/android/camera/ui/CircleProgressBar;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 223
    new-instance v0, Lcom/android/camera/ui/CircleProgressBar$2;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/CircleProgressBar$2;-><init>(Lcom/android/camera/ui/CircleProgressBar;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 245
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public setmProgress(I)V
    .locals 2

    .line 174
    sget v0, Lcom/android/camera/ui/CircleProgressBar;->MAX_PROGRESS:I

    const/16 v1, 0x168

    if-le p1, v0, :cond_0

    .line 175
    iput v0, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    .line 176
    iput v1, p0, Lcom/android/camera/ui/CircleProgressBar;->mAngle:I

    goto :goto_0

    .line 178
    :cond_0
    iput p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mProgress:I

    mul-int/2addr p1, v1

    .line 179
    div-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mAngle:I

    :goto_0
    return-void
.end method

.method public setmText(Ljava/lang/String;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/android/camera/ui/CircleProgressBar;->mText:Ljava/lang/String;

    return-void
.end method
