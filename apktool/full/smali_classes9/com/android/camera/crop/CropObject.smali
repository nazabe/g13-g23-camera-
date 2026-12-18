.class public Lcom/android/camera/crop/CropObject;
.super Ljava/lang/Object;
.source "CropObject.java"


# static fields
.field public static final BOTTOM_LEFT:I = 0x9

.field public static final BOTTOM_RIGHT:I = 0xc

.field public static final MOVE_BLOCK:I = 0x10

.field public static final MOVE_BOTTOM:I = 0x8

.field public static final MOVE_LEFT:I = 0x1

.field public static final MOVE_NONE:I = 0x0

.field public static final MOVE_RIGHT:I = 0x4

.field public static final MOVE_TOP:I = 0x2

.field public static final TOP_LEFT:I = 0x3

.field public static final TOP_RIGHT:I = 0x6


# instance fields
.field private mAspectHeight:F

.field private mAspectWidth:F

.field private mBoundedRect:Lcom/android/camera/crop/BoundedRect;

.field private mFixAspectRatio:Z

.field private mMinSideSize:F

.field private mMovingEdges:I

.field private mRotation:F

.field private mTouchTolerance:F


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 24
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mAspectWidth:F

    .line 25
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mAspectHeight:F

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    const/4 v1, 0x0

    .line 27
    iput v1, p0, Lcom/android/camera/crop/CropObject;->mRotation:F

    const/high16 v1, 0x42340000    # 45.0f

    .line 28
    iput v1, p0, Lcom/android/camera/crop/CropObject;->mTouchTolerance:F

    const/high16 v1, 0x41a00000    # 20.0f

    .line 29
    iput v1, p0, Lcom/android/camera/crop/CropObject;->mMinSideSize:F

    .line 45
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    .line 48
    new-instance v0, Lcom/android/camera/crop/BoundedRect;

    rem-int/lit16 p3, p3, 0x168

    int-to-float p3, p3

    invoke-direct {v0, p3, p1, p2}, Lcom/android/camera/crop/BoundedRect;-><init>(FLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/RectF;Landroid/graphics/RectF;I)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 24
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mAspectWidth:F

    .line 25
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mAspectHeight:F

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    const/4 v1, 0x0

    .line 27
    iput v1, p0, Lcom/android/camera/crop/CropObject;->mRotation:F

    const/high16 v1, 0x42340000    # 45.0f

    .line 28
    iput v1, p0, Lcom/android/camera/crop/CropObject;->mTouchTolerance:F

    const/high16 v1, 0x41a00000    # 20.0f

    .line 29
    iput v1, p0, Lcom/android/camera/crop/CropObject;->mMinSideSize:F

    .line 45
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    .line 52
    new-instance v0, Lcom/android/camera/crop/BoundedRect;

    rem-int/lit16 p3, p3, 0x168

    int-to-float p3, p3

    invoke-direct {v0, p3, p1, p2}, Lcom/android/camera/crop/BoundedRect;-><init>(FLandroid/graphics/RectF;Landroid/graphics/RectF;)V

    iput-object v0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    return-void
.end method

.method private calculateSelectedEdge(FF)I
    .locals 7

    .line 263
    iget-object v0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {v0}, Lcom/android/camera/crop/BoundedRect;->getInner()Landroid/graphics/RectF;

    move-result-object v0

    .line 265
    iget v1, v0, Landroid/graphics/RectF;->left:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 266
    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 267
    iget v3, v0, Landroid/graphics/RectF;->top:F

    sub-float v3, p2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 268
    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, p2, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 272
    iget p0, p0, Lcom/android/camera/crop/CropObject;->mTouchTolerance:F

    cmpg-float v5, v1, p0

    if-gtz v5, :cond_0

    add-float v5, p2, p0

    iget v6, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_0

    sub-float v5, p2, p0

    iget v6, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    cmpg-float v1, v2, p0

    if-gtz v1, :cond_1

    add-float v1, p2, p0

    .line 276
    iget v2, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1

    sub-float/2addr p2, p0

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p2, p2, v1

    if-gtz p2, :cond_1

    const/4 p2, 0x4

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    cmpg-float v1, v3, p0

    if-gtz v1, :cond_2

    add-float v1, p1, p0

    .line 282
    iget v2, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2

    sub-float v1, p1, p0

    iget v2, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    cmpg-float v1, v3, v4

    if-gez v1, :cond_2

    or-int/lit8 p2, p2, 0x2

    goto :goto_1

    :cond_2
    cmpg-float v1, v4, p0

    if-gtz v1, :cond_3

    add-float v1, p1, p0

    .line 286
    iget v2, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_3

    sub-float/2addr p1, p0

    iget p0, v0, Landroid/graphics/RectF;->right:F

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_3

    or-int/lit8 p2, p2, 0x8

    :cond_3
    :goto_1
    return p2
.end method

.method public static checkBlock(I)Z
    .locals 1

    .line 0
    const/16 v0, 0x10

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static checkCorner(I)Z
    .locals 1

    .line 0
    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static checkEdge(I)Z
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1

    const/16 v1, 0x8

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static checkValid(I)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 144
    invoke-static {p0}, Lcom/android/camera/crop/CropObject;->checkBlock(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/android/camera/crop/CropObject;->checkEdge(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 145
    invoke-static {p0}, Lcom/android/camera/crop/CropObject;->checkCorner(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static fixEdgeToCorner(I)I
    .locals 1

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    or-int/lit8 p0, p0, 0x2

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    or-int/lit8 p0, p0, 0x1

    :cond_1
    const/4 v0, 0x4

    if-ne p0, v0, :cond_2

    or-int/lit8 p0, p0, 0x8

    :cond_2
    const/16 v0, 0x8

    if-ne p0, v0, :cond_3

    or-int/lit8 p0, p0, 0x4

    :cond_3
    return p0
.end method

.method private static fixedCornerResize(Landroid/graphics/RectF;IFF)Landroid/graphics/RectF;
    .locals 3

    const/16 v0, 0xc

    if-ne p1, v0, :cond_0

    .line 297
    new-instance p1, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    add-float/2addr v2, v0

    add-float/2addr v2, p2

    iget p2, p0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    add-float/2addr p2, p0

    add-float/2addr p2, p3

    invoke-direct {p1, v0, v1, v2, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x9

    if-ne p1, v0, :cond_1

    .line 300
    new-instance p1, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v1

    sub-float/2addr v0, v1

    add-float/2addr v0, p2

    iget p2, p0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    add-float/2addr p0, p2

    add-float/2addr p0, p3

    invoke-direct {p1, v0, p2, v1, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 303
    new-instance p1, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v1

    sub-float/2addr v0, v1

    add-float/2addr v0, p2

    iget p2, p0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float/2addr p2, v1

    add-float/2addr p2, p3

    iget p3, p0, Landroid/graphics/RectF;->right:F

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p1, v0, p2, p3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x6

    if-ne p1, v0, :cond_3

    .line 306
    new-instance p1, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v2

    sub-float/2addr v1, v2

    add-float/2addr v1, p3

    iget p3, p0, Landroid/graphics/RectF;->left:F

    .line 307
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    add-float/2addr p3, v2

    add-float/2addr p3, p2

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p1, v0, v1, p3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method


# virtual methods
.method public clearSelectState()V
    .locals 1

    const/4 v0, 0x0

    .line 149
    iput v0, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    return-void
.end method

.method public getInnerBounds()Landroid/graphics/RectF;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0}, Lcom/android/camera/crop/BoundedRect;->getInner()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getInnerBounds(Landroid/graphics/RectF;)V
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0, p1}, Lcom/android/camera/crop/BoundedRect;->setToInner(Landroid/graphics/RectF;)V

    return-void
.end method

.method public getOuterBounds()Landroid/graphics/RectF;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0}, Lcom/android/camera/crop/BoundedRect;->getOuter()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getOuterBounds(Landroid/graphics/RectF;)V
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0, p1}, Lcom/android/camera/crop/BoundedRect;->setToOuter(Landroid/graphics/RectF;)V

    return-void
.end method

.method public getSelectState()I
    .locals 0

    .line 76
    iget p0, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    return p0
.end method

.method public hasSelectedEdge()Z
    .locals 0

    .line 126
    iget p0, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isFixedAspect()Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    return p0
.end method

.method public moveCurrentSelection(FF)Z
    .locals 11

    .line 187
    iget v0, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {v0}, Lcom/android/camera/crop/BoundedRect;->getInner()Landroid/graphics/RectF;

    move-result-object v0

    .line 192
    iget v2, p0, Lcom/android/camera/crop/CropObject;->mMinSideSize:F

    .line 194
    iget v3, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    const/16 v4, 0x10

    const/4 v5, 0x1

    if-ne v3, v4, :cond_1

    .line 196
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/crop/BoundedRect;->moveInner(FF)V

    return v5

    :cond_1
    and-int/lit8 v4, v3, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_2

    .line 203
    iget v7, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v7, p1

    iget v8, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    iget v8, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v7, v8

    goto :goto_0

    :cond_2
    move v7, v6

    :goto_0
    and-int/lit8 v8, v3, 0x2

    if-eqz v8, :cond_3

    .line 206
    iget v6, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, p2

    iget v9, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v2

    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v9, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v9

    :cond_3
    and-int/lit8 v9, v3, 0x4

    if-eqz v9, :cond_4

    .line 209
    iget v7, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v7, p1

    iget p1, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr p1, v2

    invoke-static {v7, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v7, v0, Landroid/graphics/RectF;->right:F

    sub-float v7, p1, v7

    :cond_4
    and-int/lit8 p1, v3, 0x8

    if-eqz p1, :cond_5

    .line 213
    iget v6, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v6, p2

    iget p2, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr p2, v2

    invoke-static {v6, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, p2, v2

    .line 217
    :cond_5
    iget-boolean p2, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    if-eqz p2, :cond_8

    const/4 p1, 0x2

    new-array p2, p1, [F

    .line 218
    iget v2, v0, Landroid/graphics/RectF;->left:F

    aput v2, p2, v1

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    aput v2, p2, v5

    new-array v4, p1, [F

    .line 221
    iget v8, v0, Landroid/graphics/RectF;->right:F

    aput v8, v4, v1

    iget v9, v0, Landroid/graphics/RectF;->top:F

    aput v9, v4, v5

    const/4 v10, 0x3

    if-eq v3, v10, :cond_6

    const/16 v10, 0xc

    if-ne v3, v10, :cond_7

    :cond_6
    aput v9, p2, v5

    aput v2, v4, v5

    :cond_7
    new-array v2, p1, [F

    aget v9, p2, v1

    sub-float/2addr v9, v8

    aput v9, v2, v1

    aget p2, p2, v5

    aget v4, v4, v5

    sub-float/2addr p2, v4

    aput p2, v2, v5

    new-array p1, p1, [F

    aput v7, p1, v1

    aput v6, p1, v5

    .line 234
    invoke-static {v2}, Lcom/android/camera/crop/GeometryMathUtils;->normalize([F)[F

    move-result-object p2

    .line 235
    invoke-static {p1, p2}, Lcom/android/camera/crop/GeometryMathUtils;->scalarProjection([F[F)F

    move-result p1

    .line 236
    aget v1, p2, v1

    mul-float/2addr v1, p1

    .line 237
    aget p2, p2, v5

    mul-float/2addr p1, p2

    .line 238
    invoke-static {v0, v3, v1, p1}, Lcom/android/camera/crop/CropObject;->fixedCornerResize(Landroid/graphics/RectF;IFF)Landroid/graphics/RectF;

    move-result-object p1

    .line 240
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0, p1}, Lcom/android/camera/crop/BoundedRect;->fixedAspectResizeInner(Landroid/graphics/RectF;)V

    goto :goto_1

    :cond_8
    if-eqz v4, :cond_9

    .line 243
    iget p2, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, v7

    iput p2, v0, Landroid/graphics/RectF;->left:F

    :cond_9
    if-eqz v8, :cond_a

    .line 246
    iget p2, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr p2, v6

    iput p2, v0, Landroid/graphics/RectF;->top:F

    :cond_a
    if-eqz v9, :cond_b

    .line 249
    iget p2, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr p2, v7

    iput p2, v0, Landroid/graphics/RectF;->right:F

    :cond_b
    if-eqz p1, :cond_c

    .line 252
    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p1, v6

    iput p1, v0, Landroid/graphics/RectF;->bottom:F

    .line 254
    :cond_c
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p0, v0}, Lcom/android/camera/crop/BoundedRect;->resizeInner(Landroid/graphics/RectF;)V

    :goto_1
    return v5
.end method

.method public resetBoundsTo(Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 1

    .line 56
    iget-object p0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p2, p1}, Lcom/android/camera/crop/BoundedRect;->resetTo(FLandroid/graphics/RectF;Landroid/graphics/RectF;)V

    return-void
.end method

.method public rotateOuter(I)V
    .locals 1

    .line 84
    rem-int/lit16 p1, p1, 0x168

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/crop/CropObject;->mRotation:F

    .line 85
    iget-object v0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {v0, p1}, Lcom/android/camera/crop/BoundedRect;->setRotation(F)V

    .line 86
    invoke-virtual {p0}, Lcom/android/camera/crop/CropObject;->clearSelectState()V

    return-void
.end method

.method public selectEdge(FF)Z
    .locals 0

    .line 176
    invoke-direct {p0, p1, p2}, Lcom/android/camera/crop/CropObject;->calculateSelectedEdge(FF)I

    move-result p1

    .line 177
    iget-boolean p2, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    if-eqz p2, :cond_0

    .line 178
    invoke-static {p1}, Lcom/android/camera/crop/CropObject;->fixEdgeToCorner(I)I

    move-result p1

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 183
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/camera/crop/CropObject;->selectEdge(I)Z

    move-result p0

    return p0
.end method

.method public selectEdge(I)Z
    .locals 1

    .line 161
    invoke-static {p1}, Lcom/android/camera/crop/CropObject;->checkValid(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 166
    iget-boolean v0, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/android/camera/crop/CropObject;->checkCorner(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Lcom/android/camera/crop/CropObject;->checkBlock(I)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad corner selected"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 171
    :cond_1
    :goto_0
    iput p1, p0, Lcom/android/camera/crop/CropObject;->mMovingEdges:I

    const/4 p0, 0x1

    return p0

    .line 163
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad edge selected"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setInnerAspectRatio(FF)Z
    .locals 3

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_2

    cmpg-float v0, p2, v0

    if-lez v0, :cond_2

    .line 93
    iget-object v0, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {v0}, Lcom/android/camera/crop/BoundedRect;->getInner()Landroid/graphics/RectF;

    move-result-object v0

    .line 94
    invoke-static {v0, p1, p2}, Lcom/android/camera/crop/CropMath;->fixAspectRatioContained(Landroid/graphics/RectF;FF)V

    .line 95
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Lcom/android/camera/crop/CropObject;->mMinSideSize:F

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget v2, p0, Lcom/android/camera/crop/CropObject;->mMinSideSize:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iput p1, p0, Lcom/android/camera/crop/CropObject;->mAspectWidth:F

    .line 99
    iput p2, p0, Lcom/android/camera/crop/CropObject;->mAspectHeight:F

    const/4 p1, 0x1

    .line 100
    iput-boolean p1, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    .line 101
    iget-object p2, p0, Lcom/android/camera/crop/CropObject;->mBoundedRect:Lcom/android/camera/crop/BoundedRect;

    invoke-virtual {p2, v0}, Lcom/android/camera/crop/BoundedRect;->setInner(Landroid/graphics/RectF;)V

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/crop/CropObject;->clearSelectState()V

    return p1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0

    .line 91
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Width and Height must be greater than zero"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setMinInnerSideSize(F)V
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_0

    .line 117
    iput p1, p0, Lcom/android/camera/crop/CropObject;->mMinSideSize:F

    return-void

    .line 115
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Min dide must be greater than zero"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTouchTolerance(F)V
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_0

    .line 110
    iput p1, p0, Lcom/android/camera/crop/CropObject;->mTouchTolerance:F

    return-void

    .line 108
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Tolerance must be greater than zero"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public unsetAspectRatio()V
    .locals 1

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lcom/android/camera/crop/CropObject;->mFixAspectRatio:Z

    .line 122
    invoke-virtual {p0}, Lcom/android/camera/crop/CropObject;->clearSelectState()V

    return-void
.end method

.method public wouldSelectEdge(FF)I
    .locals 0

    .line 153
    invoke-direct {p0, p1, p2}, Lcom/android/camera/crop/CropObject;->calculateSelectedEdge(FF)I

    move-result p0

    if-eqz p0, :cond_0

    const/16 p1, 0x10

    if-eq p0, p1, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
