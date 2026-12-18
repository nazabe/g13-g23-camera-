.class public Lcom/android/camera/ui/ProgressRenderer;
.super Ljava/lang/Object;
.source "ProgressRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ProgressRenderer$VisibilityListener;
    }
.end annotation


# static fields
.field private static final SHOW_PROGRESS_X_ADDITIONAL_MS:I = 0x64


# instance fields
.field private mArcBounds:Landroid/graphics/RectF;

.field private mProgressAngleDegrees:I

.field private final mProgressBasePaint:Landroid/graphics/Paint;

.field private final mProgressPaint:Landroid/graphics/Paint;

.field private final mProgressRadius:I

.field private mTimeToHide:J

.field private mVisibilityListener:Lcom/android/camera/ui/ProgressRenderer$VisibilityListener;

.field private mVisible:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mArcBounds:Landroid/graphics/RectF;

    const/16 v0, 0x10e

    .line 41
    iput v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressAngleDegrees:I

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisible:Z

    const-wide/16 v0, 0x0

    .line 52
    iput-wide v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mTimeToHide:J

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0703cc

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressRadius:I

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0703cd

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    const v0, 0x3e4ccccd    # 0.2f

    .line 58
    invoke-static {p1, v0}, Lcom/android/camera/ui/ProgressRenderer;->createProgressPaint(IF)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressBasePaint:Landroid/graphics/Paint;

    .line 59
    invoke-static {p1, v2}, Lcom/android/camera/ui/ProgressRenderer;->createProgressPaint(IF)Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private static createProgressPaint(IF)Landroid/graphics/Paint;
    .locals 2

    .line 119
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 120
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    const/16 v1, 0xff

    .line 122
    invoke-static {p1, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p0, p0

    .line 123
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 124
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-object v0
.end method


# virtual methods
.method public isVisible()Z
    .locals 0

    .line 115
    iget-boolean p0, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisible:Z

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;II)V
    .locals 8

    .line 91
    iget-boolean v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisible:Z

    if-nez v0, :cond_0

    return-void

    .line 94
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressRadius:I

    sub-int v2, p2, v1

    int-to-float v2, v2

    sub-int v3, p3, v1

    int-to-float v3, v3

    add-int v4, p2, v1

    int-to-float v4, v4

    add-int/2addr v1, p3

    int-to-float v1, v1

    invoke-direct {v0, v2, v3, v4, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mArcBounds:Landroid/graphics/RectF;

    int-to-float p2, p2

    int-to-float p3, p3

    .line 98
    iget v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressRadius:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressBasePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 99
    iget-object v3, p0, Lcom/android/camera/ui/ProgressRenderer;->mArcBounds:Landroid/graphics/RectF;

    const/high16 v4, -0x3d4c0000    # -90.0f

    iget p2, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressAngleDegrees:I

    int-to-float v5, p2

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 103
    iget p1, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressAngleDegrees:I

    const/16 p2, 0x168

    if-ne p1, p2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mTimeToHide:J

    cmp-long p1, p1, v0

    if-lez p1, :cond_1

    const/4 p1, 0x0

    .line 104
    iput-boolean p1, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisible:Z

    .line 105
    iget-object p0, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisibilityListener:Lcom/android/camera/ui/ProgressRenderer$VisibilityListener;

    if-eqz p0, :cond_1

    .line 106
    invoke-interface {p0}, Lcom/android/camera/ui/ProgressRenderer$VisibilityListener;->onHidden()V

    :cond_1
    return-void
.end method

.method public setProgress(I)V
    .locals 4

    const/4 v0, 0x0

    .line 77
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const v1, 0x40666666    # 3.6f

    int-to-float v2, p1

    mul-float/2addr v2, v1

    float-to-int v1, v2

    .line 78
    iput v1, p0, Lcom/android/camera/ui/ProgressRenderer;->mProgressAngleDegrees:I

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    .line 82
    iput-boolean p1, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisible:Z

    .line 83
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x64

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/camera/ui/ProgressRenderer;->mTimeToHide:J

    :cond_0
    return-void
.end method

.method public setVisibilityListener(Lcom/android/camera/ui/ProgressRenderer$VisibilityListener;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/ui/ProgressRenderer;->mVisibilityListener:Lcom/android/camera/ui/ProgressRenderer$VisibilityListener;

    return-void
.end method
