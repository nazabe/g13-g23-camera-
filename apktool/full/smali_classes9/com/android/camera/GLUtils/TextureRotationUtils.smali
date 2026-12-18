.class public Lcom/android/camera/GLUtils/TextureRotationUtils;
.super Ljava/lang/Object;
.source "TextureRotationUtils.java"


# static fields
.field public static final CoordsPerVertex:I = 0x2

.field public static final CubeVertices:[F

.field public static final Indices:[S

.field private static TAG:Ljava/lang/String; = "MOTOCAM_TextureRotationUtils"

.field public static final TextureVertices:[F

.field public static final TextureVertices_180:[F

.field public static final TextureVertices_270:[F

.field public static final TextureVertices_90:[F

.field public static final TextureVertices_flipx:[F

.field public static final TextureVertices_flipx_flipy:[F

.field public static final TextureVertices_flipy:[F

.field public static final TextureVertices_y:[F

.field public static final VisibleTextureVertices:[F

.field public static final ssTextureVertices:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 14
    fill-array-data v1, :array_0

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->CubeVertices:[F

    new-array v1, v0, [F

    .line 25
    fill-array-data v1, :array_1

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices:[F

    new-array v1, v0, [F

    .line 38
    fill-array-data v1, :array_2

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->ssTextureVertices:[F

    new-array v1, v0, [F

    .line 50
    fill-array-data v1, :array_3

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->VisibleTextureVertices:[F

    new-array v1, v0, [F

    .line 68
    fill-array-data v1, :array_4

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_y:[F

    new-array v1, v0, [F

    .line 76
    fill-array-data v1, :array_5

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_flipx:[F

    new-array v1, v0, [F

    .line 88
    fill-array-data v1, :array_6

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_flipx_flipy:[F

    new-array v1, v0, [F

    .line 106
    fill-array-data v1, :array_7

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_flipy:[F

    new-array v1, v0, [F

    .line 124
    fill-array-data v1, :array_8

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_90:[F

    new-array v1, v0, [F

    .line 131
    fill-array-data v1, :array_9

    sput-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_180:[F

    new-array v0, v0, [F

    .line 138
    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_270:[F

    const/4 v0, 0x6

    new-array v0, v0, [S

    .line 148
    fill-array-data v0, :array_b

    sput-object v0, Lcom/android/camera/GLUtils/TextureRotationUtils;->Indices:[S

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3e23d70a    # 0.16f
        0x3f800000    # 1.0f
        0x3e23d70a    # 0.16f
        0x0
        0x3f547ae1    # 0.83f
        0x3f800000    # 1.0f
        0x3f547ae1    # 0.83f
    .end array-data

    :array_3
    .array-data 4
        0x3dc21ada
        0x3dfa740d
        0x3f55b3ff
        0x3dfa740d
        0x3dc21ada
        0x3f5cbf26
        0x3f55b3ff
        0x3f5cbf26
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_5
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_8
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_9
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_b
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x2s
        0x1s
        0x3s
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calSSTextureVertices(IIII)[F
    .locals 2

    .line 0
    int-to-float p0, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    int-to-float p2, p3

    sub-float p0, p2, p0

    div-float/2addr p0, p1

    div-float p1, p0, p2

    sub-float p0, p2, p0

    div-float/2addr p0, p2

    const/16 p2, 0x8

    new-array p2, p2, [F

    const/4 p3, 0x0

    const/4 v0, 0x0

    aput v0, p2, p3

    const/4 p3, 0x1

    aput p1, p2, p3

    const/4 p3, 0x2

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p2, p3

    const/4 p3, 0x3

    aput p1, p2, p3

    const/4 p1, 0x4

    aput v0, p2, p1

    const/4 p1, 0x5

    aput p0, p2, p1

    const/4 p1, 0x6

    aput v1, p2, p1

    const/4 p1, 0x7

    aput p0, p2, p1

    return-object p2
.end method

.method public static changeTextureVertices(II)[F
    .locals 11

    int-to-float p0, p0

    const/high16 v0, 0x44870000    # 1080.0f

    div-float/2addr p0, v0

    .line 219
    sget-object v0, Lcom/android/camera/GLUtils/TextureRotationUtils;->VisibleTextureVertices:[F

    const/4 v1, 0x2

    aget v2, v0, v1

    const/4 v3, 0x0

    aget v4, v0, v3

    sub-float v5, v2, v4

    mul-float/2addr p0, v5

    int-to-float p1, p1

    const/high16 v5, 0x44b40000    # 1440.0f

    div-float/2addr p1, v5

    const/4 v5, 0x5

    .line 220
    aget v6, v0, v5

    const/4 v7, 0x3

    aget v8, v0, v7

    sub-float v9, v6, v8

    mul-float/2addr p1, v9

    const/16 v9, 0x8

    new-array v9, v9, [F

    sub-float/2addr v4, p0

    aput v4, v9, v3

    const/4 v4, 0x1

    .line 221
    aget v10, v0, v4

    sub-float/2addr v10, p1

    aput v10, v9, v4

    sub-float/2addr v2, p0

    aput v2, v9, v1

    sub-float/2addr v8, p1

    aput v8, v9, v7

    const/4 v2, 0x4

    aget v8, v0, v2

    sub-float/2addr v8, p0

    aput v8, v9, v2

    sub-float/2addr v6, p1

    aput v6, v9, v5

    const/4 v6, 0x6

    aget v8, v0, v6

    sub-float/2addr v8, p0

    aput v8, v9, v6

    const/4 p0, 0x7

    aget v0, v0, p0

    sub-float/2addr v0, p1

    aput v0, v9, p0

    .line 227
    sget-object p1, Lcom/android/camera/GLUtils/TextureRotationUtils;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "rotatedTex "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v9, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, v9, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v9, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v9, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v9, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v9, v5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v9, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, v9, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v9
.end method

.method private static flip(F)F
    .locals 1

    .line 0
    const/4 v0, 0x0

    cmpl-float p0, p0, v0

    if-nez p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_0
    return v0
.end method

.method public static getRotation(Lcom/android/camera/GLUtils/Rotation;ZZ)[F
    .locals 10

    .line 166
    sget-object v0, Lcom/android/camera/GLUtils/TextureRotationUtils$1;->$SwitchMap$com$android$camera$GLUtils$Rotation:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    if-eq p0, v0, :cond_0

    .line 181
    sget-object p0, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices:[F

    goto :goto_0

    .line 176
    :cond_0
    sget-object p0, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_270:[F

    goto :goto_0

    .line 172
    :cond_1
    sget-object p0, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_180:[F

    goto :goto_0

    .line 168
    :cond_2
    sget-object p0, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices_90:[F

    :goto_0
    const/16 v3, 0x8

    const/4 v4, 0x7

    const/4 v5, 0x6

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x0

    if-eqz p1, :cond_3

    new-array p1, v3, [F

    .line 186
    aget v9, p0, v8

    .line 187
    invoke-static {v9}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result v9

    aput v9, p1, v8

    aget v9, p0, v2

    aput v9, p1, v2

    aget v9, p0, v1

    .line 188
    invoke-static {v9}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result v9

    aput v9, p1, v1

    aget v9, p0, v0

    aput v9, p1, v0

    aget v9, p0, v7

    .line 189
    invoke-static {v9}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result v9

    aput v9, p1, v7

    aget v9, p0, v6

    aput v9, p1, v6

    aget v9, p0, v5

    .line 190
    invoke-static {v9}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result v9

    aput v9, p1, v5

    aget p0, p0, v4

    aput p0, p1, v4

    move-object p0, p1

    :cond_3
    if-eqz p2, :cond_4

    new-array p1, v3, [F

    .line 195
    aget p2, p0, v8

    aput p2, p1, v8

    aget p2, p0, v2

    .line 196
    invoke-static {p2}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result p2

    aput p2, p1, v2

    aget p2, p0, v1

    aput p2, p1, v1

    aget p2, p0, v0

    .line 197
    invoke-static {p2}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result p2

    aput p2, p1, v0

    aget p2, p0, v7

    aput p2, p1, v7

    aget p2, p0, v6

    .line 198
    invoke-static {p2}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result p2

    aput p2, p1, v6

    aget p2, p0, v5

    aput p2, p1, v5

    aget p0, p0, v4

    .line 199
    invoke-static {p0}, Lcom/android/camera/GLUtils/TextureRotationUtils;->flip(F)F

    move-result p0

    aput p0, p1, v4

    move-object p0, p1

    :cond_4
    return-object p0
.end method
