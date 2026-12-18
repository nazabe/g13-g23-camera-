.class public Lcom/morphoinc/utils/SensorUtil;
.super Ljava/lang/Object;
.source "SensorUtil.java"


# static fields
.field private static final EPSILON:D = 1.0E-8

.field private static final NS2S:F = 1.0E-9f

.field private static final cmat_000:[F

.field private static final cmat_090:[F

.field private static final cmat_180:[F

.field private static final cmat_270:[F

.field private static final mat1:[F

.field private static final mat2:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x9

    new-array v1, v0, [F

    .line 9
    fill-array-data v1, :array_0

    sput-object v1, Lcom/morphoinc/utils/SensorUtil;->mat1:[F

    new-array v1, v0, [F

    .line 14
    fill-array-data v1, :array_1

    sput-object v1, Lcom/morphoinc/utils/SensorUtil;->mat2:[F

    new-array v1, v0, [F

    .line 20
    fill-array-data v1, :array_2

    sput-object v1, Lcom/morphoinc/utils/SensorUtil;->cmat_000:[F

    new-array v1, v0, [F

    .line 25
    fill-array-data v1, :array_3

    sput-object v1, Lcom/morphoinc/utils/SensorUtil;->cmat_090:[F

    new-array v1, v0, [F

    .line 30
    fill-array-data v1, :array_4

    sput-object v1, Lcom/morphoinc/utils/SensorUtil;->cmat_180:[F

    new-array v0, v0, [F

    .line 35
    fill-array-data v0, :array_5

    sput-object v0, Lcom/morphoinc/utils/SensorUtil;->cmat_270:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAverage([FLjava/util/ArrayList;)Z
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dst_value",
            "src_value_list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F",
            "Ljava/util/ArrayList<",
            "[F>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_3

    .line 91
    :cond_0
    array-length v1, p0

    new-array v1, v1, [D

    .line 94
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 96
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    move v5, v0

    .line 97
    :goto_1
    array-length v6, p0

    if-ge v5, v6, :cond_1

    .line 98
    aget-wide v6, v1, v5

    aget v8, v4, v5

    float-to-double v8, v8

    add-double/2addr v6, v8

    aput-wide v6, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-lez v2, :cond_3

    .line 102
    :goto_2
    array-length p1, p0

    if-ge v0, p1, :cond_3

    .line 103
    aget-wide v3, v1, v0

    int-to-double v5, v2

    div-double/2addr v3, v5

    double-to-float p1, v3

    aput p1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_3
    return v0
.end method

.method public static getDeltaRotationVector([F[FJ)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dst_vector",
            "values",
            "diff_time"
        }
    .end annotation

    long-to-float p2, p2

    const p3, 0x3089705f    # 1.0E-9f

    mul-float/2addr p2, p3

    const/4 p3, 0x0

    .line 45
    aget v0, p1, p3

    const/4 v1, 0x1

    .line 46
    aget v2, p1, v1

    const/4 v3, 0x2

    .line 47
    aget p1, p1, v3

    mul-float v4, v0, v0

    mul-float v5, v2, v2

    add-float/2addr v4, v5

    mul-float v5, p1, p1

    add-float/2addr v4, v5

    float-to-double v4, v4

    .line 49
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-double v5, v4

    const-wide v7, 0x3e45798ee2308c3aL    # 1.0E-8

    cmpl-double v5, v5, v7

    if-lez v5, :cond_0

    div-float/2addr v0, v4

    div-float/2addr v2, v4

    div-float/2addr p1, v4

    :cond_0
    mul-float/2addr v4, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr v4, p2

    float-to-double v4, v4

    .line 57
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float p2, v6

    .line 58
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v0, p2

    .line 60
    aput v0, p0, p3

    mul-float/2addr v2, p2

    .line 61
    aput v2, p0, v1

    mul-float/2addr p2, p1

    .line 62
    aput p2, p0, v3

    const/4 p1, 0x3

    .line 63
    aput v4, p0, p1

    return-void
.end method

.method public static rotateMatrix([F[FI)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "in_mat",
            "out_mat",
            "rotate"
        }
    .end annotation

    .line 67
    sget-object v0, Lcom/morphoinc/utils/SensorUtil;->mat1:[F

    invoke-static {p1, v0, p1}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    .line 68
    sget-object v0, Lcom/morphoinc/utils/SensorUtil;->mat2:[F

    invoke-static {p1, p1, v0}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    if-eqz p2, :cond_3

    const/16 v0, 0x5a

    if-eq p2, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p2, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    sget-object p2, Lcom/morphoinc/utils/SensorUtil;->cmat_270:[F

    invoke-static {p1, p0, p2}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    goto :goto_0

    .line 77
    :cond_1
    sget-object p2, Lcom/morphoinc/utils/SensorUtil;->cmat_180:[F

    invoke-static {p1, p0, p2}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    goto :goto_0

    .line 74
    :cond_2
    sget-object p2, Lcom/morphoinc/utils/SensorUtil;->cmat_090:[F

    invoke-static {p1, p0, p2}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    goto :goto_0

    .line 71
    :cond_3
    sget-object p2, Lcom/morphoinc/utils/SensorUtil;->cmat_000:[F

    invoke-static {p1, p0, p2}, Lcom/morphoinc/utils/Matrix3x3;->multiply([F[F[F)V

    :goto_0
    return-void
.end method
