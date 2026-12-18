.class public Lcom/android/camera/ui/CircleRotateView;
.super Landroid/view/View;
.source "CircleRotateView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_CircleRotateView"


# instance fields
.field private mPaint:Landroid/graphics/Paint;

.field private mRealSweepAngle:F

.field private mStartAngle:F

.field private mSweepAngle:F

.field private valueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mStartAngle:F

    .line 28
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mSweepAngle:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mStartAngle:F

    .line 28
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mSweepAngle:F

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/CircleRotateView;)F
    .locals 0

    .line 24
    iget p0, p0, Lcom/android/camera/ui/CircleRotateView;->mSweepAngle:F

    return p0
.end method

.method static synthetic access$002(Lcom/android/camera/ui/CircleRotateView;F)F
    .locals 0

    .line 24
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mSweepAngle:F

    return p1
.end method

.method static synthetic access$102(Lcom/android/camera/ui/CircleRotateView;F)F
    .locals 0

    .line 24
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mRealSweepAngle:F

    return p1
.end method

.method static synthetic access$202(Lcom/android/camera/ui/CircleRotateView;F)F
    .locals 0

    .line 24
    iput p1, p0, Lcom/android/camera/ui/CircleRotateView;->mStartAngle:F

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 43
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 44
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v0, 0x430a0000    # 138.0f

    const/high16 v2, 0x42de0000    # 111.0f

    const/high16 v3, 0x42240000    # 41.0f

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v1, v3, v4, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 45
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    const/16 v2, -0x2f00

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 48
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 49
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 50
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->SOLID:Landroid/graphics/BlurMaskFilter$Blur;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-direct {v3, v5, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 51
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 52
    sget-object v3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 53
    new-instance v2, Landroid/graphics/PathDashPathEffect;

    sget-object v3, Landroid/graphics/PathDashPathEffect$Style;->ROTATE:Landroid/graphics/PathDashPathEffect$Style;

    invoke-direct {v2, v0, v5, v4, v3}, Landroid/graphics/PathDashPathEffect;-><init>(Landroid/graphics/Path;FFLandroid/graphics/PathDashPathEffect$Style;)V

    .line 54
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 55
    iget v0, p0, Lcom/android/camera/ui/CircleRotateView;->mRealSweepAngle:F

    const/high16 v2, 0x43b40000    # 360.0f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v2, 0x0

    .line 56
    iget v3, p0, Lcom/android/camera/ui/CircleRotateView;->mSweepAngle:F

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_0

    .line 58
    :cond_0
    iget v2, p0, Lcom/android/camera/ui/CircleRotateView;->mStartAngle:F

    iget v3, p0, Lcom/android/camera/ui/CircleRotateView;->mSweepAngle:F

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/android/camera/ui/CircleRotateView;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method public startCircleAnimator()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 62
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->valueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x28a

    .line 63
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 64
    iget-object v0, p0, Lcom/android/camera/ui/CircleRotateView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/ui/CircleRotateView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/CircleRotateView$1;-><init>(Lcom/android/camera/ui/CircleRotateView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 77
    iget-object p0, p0, Lcom/android/camera/ui/CircleRotateView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
        0x44340000    # 720.0f
    .end array-data
.end method
