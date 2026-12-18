.class public final Lcom/android/camera/panorama/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static NV21_Rotate90(Lcom/camera/panorama/YuvObject;)V
    .locals 11

    .line 32
    iget-object v0, p0, Lcom/camera/panorama/YuvObject;->buffer:[B

    array-length v0, v0

    new-array v1, v0, [B

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 35
    :goto_0
    iget v5, p0, Lcom/camera/panorama/YuvObject;->width:I

    if-ge v3, v5, :cond_1

    .line 37
    iget v5, p0, Lcom/camera/panorama/YuvObject;->height:I

    add-int/lit8 v5, v5, -0x1

    :goto_1
    if-ltz v5, :cond_0

    add-int/lit8 v6, v4, 0x1

    .line 39
    iget-object v7, p0, Lcom/camera/panorama/YuvObject;->buffer:[B

    iget v8, p0, Lcom/camera/panorama/YuvObject;->width:I

    mul-int/2addr v8, v5

    add-int/2addr v8, v3

    aget-byte v7, v7, v8

    aput-byte v7, v1, v4

    add-int/lit8 v5, v5, -0x1

    move v4, v6

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 43
    :cond_1
    iget v3, p0, Lcom/camera/panorama/YuvObject;->height:I

    mul-int/2addr v3, v5

    mul-int/lit8 v4, v3, 0x3

    .line 45
    div-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, -0x1

    add-int/lit8 v5, v5, -0x1

    :goto_2
    if-lez v5, :cond_3

    move v6, v2

    .line 48
    :goto_3
    iget v7, p0, Lcom/camera/panorama/YuvObject;->height:I

    div-int/lit8 v7, v7, 0x2

    if-ge v6, v7, :cond_2

    add-int/lit8 v7, v4, -0x1

    .line 50
    iget-object v8, p0, Lcom/camera/panorama/YuvObject;->buffer:[B

    iget v9, p0, Lcom/camera/panorama/YuvObject;->width:I

    mul-int v10, v6, v9

    add-int/2addr v10, v3

    add-int/2addr v10, v5

    aget-byte v10, v8, v10

    aput-byte v10, v1, v4

    add-int/lit8 v4, v7, -0x1

    mul-int/2addr v9, v6

    add-int/2addr v9, v3

    add-int/lit8 v10, v5, -0x1

    add-int/2addr v9, v10

    .line 51
    aget-byte v8, v8, v9

    aput-byte v8, v1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, -0x2

    goto :goto_2

    .line 54
    :cond_3
    iget-object v3, p0, Lcom/camera/panorama/YuvObject;->buffer:[B

    invoke-static {v1, v2, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    iget v0, p0, Lcom/camera/panorama/YuvObject;->height:I

    .line 56
    iget v1, p0, Lcom/camera/panorama/YuvObject;->width:I

    .line 57
    iput v0, p0, Lcom/camera/panorama/YuvObject;->width:I

    .line 58
    iput v1, p0, Lcom/camera/panorama/YuvObject;->height:I

    return-void
.end method

.method public static codeToMessage(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x64

    if-eq p0, v0, :cond_0

    const/16 v0, 0x78

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5176\u4ed6\u5f02\u5e38 code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "\u79fb\u52a8\u901f\u5ea6\u8fc7\u5feb\u5f02\u5e38"

    return-object p0

    :pswitch_1
    const-string p0, "\u53cd\u5411\u79fb\u52a8\u9519\u8bef"

    return-object p0

    :cond_0
    :pswitch_2
    const-string p0, "\u65b9\u5411\u5f02\u5e38"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x6e
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getBitmapFromVectorDrawable(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 4

    .line 18
    invoke-static {}, Landroidx/appcompat/widget/AppCompatDrawableManager;->get()Landroidx/appcompat/widget/AppCompatDrawableManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroidx/appcompat/widget/AppCompatDrawableManager;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 22
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    .line 23
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 22
    invoke-static {p1, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 24
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 25
    invoke-virtual {v0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 26
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object p1
.end method
