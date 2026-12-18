.class public final Lcom/android/camera/crop/GeometryMathUtils;
.super Ljava/lang/Object;
.source "GeometryMathUtils.java"


# static fields
.field public static final SHOW_SCALE:F = 0.9f

.field private static final TAG:Ljava/lang/String; = "GeometryMathUtils"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clamp(FFF)F
    .locals 0

    .line 50
    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static dotProduct([F[F)F
    .locals 2

    const/4 v0, 0x0

    .line 101
    aget v1, p0, v0

    aget v0, p1, v0

    mul-float/2addr v1, v0

    const/4 v0, 0x1

    aget p0, p0, v0

    aget p1, p1, v0

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    return v1
.end method

.method private static getRotationForOrientation(I)I
    .locals 1

    .line 0
    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 p0, 0x10e

    return p0

    :cond_1
    const/16 p0, 0x5a

    return p0

    :cond_2
    const/16 p0, 0xb4

    return p0
.end method

.method public static getUnitVectorFromPoints([F[F)[F
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 126
    aget v2, p1, v1

    aget v3, p0, v1

    sub-float/2addr v2, v3

    aput v2, v0, v1

    const/4 v3, 0x1

    aget p1, p1, v3

    aget p0, p0, v3

    sub-float/2addr p1, p0

    aput p1, v0, v3

    mul-float/2addr v2, v2

    mul-float/2addr p1, p1

    add-float/2addr v2, p1

    float-to-double p0, v2

    .line 129
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    aget p1, v0, v1

    div-float/2addr p1, p0

    aput p1, v0, v1

    aget p1, v0, v3

    div-float/2addr p1, p0

    aput p1, v0, v3

    return-object v0
.end method

.method public static getVectorFromPoints([F[F)[F
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 119
    aget v2, p1, v1

    aget v3, p0, v1

    sub-float/2addr v2, v3

    aput v2, v0, v1

    const/4 v1, 0x1

    aget p1, p1, v1

    aget p0, p0, v1

    sub-float/2addr p1, p0

    aput p1, v0, v1

    return-object v0
.end method

.method public static lineIntersect([F[F)[F
    .locals 11

    const/4 v0, 0x0

    .line 54
    aget v1, p0, v0

    const/4 v2, 0x1

    .line 55
    aget v3, p0, v2

    const/4 v4, 0x2

    .line 56
    aget v5, p0, v4

    const/4 v6, 0x3

    .line 57
    aget p0, p0, v6

    .line 58
    aget v7, p1, v0

    .line 59
    aget v8, p1, v2

    .line 60
    aget v9, p1, v4

    .line 61
    aget p1, p1, v6

    sub-float/2addr v1, v5

    sub-float/2addr v3, p0

    sub-float v6, v5, v9

    sub-float v10, p1, p0

    sub-float/2addr v7, v9

    sub-float/2addr v8, p1

    mul-float p1, v3, v7

    mul-float v9, v1, v8

    sub-float/2addr p1, v9

    const/4 v9, 0x0

    cmpl-float v9, p1, v9

    if-nez v9, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    mul-float/2addr v10, v7

    mul-float/2addr v8, v6

    add-float/2addr v10, v8

    div-float/2addr v10, p1

    new-array p1, v4, [F

    mul-float/2addr v1, v10

    add-float/2addr v5, v1

    aput v5, p1, v0

    mul-float/2addr v10, v3

    add-float/2addr p0, v10

    aput p0, p1, v2

    return-object p1
.end method

.method public static normalize([F)[F
    .locals 5

    const/4 v0, 0x0

    .line 105
    aget v1, p0, v0

    mul-float/2addr v1, v1

    const/4 v2, 0x1

    aget v3, p0, v2

    mul-float/2addr v3, v3

    add-float/2addr v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v1, v3

    const/4 v3, 0x2

    new-array v3, v3, [F

    .line 106
    aget v4, p0, v0

    div-float/2addr v4, v1

    aput v4, v3, v0

    aget p0, p0, v2

    div-float/2addr p0, v1

    aput p0, v3, v2

    return-object v3
.end method

.method public static roundNearest(Landroid/graphics/RectF;)Landroid/graphics/Rect;
    .locals 4

    .line 163
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    .line 164
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static scalarProjection([F[F)F
    .locals 2

    const/4 v0, 0x0

    .line 114
    aget v0, p1, v0

    mul-float/2addr v0, v0

    const/4 v1, 0x1

    aget v1, p1, v1

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 115
    invoke-static {p0, p1}, Lcom/android/camera/crop/GeometryMathUtils;->dotProduct([F[F)F

    move-result p0

    div-float/2addr p0, v0

    return p0
.end method

.method public static scale(FFFF)F
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-eqz v1, :cond_1

    cmpl-float v0, p0, v0

    if-eqz v0, :cond_1

    cmpl-float v0, p0, p2

    if-nez v0, :cond_0

    cmpl-float v0, p1, p3

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    div-float/2addr p2, p0

    div-float/2addr p3, p1

    .line 159
    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public static scaleRect(Landroid/graphics/RectF;F)V
    .locals 4

    .line 136
    iget v0, p0, Landroid/graphics/RectF;->left:F

    mul-float/2addr v0, p1

    iget v1, p0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v1, p1

    iget v2, p0, Landroid/graphics/RectF;->right:F

    mul-float/2addr v2, p1

    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v3, p1

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public static shortestVectorFromPointToLine([F[F)[F
    .locals 9

    const/4 v0, 0x0

    .line 80
    aget v1, p1, v0

    const/4 v2, 0x2

    .line 81
    aget v3, p1, v2

    const/4 v4, 0x1

    .line 82
    aget v5, p1, v4

    const/4 v6, 0x3

    .line 83
    aget p1, p1, v6

    sub-float/2addr v3, v1

    sub-float/2addr p1, v5

    const/4 v6, 0x0

    cmpl-float v7, v3, v6

    if-nez v7, :cond_0

    cmpl-float v6, p1, v6

    if-nez v6, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 88
    :cond_0
    aget v6, p0, v0

    sub-float/2addr v6, v1

    mul-float/2addr v6, v3

    aget v7, p0, v4

    sub-float/2addr v7, v5

    mul-float/2addr v7, p1

    add-float/2addr v6, v7

    mul-float v7, v3, v3

    mul-float v8, p1, p1

    add-float/2addr v7, v8

    div-float/2addr v6, v7

    mul-float/2addr v3, v6

    add-float/2addr v1, v3

    mul-float/2addr v6, p1

    add-float/2addr v5, v6

    new-array p1, v2, [F

    .line 93
    aget v2, p0, v0

    sub-float/2addr v1, v2

    aput v1, p1, v0

    aget p0, p0, v4

    sub-float/2addr v5, p0

    aput v5, p1, v4

    return-object p1
.end method

.method public static vectorLength([F)F
    .locals 2

    const/4 v0, 0x0

    .line 152
    aget v0, p0, v0

    mul-float/2addr v0, v0

    const/4 v1, 0x1

    aget p0, p0, v1

    mul-float/2addr p0, p0

    add-float/2addr v0, p0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public static vectorSubtract([F[F)[F
    .locals 5

    .line 141
    array-length v0, p0

    .line 142
    array-length v1, p1

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 144
    :cond_0
    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 146
    aget v3, p0, v2

    aget v4, p1, v2

    sub-float/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method
