.class public Lcom/android/camera/ui/Arrows;
.super Landroid/view/View;
.source "Arrows.java"


# static fields
.field private static final ARROW_COLOR:I = -0x1

.field private static final ARROW_END_DEGREE:D = 15.0

.field private static final ARROW_END_LENGTH:I = 0x32


# instance fields
.field private mPaint:Landroid/graphics/Paint;

.field private mPaths:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 51
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/Arrows;->mPaths:Ljava/util/ArrayList;

    .line 52
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/Arrows;->mPaint:Landroid/graphics/Paint;

    .line 53
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget-object p1, p0, Lcom/android/camera/ui/Arrows;->mPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 55
    iget-object p0, p0, Lcom/android/camera/ui/Arrows;->mPaint:Landroid/graphics/Paint;

    const/high16 p1, 0x40000000    # 2.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method public addPath([F[F)V
    .locals 15

    move-object/from16 v0, p1

    .line 69
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 70
    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    const/4 v2, 0x0

    .line 71
    aget v3, v0, v2

    aget v2, p2, v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v2, 0x1

    move v3, v2

    .line 72
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_1

    .line 73
    array-length v4, v0

    sub-int/2addr v4, v2

    if-ne v3, v4, :cond_0

    .line 74
    aget v4, v0, v3

    aget v5, p2, v3

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 76
    aget v4, p2, v3

    add-int/lit8 v5, v3, -0x1

    aget v6, p2, v5

    sub-float/2addr v4, v6

    float-to-double v6, v4

    aget v4, v0, v3

    aget v5, v0, v5

    sub-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x402e000000000000L    # 15.0

    add-double/2addr v4, v6

    const-wide v6, 0x4076800000000000L    # 360.0

    add-double/2addr v4, v6

    rem-double/2addr v4, v6

    .line 78
    aget v8, v0, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x4049000000000000L    # 50.0

    mul-double/2addr v9, v11

    double-to-float v9, v9

    sub-float/2addr v8, v9

    aget v9, p2, v3

    .line 79
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double/2addr v13, v11

    double-to-float v10, v13

    sub-float/2addr v9, v10

    .line 78
    invoke-virtual {v1, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 80
    aget v8, v0, v3

    aget v9, p2, v3

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    const-wide/high16 v8, 0x403e000000000000L    # 30.0

    sub-double/2addr v4, v8

    add-double/2addr v4, v6

    rem-double/2addr v4, v6

    .line 82
    aget v6, v0, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v7, v11

    double-to-float v7, v7

    sub-float/2addr v6, v7

    aget v7, p2, v3

    .line 83
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v4, v11

    double-to-float v4, v4

    sub-float/2addr v7, v4

    .line 82
    invoke-virtual {v1, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1

    .line 86
    :cond_0
    aget v4, v0, v3

    aget v5, p2, v3

    add-int/lit8 v6, v3, 0x1

    aget v7, v0, v6

    aget v6, p2, v6

    invoke-virtual {v1, v4, v5, v7, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_1
    move-object v3, p0

    .line 88
    iget-object v0, v3, Lcom/android/camera/ui/Arrows;->mPaths:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 60
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 61
    iget-object v0, p0, Lcom/android/camera/ui/Arrows;->mPaths:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 62
    :goto_0
    iget-object v1, p0, Lcom/android/camera/ui/Arrows;->mPaths:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 63
    iget-object v1, p0, Lcom/android/camera/ui/Arrows;->mPaths:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    iget-object v2, p0, Lcom/android/camera/ui/Arrows;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
