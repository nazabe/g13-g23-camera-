.class public Lcom/sensetime/faceapi/utils/FaceInfoUtils;
.super Ljava/lang/Object;
.source "FaceInfoUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FaceInfoUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearFace(Landroid/view/SurfaceView;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 97
    :cond_0
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 99
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 100
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method public static distanceFromRects(Landroid/graphics/Rect;Landroid/graphics/Rect;)I
    .locals 2

    .line 36
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public static drawFace(Landroid/view/SurfaceView;Landroid/graphics/Matrix;[Lcom/sensetime/faceapi/model/FaceInfo;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 41
    :cond_0
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 43
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    if-eqz p2, :cond_2

    .line 45
    array-length v1, p2

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p2, v2

    .line 46
    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    if-eqz p1, :cond_1

    .line 48
    invoke-virtual {v0, p1}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    :cond_1
    const/4 v4, 0x1

    .line 50
    invoke-static {v3, v0, v4}, Lcom/sensetime/faceapi/utils/FaceInfoUtils;->drawFace(Lcom/sensetime/faceapi/model/FaceInfo;Landroid/graphics/Canvas;Z)V

    .line 51
    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_2
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_3
    return-void
.end method

.method private static drawFace(Lcom/sensetime/faceapi/model/FaceInfo;Landroid/graphics/Canvas;Z)V
    .locals 11

    .line 104
    iget-object v0, p0, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    .line 105
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v2, 0x4

    .line 106
    div-int/2addr v1, v2

    int-to-float v3, v1

    const/high16 v4, 0x41f00000    # 30.0f

    div-float v4, v3, v4

    const/high16 v5, 0x40000000    # 2.0f

    .line 107
    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/16 v5, 0x20

    new-array v5, v5, [F

    .line 108
    iget v6, v0, Landroid/graphics/Rect;->left:I

    int-to-float v7, v6

    const/4 v8, 0x0

    aput v7, v5, v8

    iget v7, v0, Landroid/graphics/Rect;->top:I

    add-int v9, v7, v1

    int-to-float v9, v9

    const/4 v10, 0x1

    aput v9, v5, v10

    const/4 v9, 0x2

    int-to-float v10, v6

    aput v10, v5, v9

    const/4 v9, 0x3

    int-to-float v10, v7

    aput v10, v5, v9

    int-to-float v9, v6

    sub-float/2addr v9, v4

    aput v9, v5, v2

    const/4 v2, 0x5

    int-to-float v9, v7

    aput v9, v5, v2

    add-int v2, v6, v1

    int-to-float v2, v2

    const/4 v9, 0x6

    aput v2, v5, v9

    const/4 v2, 0x7

    int-to-float v9, v7

    aput v9, v5, v2

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v9, v2

    const/16 v10, 0x8

    aput v9, v5, v10

    add-int v9, v7, v1

    int-to-float v9, v9

    const/16 v10, 0x9

    aput v9, v5, v10

    const/16 v9, 0xa

    int-to-float v10, v2

    aput v10, v5, v9

    const/16 v9, 0xb

    int-to-float v10, v7

    aput v10, v5, v9

    int-to-float v9, v2

    add-float/2addr v9, v4

    const/16 v10, 0xc

    aput v9, v5, v10

    const/16 v9, 0xd

    int-to-float v10, v7

    aput v10, v5, v9

    sub-int v9, v2, v1

    int-to-float v9, v9

    const/16 v10, 0xe

    aput v9, v5, v10

    const/16 v9, 0xf

    int-to-float v7, v7

    aput v7, v5, v9

    const/16 v7, 0x10

    int-to-float v9, v6

    aput v9, v5, v7

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int v7, v0, v1

    int-to-float v7, v7

    const/16 v9, 0x11

    aput v7, v5, v9

    const/16 v7, 0x12

    int-to-float v9, v6

    aput v9, v5, v7

    const/16 v7, 0x13

    int-to-float v9, v0

    aput v9, v5, v7

    int-to-float v7, v6

    sub-float/2addr v7, v4

    const/16 v9, 0x14

    aput v7, v5, v9

    const/16 v7, 0x15

    int-to-float v9, v0

    aput v9, v5, v7

    add-int/2addr v6, v1

    int-to-float v6, v6

    const/16 v7, 0x16

    aput v6, v5, v7

    const/16 v6, 0x17

    int-to-float v7, v0

    aput v7, v5, v6

    const/16 v6, 0x18

    int-to-float v7, v2

    aput v7, v5, v6

    sub-int v6, v0, v1

    int-to-float v6, v6

    const/16 v7, 0x19

    aput v6, v5, v7

    const/16 v6, 0x1a

    int-to-float v7, v2

    aput v7, v5, v6

    const/16 v6, 0x1b

    int-to-float v7, v0

    aput v7, v5, v6

    int-to-float v6, v2

    add-float/2addr v6, v4

    const/16 v4, 0x1c

    aput v6, v5, v4

    const/16 v4, 0x1d

    int-to-float v6, v0

    aput v6, v5, v4

    sub-int/2addr v2, v1

    int-to-float v1, v2

    const/16 v2, 0x1e

    aput v1, v5, v2

    const/16 v1, 0x1f

    int-to-float v0, v0

    aput v0, v5, v1

    .line 125
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    if-eqz p2, :cond_0

    const/16 p2, 0x8a

    const/16 v1, 0xf3

    const/16 v2, 0x39

    .line 127
    invoke-static {v2, p2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x2a

    const/16 v1, 0x4f

    const/16 v2, 0xef

    .line 129
    invoke-static {v2, p2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    const/high16 p2, 0x42200000    # 40.0f

    div-float/2addr v3, p2

    const/high16 p2, 0x3f800000    # 1.0f

    .line 131
    invoke-static {p2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3e99999a    # 0.3f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 132
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    invoke-virtual {p1, v5, v0}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    .line 136
    invoke-static {p2, v3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr p2, v1

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 137
    iget-object p0, p0, Lcom/sensetime/faceapi/model/FaceInfo;->facePoints:[Landroid/graphics/PointF;

    array-length p2, p0

    :goto_1
    if-ge v8, p2, :cond_1

    aget-object v1, p0, v8

    .line 139
    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v2, v1, v0}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static drawFaceRects(Landroid/view/SurfaceView;[Landroid/graphics/Rect;Landroid/graphics/Matrix;)V
    .locals 4

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 59
    :cond_0
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 61
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 62
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/high16 v3, -0x10000

    .line 63
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 64
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 65
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz p2, :cond_1

    .line 68
    invoke-virtual {v0, p2}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 70
    :cond_1
    array-length p2, p1

    :goto_0
    if-ge v2, p2, :cond_2

    aget-object v3, p1, v2

    .line 71
    invoke-virtual {v0, v3, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 73
    :cond_2
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static drawFaceRects(Landroid/view/SurfaceView;[Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 4

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 78
    :cond_0
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 80
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 81
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/high16 v3, -0x10000

    .line 82
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 84
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz p2, :cond_1

    .line 87
    invoke-virtual {v0, p2}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 89
    :cond_1
    array-length p2, p1

    :goto_0
    if-ge v2, p2, :cond_2

    aget-object v3, p1, v2

    .line 90
    invoke-virtual {v0, v3, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 92
    :cond_2
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private static drawText(Landroid/graphics/Canvas;Ljava/lang/String;IILandroid/graphics/Paint;I)V
    .locals 3

    .line 143
    invoke-static {p1, p4, p5}, Lcom/sensetime/faceapi/utils/FaceInfoUtils;->getTextSize(Ljava/lang/String;Landroid/graphics/Paint;I)I

    move-result v0

    const/4 v1, 0x7

    if-gt v0, v1, :cond_0

    move v0, v1

    :cond_0
    int-to-float v0, v0

    .line 147
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 148
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p4, p1, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 150
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v1, p5

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p2, v1

    int-to-float p2, p2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p5

    div-int/lit8 p5, p5, 0x2

    sub-int/2addr p3, p5

    int-to-float p3, p3

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static findFaceById([Lcom/sensetime/faceapi/model/FaceInfo;I)Lcom/sensetime/faceapi/model/FaceInfo;
    .locals 4

    .line 177
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 178
    iget v3, v2, Lcom/sensetime/faceapi/model/FaceInfo;->id:I

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMaxFace([Lcom/sensetime/faceapi/model/FaceInfo;)Lcom/sensetime/faceapi/model/FaceInfo;
    .locals 4

    if-eqz p0, :cond_2

    .line 24
    array-length v0, p0

    if-lez v0, :cond_2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 26
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 27
    aget-object v2, p0, v0

    iget-object v2, v2, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    aget-object v3, p0, v1

    iget-object v3, v3, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-le v2, v3, :cond_0

    move v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 31
    :cond_1
    aget-object p0, p0, v1

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getTextSize(Ljava/lang/String;Landroid/graphics/Paint;I)I
    .locals 4

    .line 154
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 155
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-ge v3, p2, :cond_0

    add-int/lit8 v2, v2, 0x1

    int-to-float v3, v2

    .line 157
    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 158
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, p0, v1, v3, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static sortFacesByWidth([Lcom/sensetime/faceapi/model/FaceInfo;)[Lcom/sensetime/faceapi/model/FaceInfo;
    .locals 1

    if-eqz p0, :cond_1

    .line 164
    array-length v0, p0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    new-instance v0, Lcom/sensetime/faceapi/utils/FaceInfoUtils$1;

    invoke-direct {v0}, Lcom/sensetime/faceapi/utils/FaceInfoUtils$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method
