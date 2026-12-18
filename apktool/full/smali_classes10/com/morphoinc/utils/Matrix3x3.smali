.class public Lcom/morphoinc/utils/Matrix3x3;
.super Ljava/lang/Object;
.source "Matrix3x3.java"


# instance fields
.field private mMat:[F

.field private mMatD:[D


# direct methods
.method public constructor <init>(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "set_identity"
        }
    .end annotation

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    new-array v1, v0, [D

    .line 4
    iput-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMatD:[D

    new-array v0, v0, [F

    .line 5
    iput-object v0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    if-eqz p1, :cond_0

    .line 9
    invoke-virtual {p0}, Lcom/morphoinc/utils/Matrix3x3;->setIdentity()V

    :cond_0
    return-void
.end method

.method public constructor <init>([F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "src"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    new-array v1, v0, [D

    .line 4
    iput-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMatD:[D

    new-array v0, v0, [F

    .line 5
    iput-object v0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    .line 14
    array-length p0, v0

    array-length v1, p1

    if-ne p0, v1, :cond_0

    .line 15
    array-length p0, v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-void
.end method

.method public static convMatrix16to9([F[F)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dst",
            "src"
        }
    .end annotation

    .line 110
    array-length v0, p1

    const/16 v1, 0x10

    const/16 v2, 0x9

    if-eq v0, v1, :cond_0

    array-length v0, p0

    if-eq v0, v2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 113
    aget v1, p1, v0

    aput v1, p0, v0

    const/4 v0, 0x1

    .line 114
    aget v1, p1, v0

    aput v1, p0, v0

    const/4 v0, 0x2

    .line 115
    aget v1, p1, v0

    aput v1, p0, v0

    const/4 v0, 0x3

    const/4 v1, 0x4

    .line 116
    aget v3, p1, v1

    aput v3, p0, v0

    const/4 v0, 0x5

    .line 117
    aget v3, p1, v0

    aput v3, p0, v1

    const/4 v1, 0x6

    .line 118
    aget v3, p1, v1

    aput v3, p0, v0

    const/16 v0, 0x8

    .line 119
    aget v3, p1, v0

    aput v3, p0, v1

    const/4 v1, 0x7

    .line 120
    aget v2, p1, v2

    aput v2, p0, v1

    const/16 v1, 0xa

    .line 121
    aget p1, p1, v1

    aput p1, p0, v0

    return-void
.end method

.method public static getAngleDiff([F[F[F)V
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "angle",
            "mat",
            "prev_mat"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 126
    array-length v3, v0

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    array-length v3, v1

    const/16 v5, 0x9

    if-ne v3, v5, :cond_1

    array-length v3, v2

    if-eq v3, v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 129
    aget v5, v2, v3

    const/4 v6, 0x1

    aget v7, v1, v6

    mul-float/2addr v5, v7

    aget v8, v2, v4

    const/4 v9, 0x4

    aget v10, v1, v9

    mul-float/2addr v8, v10

    add-float/2addr v5, v8

    const/4 v8, 0x6

    aget v11, v2, v8

    const/4 v12, 0x7

    aget v13, v1, v12

    mul-float/2addr v11, v13

    add-float/2addr v5, v11

    .line 130
    aget v11, v2, v6

    mul-float/2addr v11, v7

    aget v9, v2, v9

    mul-float/2addr v9, v10

    add-float/2addr v11, v9

    aget v9, v2, v12

    mul-float/2addr v9, v13

    add-float/2addr v11, v9

    const/4 v9, 0x2

    .line 131
    aget v12, v2, v9

    aget v14, v1, v3

    mul-float/2addr v14, v12

    const/4 v15, 0x5

    aget v16, v2, v15

    aget v4, v1, v4

    mul-float v4, v4, v16

    add-float/2addr v14, v4

    const/16 v4, 0x8

    aget v2, v2, v4

    aget v8, v1, v8

    mul-float/2addr v8, v2

    add-float/2addr v14, v8

    mul-float/2addr v7, v12

    mul-float v10, v10, v16

    add-float/2addr v7, v10

    mul-float/2addr v13, v2

    add-float/2addr v7, v13

    .line 133
    aget v8, v1, v9

    mul-float/2addr v12, v8

    aget v8, v1, v15

    mul-float v16, v16, v8

    add-float v12, v12, v16

    aget v1, v1, v4

    mul-float/2addr v2, v1

    add-float/2addr v12, v2

    float-to-double v1, v5

    float-to-double v4, v11

    .line 135
    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, v3

    neg-float v1, v7

    float-to-double v1, v1

    .line 136
    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, v6

    neg-float v1, v14

    float-to-double v1, v1

    float-to-double v3, v12

    .line 137
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, v9

    :cond_1
    :goto_0
    return-void
.end method

.method public static getRotationMatrix([FFFF)V
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "out_mat",
            "x",
            "y",
            "z"
        }
    .end annotation

    move/from16 v0, p1

    float-to-double v0, v0

    .line 84
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 85
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/16 v1, 0x9

    new-array v3, v1, [F

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v3, v4

    const/4 v6, 0x1

    const/4 v7, 0x0

    aput v7, v3, v6

    const/4 v8, 0x2

    aput v7, v3, v8

    const/4 v9, 0x3

    aput v7, v3, v9

    const/4 v10, 0x4

    aput v0, v3, v10

    neg-float v11, v2

    const/4 v12, 0x5

    aput v11, v3, v12

    const/4 v11, 0x6

    aput v7, v3, v11

    const/4 v13, 0x7

    aput v2, v3, v13

    const/16 v2, 0x8

    aput v0, v3, v2

    move/from16 v0, p2

    float-to-double v14, v0

    move-object v0, v3

    .line 91
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 92
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v3, v14

    new-array v14, v1, [F

    aput v3, v14, v4

    aput v7, v14, v6

    aput v2, v14, v8

    aput v7, v14, v9

    aput v5, v14, v10

    aput v7, v14, v12

    neg-float v2, v2

    aput v2, v14, v11

    aput v7, v14, v13

    const/16 v2, 0x8

    aput v3, v14, v2

    move/from16 v2, p3

    float-to-double v2, v2

    move-object/from16 p2, v14

    .line 98
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    .line 99
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    new-array v1, v1, [F

    aput v2, v1, v4

    neg-float v3, v13

    aput v3, v1, v6

    aput v7, v1, v8

    aput v13, v1, v9

    aput v2, v1, v10

    aput v7, v1, v12

    aput v7, v1, v11

    const/4 v2, 0x7

    aput v7, v1, v2

    const/16 v2, 0x8

    aput v5, v1, v2

    move-object/from16 v2, p2

    .line 105
    invoke-static {v2, v2, v0}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    move-object/from16 v0, p0

    .line 106
    invoke-static {v0, v1, v2}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    return-void
.end method

.method public static multiply(Lcom/morphoinc/utils/Matrix3x3;Lcom/morphoinc/utils/Matrix3x3;Lcom/morphoinc/utils/Matrix3x3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_mat",
            "src_mat1",
            "src_mat2"
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/morphoinc/utils/Matrix3x3;->get()[F

    move-result-object p0

    .line 62
    invoke-virtual {p1}, Lcom/morphoinc/utils/Matrix3x3;->get()[F

    move-result-object p1

    .line 63
    invoke-virtual {p2}, Lcom/morphoinc/utils/Matrix3x3;->get()[F

    move-result-object p2

    .line 64
    invoke-static {p0, p1, p2}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    return-void
.end method

.method public static multiply([F[F[F)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_mat",
            "in_m1",
            "in_m2"
        }
    .end annotation

    const/16 v0, 0x9

    new-array v1, v0, [F

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_2

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_1

    const/4 v6, 0x0

    move v7, v2

    :goto_2
    if-ge v7, v4, :cond_0

    mul-int/lit8 v8, v3, 0x3

    add-int/2addr v8, v7

    .line 74
    aget v8, p1, v8

    mul-int/lit8 v9, v7, 0x3

    add-int/2addr v9, v5

    aget v9, p2, v9

    mul-float/2addr v8, v9

    add-float/2addr v6, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_0
    mul-int/lit8 v7, v3, 0x3

    add-int/2addr v7, v5

    .line 76
    aput v6, v1, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 79
    :cond_2
    invoke-static {v1, v2, p0, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method


# virtual methods
.method public copyDoubleArray([D)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dst"
        }
    .end annotation

    const/4 v0, 0x0

    .line 49
    :goto_0
    iget-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 50
    aget v1, v1, v0

    float-to-double v1, v1

    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get()[F
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    return-object p0
.end method

.method public print(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tag"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "{ %6.3f, %6.3f, %6.3f  "

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/morphoinc/utils/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object v0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v2, 0x4

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v3, 0x5

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "  %6.3f, %6.3f, %6.3f  "

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/morphoinc/utils/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v1, 0x6

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v2, 0x7

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object p0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/16 v2, 0x8

    aget p0, p0, v2

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "  %6.3f, %6.3f, %6.3f }"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/morphoinc/utils/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public set([F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "src"
        }
    .end annotation

    .line 32
    array-length v0, p1

    iget-object p0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    array-length v1, p0

    if-ne v0, v1, :cond_0

    .line 33
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p1, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-void
.end method

.method public setIdentity()V
    .locals 3

    .line 20
    iget-object p0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p0, v0

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 21
    aput v2, p0, v0

    const/4 v0, 0x2

    .line 22
    aput v2, p0, v0

    const/4 v0, 0x3

    .line 23
    aput v2, p0, v0

    const/4 v0, 0x4

    .line 24
    aput v1, p0, v0

    const/4 v0, 0x5

    .line 25
    aput v2, p0, v0

    const/4 v0, 0x6

    .line 26
    aput v2, p0, v0

    const/4 v0, 0x7

    .line 27
    aput v2, p0, v0

    const/16 v0, 0x8

    .line 28
    aput v1, p0, v0

    return-void
.end method

.method public toDoubleArray()[D
    .locals 5

    const/4 v0, 0x0

    .line 42
    :goto_0
    iget-object v1, p0, Lcom/morphoinc/utils/Matrix3x3;->mMat:[F

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 43
    iget-object v2, p0, Lcom/morphoinc/utils/Matrix3x3;->mMatD:[D

    aget v1, v1, v0

    float-to-double v3, v1

    aput-wide v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 45
    :cond_0
    iget-object p0, p0, Lcom/morphoinc/utils/Matrix3x3;->mMatD:[D

    return-object p0
.end method
