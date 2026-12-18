.class public final Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;
.super Lcom/google/zxing/LuminanceSource;
.source "PlanarYUVLuminanceSource.java"


# instance fields
.field private final dataHeight:I

.field private final dataWidth:I

.field private final left:I

.field private final top:I

.field private final yuvData:[B


# direct methods
.method public constructor <init>([BIIIIII)V
    .locals 0

    .line 42
    invoke-direct {p0, p6, p7}, Lcom/google/zxing/LuminanceSource;-><init>(II)V

    .line 44
    iput-object p1, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->yuvData:[B

    .line 45
    iput p2, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    .line 46
    iput p3, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataHeight:I

    .line 47
    iput p4, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->left:I

    .line 48
    iput p5, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->top:I

    return-void
.end method


# virtual methods
.method public getDataHeight()I
    .locals 0

    .line 106
    iget p0, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataHeight:I

    return p0
.end method

.method public getDataWidth()I
    .locals 0

    .line 102
    iget p0, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    return p0
.end method

.method public getMatrix()[B
    .locals 7

    .line 67
    invoke-virtual {p0}, Lcom/google/zxing/LuminanceSource;->getWidth()I

    move-result v0

    .line 68
    invoke-virtual {p0}, Lcom/google/zxing/LuminanceSource;->getHeight()I

    move-result v1

    .line 72
    iget v2, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    if-ne v0, v2, :cond_0

    iget v3, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataHeight:I

    if-ne v1, v3, :cond_0

    .line 73
    iget-object p0, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->yuvData:[B

    return-object p0

    :cond_0
    mul-int v3, v0, v1

    .line 77
    new-array v4, v3, [B

    .line 78
    iget v5, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->top:I

    mul-int/2addr v5, v2

    iget v6, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->left:I

    add-int/2addr v5, v6

    const/4 v6, 0x0

    if-ne v0, v2, :cond_1

    .line 82
    iget-object p0, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->yuvData:[B

    invoke-static {p0, v5, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v4

    .line 87
    :cond_1
    iget-object v2, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->yuvData:[B

    :goto_0
    if-ge v6, v1, :cond_2

    mul-int v3, v6, v0

    .line 90
    invoke-static {v2, v5, v4, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    iget v3, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    add-int/2addr v5, v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    return-object v4
.end method

.method public getRow(I[B)[B
    .locals 2

    if-ltz p1, :cond_2

    .line 53
    invoke-virtual {p0}, Lcom/google/zxing/LuminanceSource;->getHeight()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 56
    invoke-virtual {p0}, Lcom/google/zxing/LuminanceSource;->getWidth()I

    move-result v0

    if-eqz p2, :cond_0

    .line 57
    array-length v1, p2

    if-ge v1, v0, :cond_1

    .line 58
    :cond_0
    new-array p2, v0, [B

    .line 60
    :cond_1
    iget v1, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->top:I

    add-int/2addr p1, v1

    iget v1, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    mul-int/2addr p1, v1

    iget v1, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->left:I

    add-int/2addr p1, v1

    .line 61
    iget-object p0, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->yuvData:[B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2

    .line 54
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Requested row is outside the image: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isCropSupported()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public renderCroppedGreyscaleBitmap()Landroid/graphics/Bitmap;
    .locals 12

    .line 110
    invoke-virtual {p0}, Lcom/google/zxing/LuminanceSource;->getWidth()I

    move-result v6

    .line 111
    invoke-virtual {p0}, Lcom/google/zxing/LuminanceSource;->getHeight()I

    move-result v7

    mul-int v0, v6, v7

    .line 112
    new-array v1, v0, [I

    .line 113
    iget-object v0, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->yuvData:[B

    .line 114
    iget v2, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->top:I

    iget v3, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->left:I

    add-int/2addr v2, v3

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v7, :cond_1

    mul-int v5, v4, v6

    move v8, v3

    :goto_1
    if-ge v8, v6, :cond_0

    add-int v9, v2, v8

    .line 119
    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    add-int v10, v5, v8

    const v11, 0x10101

    mul-int/2addr v9, v11

    const/high16 v11, -0x1000000

    or-int/2addr v9, v11

    .line 120
    aput v9, v1, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 122
    :cond_0
    iget v5, p0, Lcom/android/camera/qrcode/PlanarYUVLuminanceSource;->dataWidth:I

    add-int/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 125
    :cond_1
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v3, v6

    .line 126
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object p0
.end method
