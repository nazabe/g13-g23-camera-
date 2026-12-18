.class public Lcom/android/camera/ImageUtils;
.super Ljava/lang/Object;
.source "ImageUtils.java"


# static fields
.field public static final TRANSPARENT_UV:B = -0x80t

.field public static final TRANSPARENT_Y:B = 0x10t


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addWaterMarkNV21([BIIII[BIIZ)V
    .locals 16

    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    .line 87
    array-length v0, v7

    mul-int v1, v8, v9

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    move-object/from16 v0, p5

    .line 90
    array-length v1, v0

    mul-int v2, p6, p7

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x2

    if-eq v1, v2, :cond_1

    return-void

    :cond_1
    add-int v1, p6, p3

    if-le v1, v8, :cond_2

    sub-int v1, v8, p3

    goto :goto_0

    :cond_2
    move/from16 v1, p6

    :goto_0
    add-int v2, p7, p4

    if-le v2, v9, :cond_3

    sub-int v2, v9, p4

    goto :goto_1

    :cond_3
    move/from16 v2, p7

    :goto_1
    and-int/lit8 v10, p3, -0x2

    and-int/lit8 v11, p4, -0x2

    and-int/lit8 v12, v1, -0x2

    and-int/lit8 v13, v2, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p5

    move/from16 v1, p6

    move/from16 v2, p7

    move v3, v12

    move v4, v13

    .line 110
    invoke-static/range {v0 .. v6}, Lcom/android/camera/ImageUtils;->cropNV21([BIIIIII)[B

    move-result-object v14

    if-nez v14, :cond_4

    return-void

    :cond_4
    const/4 v15, 0x0

    if-eqz p8, :cond_b

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move v3, v12

    move v4, v13

    move v5, v10

    move v6, v11

    .line 117
    invoke-static/range {v0 .. v6}, Lcom/android/camera/ImageUtils;->cropNV21([BIIIIII)[B

    move-result-object v0

    if-nez v0, :cond_5

    return-void

    :cond_5
    mul-int v1, v12, v13

    mul-int/lit8 v2, v1, 0x3

    .line 121
    div-int/lit8 v2, v2, 0x2

    .line 123
    array-length v3, v0

    if-ne v3, v2, :cond_a

    array-length v3, v14

    if-eq v3, v2, :cond_6

    goto :goto_4

    :cond_6
    move v3, v15

    :goto_2
    if-ge v3, v2, :cond_9

    if-ge v3, v1, :cond_7

    .line 131
    aget-byte v4, v14, v3

    const/16 v5, 0x10

    if-eq v4, v5, :cond_8

    .line 132
    aput-byte v4, v0, v3

    goto :goto_3

    .line 136
    :cond_7
    aget-byte v4, v14, v3

    const/16 v5, -0x80

    if-eq v4, v5, :cond_8

    .line 137
    aput-byte v4, v0, v3

    :cond_8
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_9
    move-object v14, v0

    goto :goto_5

    :cond_a
    :goto_4
    return-void

    :cond_b
    :goto_5
    if-ge v15, v13, :cond_c

    mul-int v0, v15, v12

    add-int v1, v11, v15

    mul-int/2addr v1, v8

    add-int/2addr v1, v10

    .line 146
    invoke-static {v14, v0, v7, v1, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_5

    :cond_c
    mul-int v0, v12, v13

    .line 150
    div-int/lit8 v0, v0, 0x2

    div-int/2addr v0, v12

    add-int/2addr v0, v13

    .line 152
    div-int/lit8 v11, v11, 0x2

    add-int v1, v9, v11

    move v2, v13

    :goto_6
    if-ge v2, v0, :cond_d

    mul-int v3, v2, v12

    sub-int v4, v2, v13

    add-int/2addr v4, v1

    mul-int/2addr v4, v8

    add-int/2addr v4, v10

    .line 154
    invoke-static {v14, v3, v7, v4, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_d
    return-void
.end method

.method private static argbToNv21([III)[B
    .locals 17

    move/from16 v0, p1

    move/from16 v1, p2

    mul-int v2, v0, v1

    mul-int/lit8 v3, v2, 0x3

    .line 40
    div-int/lit8 v3, v3, 0x2

    new-array v4, v3, [B

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    move v8, v7

    :goto_0
    if-ge v6, v1, :cond_8

    move v9, v5

    :goto_1
    if-ge v9, v0, :cond_7

    .line 43
    aget v10, p0, v8

    const/high16 v11, 0xff0000

    and-int/2addr v11, v10

    shr-int/lit8 v11, v11, 0x10

    const v12, 0xff00

    and-int/2addr v12, v10

    shr-int/lit8 v12, v12, 0x8

    const/16 v13, 0xff

    and-int/2addr v10, v13

    mul-int/lit8 v14, v11, 0x42

    mul-int/lit16 v15, v12, 0x81

    add-int/2addr v14, v15

    mul-int/lit8 v15, v10, 0x19

    add-int/2addr v14, v15

    add-int/lit16 v14, v14, 0x80

    shr-int/lit8 v14, v14, 0x8

    add-int/lit8 v14, v14, 0x10

    mul-int/lit8 v15, v11, -0x26

    mul-int/lit8 v16, v12, 0x4a

    sub-int v15, v15, v16

    mul-int/lit8 v16, v10, 0x70

    add-int v15, v15, v16

    add-int/lit16 v15, v15, 0x80

    shr-int/lit8 v15, v15, 0x8

    add-int/lit16 v15, v15, 0x80

    mul-int/lit8 v11, v11, 0x70

    mul-int/lit8 v12, v12, 0x5e

    sub-int/2addr v11, v12

    mul-int/lit8 v10, v10, 0x12

    sub-int/2addr v11, v10

    add-int/lit16 v11, v11, 0x80

    shr-int/lit8 v10, v11, 0x8

    add-int/lit16 v10, v10, 0x80

    add-int/lit8 v11, v7, 0x1

    if-gez v14, :cond_0

    move v14, v5

    goto :goto_2

    :cond_0
    if-le v14, v13, :cond_1

    move v14, v13

    :cond_1
    :goto_2
    int-to-byte v12, v14

    .line 49
    aput-byte v12, v4, v7

    .line 50
    rem-int/lit8 v7, v6, 0x2

    if-nez v7, :cond_6

    rem-int/lit8 v7, v8, 0x2

    if-nez v7, :cond_6

    add-int/lit8 v7, v3, -0x2

    if-ge v2, v7, :cond_6

    add-int/lit8 v7, v2, 0x1

    if-gez v10, :cond_2

    move v10, v5

    goto :goto_3

    :cond_2
    if-le v10, v13, :cond_3

    move v10, v13

    :cond_3
    :goto_3
    int-to-byte v10, v10

    .line 51
    aput-byte v10, v4, v2

    add-int/lit8 v2, v7, 0x1

    if-gez v15, :cond_4

    move v13, v5

    goto :goto_4

    :cond_4
    if-le v15, v13, :cond_5

    goto :goto_4

    :cond_5
    move v13, v15

    :goto_4
    int-to-byte v10, v13

    .line 52
    aput-byte v10, v4, v7

    :cond_6
    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v9, v9, 0x1

    move v7, v11

    goto :goto_1

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_8
    return-object v4
.end method

.method public static bitmapToNv21(Landroid/graphics/Bitmap;II)[B
    .locals 9

    if-eqz p0, :cond_0

    .line 18
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lt v0, p1, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lt v0, p2, :cond_0

    mul-int v0, p1, p2

    .line 19
    new-array v0, v0, [I

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, v0

    move v4, p1

    move v7, p1

    move v8, p2

    .line 20
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 21
    invoke-static {v0, p1, p2}, Lcom/android/camera/ImageUtils;->argbToNv21([III)[B

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static cropNV21([BIIIIII)[B
    .locals 5

    .line 176
    array-length v0, p0

    mul-int v1, p1, p2

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    :cond_0
    add-int v0, p3, p5

    if-gt v0, p1, :cond_5

    add-int v0, p4, p6

    if-le v0, p2, :cond_1

    goto :goto_2

    :cond_1
    if-ne p3, p1, :cond_2

    if-ne p4, p2, :cond_2

    if-nez p5, :cond_2

    if-nez p6, :cond_2

    return-object p0

    :cond_2
    and-int/lit8 p3, p3, -0x2

    and-int/lit8 p4, p4, -0x2

    and-int/lit8 p5, p5, -0x2

    and-int/lit8 p6, p6, -0x2

    mul-int v0, p3, p4

    mul-int/lit8 v0, v0, 0x3

    .line 190
    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    add-int v1, p6, p4

    move v2, p6

    :goto_0
    if-ge v2, v1, :cond_3

    mul-int v3, v2, p1

    add-int/2addr v3, p5

    sub-int v4, v2, p6

    mul-int/2addr v4, p3

    .line 194
    invoke-static {p0, v3, v0, v4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 197
    :cond_3
    div-int/lit8 p6, p6, 0x2

    add-int/2addr p6, p2

    .line 198
    div-int/lit8 v1, v1, 0x2

    add-int/2addr p2, v1

    move v1, p6

    :goto_1
    if-ge v1, p2, :cond_4

    mul-int v2, v1, p1

    add-int/2addr v2, p5

    sub-int v3, v1, p6

    add-int/2addr v3, p4

    mul-int/2addr v3, p3

    .line 200
    invoke-static {p0, v2, v0, v3, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-object v0

    :cond_5
    :goto_2
    return-object v2
.end method

.method public static rotateYUVDegree180([BII)[B
    .locals 4

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_2

    :cond_0
    mul-int/2addr p1, p2

    mul-int/lit8 p2, p1, 0x3

    .line 242
    div-int/lit8 p2, p2, 0x2

    new-array v0, p2, [B

    add-int/lit8 v1, p1, -0x1

    const/4 v2, 0x0

    :goto_0
    if-ltz v1, :cond_1

    .line 246
    aget-byte v3, p0, v1

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p2, p2, -0x1

    :goto_1
    if-lt p2, p1, :cond_2

    add-int/lit8 v1, v2, 0x1

    add-int/lit8 v3, p2, -0x1

    .line 253
    aget-byte v3, p0, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v1, 0x1

    .line 254
    aget-byte v3, p0, p2

    aput-byte v3, v0, v1

    add-int/lit8 p2, p2, -0x2

    goto :goto_1

    :cond_2
    return-object v0

    :cond_3
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rotateYUVDegree270([BII)[B
    .locals 8

    mul-int v0, p1, p2

    mul-int/lit8 v1, v0, 0x3

    .line 260
    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    add-int/lit8 v2, p1, -0x1

    const/4 v3, 0x0

    move v4, v2

    move v5, v3

    :goto_0
    if-ltz v4, :cond_1

    move v6, v3

    :goto_1
    if-ge v6, p2, :cond_0

    mul-int v7, v6, p1

    add-int/2addr v7, v4

    .line 265
    aget-byte v7, p0, v7

    aput-byte v7, v1, v5

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_1
    move v4, v0

    :goto_2
    if-lez v2, :cond_3

    move v5, v3

    .line 271
    :goto_3
    div-int/lit8 v6, p2, 0x2

    if-ge v5, v6, :cond_2

    mul-int v6, v5, p1

    add-int/2addr v6, v0

    add-int/lit8 v7, v2, -0x1

    add-int/2addr v7, v6

    .line 272
    aget-byte v7, p0, v7

    aput-byte v7, v1, v4

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v6, v2

    .line 274
    aget-byte v6, p0, v6

    aput-byte v6, v1, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, -0x2

    goto :goto_2

    :cond_3
    return-object v1
.end method

.method public static rotateYUVDegree90([BII)[B
    .locals 8

    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto :goto_4

    :cond_0
    mul-int v0, p1, p2

    mul-int/lit8 v1, v0, 0x3

    .line 214
    div-int/lit8 v1, v1, 0x2

    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, p1, :cond_2

    add-int/lit8 v6, p2, -0x1

    :goto_1
    if-ltz v6, :cond_1

    mul-int v7, v6, p1

    add-int/2addr v7, v4

    .line 219
    aget-byte v7, p0, v7

    aput-byte v7, v2, v5

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v4, p1, -0x1

    :goto_2
    if-lez v4, :cond_4

    move v5, v3

    .line 226
    :goto_3
    div-int/lit8 v6, p2, 0x2

    if-ge v5, v6, :cond_3

    mul-int v6, v5, p1

    add-int/2addr v6, v0

    add-int v7, v6, v4

    .line 227
    aget-byte v7, p0, v7

    aput-byte v7, v2, v1

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v7, v4, -0x1

    add-int/2addr v6, v7

    .line 229
    aget-byte v6, p0, v6

    aput-byte v6, v2, v1

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v4, v4, -0x2

    goto :goto_2

    :cond_4
    return-object v2

    :cond_5
    :goto_4
    const/4 p0, 0x0

    return-object p0
.end method
