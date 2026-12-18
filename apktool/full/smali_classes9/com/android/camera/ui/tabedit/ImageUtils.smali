.class public Lcom/android/camera/ui/tabedit/ImageUtils;
.super Ljava/lang/Object;
.source "ImageUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static encodeYUV420SP([B[III)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    mul-int v3, v1, v2

    .line 49
    array-length v4, v0

    mul-int/lit8 v5, v3, 0x3

    div-int/lit8 v5, v5, 0x2

    if-ne v4, v5, :cond_9

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_0
    if-ge v5, v2, :cond_9

    move v8, v4

    :goto_1
    if-ge v8, v1, :cond_8

    .line 53
    aget v9, p1, v7

    const/high16 v10, 0xff0000

    and-int/2addr v10, v9

    shr-int/lit8 v10, v10, 0x10

    const v11, 0xff00

    and-int/2addr v11, v9

    shr-int/lit8 v11, v11, 0x8

    const/16 v12, 0xff

    and-int/2addr v9, v12

    shr-int/2addr v9, v4

    mul-int/lit8 v13, v10, 0x42

    mul-int/lit16 v14, v11, 0x81

    add-int/2addr v13, v14

    mul-int/lit8 v14, v9, 0x19

    add-int/2addr v13, v14

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v13, v13, 0x8

    add-int/lit8 v13, v13, 0x10

    mul-int/lit8 v14, v10, -0x26

    mul-int/lit8 v15, v11, 0x4a

    sub-int/2addr v14, v15

    mul-int/lit8 v15, v9, 0x70

    add-int/2addr v14, v15

    add-int/lit16 v14, v14, 0x80

    shr-int/lit8 v14, v14, 0x8

    add-int/lit16 v14, v14, 0x80

    mul-int/lit8 v10, v10, 0x70

    mul-int/lit8 v11, v11, 0x5e

    sub-int/2addr v10, v11

    mul-int/lit8 v9, v9, 0x12

    sub-int/2addr v10, v9

    add-int/lit16 v10, v10, 0x80

    shr-int/lit8 v9, v10, 0x8

    add-int/lit16 v9, v9, 0x80

    .line 66
    array-length v10, v0

    if-ge v6, v10, :cond_2

    add-int/lit8 v10, v6, 0x1

    if-gez v13, :cond_0

    move v13, v4

    goto :goto_2

    :cond_0
    if-le v13, v12, :cond_1

    move v13, v12

    :cond_1
    :goto_2
    int-to-byte v11, v13

    .line 67
    aput-byte v11, v0, v6

    move v6, v10

    .line 69
    :cond_2
    rem-int/lit8 v10, v5, 0x2

    if-nez v10, :cond_7

    rem-int/lit8 v10, v7, 0x2

    if-nez v10, :cond_7

    array-length v10, v0

    if-ge v3, v10, :cond_7

    add-int/lit8 v10, v3, 0x1

    if-gez v9, :cond_3

    move v9, v4

    goto :goto_3

    :cond_3
    if-le v9, v12, :cond_4

    move v9, v12

    :cond_4
    :goto_3
    int-to-byte v9, v9

    .line 70
    aput-byte v9, v0, v3

    add-int/lit8 v3, v10, 0x1

    if-gez v14, :cond_5

    move v12, v4

    goto :goto_4

    :cond_5
    if-le v14, v12, :cond_6

    goto :goto_4

    :cond_6
    move v12, v14

    :goto_4
    int-to-byte v9, v12

    .line 71
    aput-byte v9, v0, v10

    :cond_7
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_9
    return-void
.end method

.method public static getNV21(IILandroid/graphics/Bitmap;)[B
    .locals 10

    mul-int v0, p0, p1

    .line 30
    new-array v9, v0, [I

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p2

    move-object v2, v9

    move v4, p0

    move v7, p0

    move v8, p1

    .line 32
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    mul-int/lit8 v0, v0, 0x3

    .line 34
    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    .line 35
    invoke-static {v0, v9, p0, p1}, Lcom/android/camera/ui/tabedit/ImageUtils;->encodeYUV420SP([B[III)V

    .line 37
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    return-object v0
.end method

.method public static getVectorBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 4

    .line 16
    invoke-virtual {p0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 17
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    .line 18
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 17
    invoke-static {p1, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 19
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 20
    invoke-virtual {v0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 21
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object p1
.end method
