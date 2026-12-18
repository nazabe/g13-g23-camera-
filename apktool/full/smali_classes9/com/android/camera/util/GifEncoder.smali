.class public Lcom/android/camera/util/GifEncoder;
.super Ljava/lang/Object;
.source "GifEncoder.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_GifEncoder"


# instance fields
.field protected closeStream:Z

.field protected colorDepth:I

.field protected colorTab:[B

.field protected delay:I

.field protected dispose:I

.field protected firstFrame:Z

.field protected height:I

.field protected image:Landroid/graphics/Bitmap;

.field protected indexedPixels:[B

.field protected out:Ljava/io/OutputStream;

.field protected palSize:I

.field protected pixels:[B

.field protected repeat:I

.field protected sample:I

.field protected sizeSet:Z

.field protected started:Z

.field protected transIndex:I

.field protected transparent:I

.field protected usedEntry:[Z

.field protected width:I

.field protected x:I

.field protected y:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/android/camera/util/GifEncoder;->x:I

    .line 21
    iput v0, p0, Lcom/android/camera/util/GifEncoder;->y:I

    const/4 v1, -0x1

    .line 22
    iput v1, p0, Lcom/android/camera/util/GifEncoder;->transparent:I

    .line 24
    iput v0, p0, Lcom/android/camera/util/GifEncoder;->repeat:I

    const/16 v1, 0xa

    .line 25
    iput v1, p0, Lcom/android/camera/util/GifEncoder;->delay:I

    .line 26
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->started:Z

    const/16 v2, 0x100

    new-array v2, v2, [Z

    .line 33
    iput-object v2, p0, Lcom/android/camera/util/GifEncoder;->usedEntry:[Z

    const/4 v2, 0x7

    .line 34
    iput v2, p0, Lcom/android/camera/util/GifEncoder;->palSize:I

    .line 35
    iput v0, p0, Lcom/android/camera/util/GifEncoder;->dispose:I

    .line 36
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->closeStream:Z

    const/4 v2, 0x1

    .line 37
    iput-boolean v2, p0, Lcom/android/camera/util/GifEncoder;->firstFrame:Z

    .line 38
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->sizeSet:Z

    .line 39
    iput v1, p0, Lcom/android/camera/util/GifEncoder;->sample:I

    return-void
.end method


# virtual methods
.method public addFrame(Landroid/graphics/Bitmap;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 107
    iget-boolean v1, p0, Lcom/android/camera/util/GifEncoder;->started:Z

    if-nez v1, :cond_0

    goto :goto_1

    .line 110
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 113
    :try_start_0
    iget-boolean v3, p0, Lcom/android/camera/util/GifEncoder;->sizeSet:Z

    if-nez v3, :cond_1

    .line 115
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lcom/android/camera/util/GifEncoder;->setSize(II)V

    .line 117
    :cond_1
    iput-object p1, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    .line 118
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->getImagePixels()V

    .line 119
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->analyzePixels()V

    .line 120
    iget-boolean p1, p0, Lcom/android/camera/util/GifEncoder;->firstFrame:Z

    if-eqz p1, :cond_2

    .line 121
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writeLSD()V

    .line 122
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writePalette()V

    .line 123
    iget p1, p0, Lcom/android/camera/util/GifEncoder;->repeat:I

    if-ltz p1, :cond_2

    .line 125
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writeNetscapeExt()V

    .line 128
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writeGraphicCtrlExt()V

    .line 129
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writeImageDesc()V

    .line 130
    iget-boolean p1, p0, Lcom/android/camera/util/GifEncoder;->firstFrame:Z

    if-nez p1, :cond_3

    .line 131
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writePalette()V

    .line 133
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/util/GifEncoder;->writePixels()V

    .line 134
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->firstFrame:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 138
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 141
    :catch_1
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "addFrame end ok = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", cost "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_GifEncoder"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    return v0
.end method

.method protected analyzePixels()V
    .locals 8

    .line 267
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->pixels:[B

    array-length v1, v0

    .line 268
    div-int/lit8 v2, v1, 0x3

    .line 269
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/camera/util/GifEncoder;->indexedPixels:[B

    .line 270
    new-instance v3, Lcom/android/camera/util/NeuQuant;

    iget v4, p0, Lcom/android/camera/util/GifEncoder;->sample:I

    invoke-direct {v3, v0, v1, v4}, Lcom/android/camera/util/NeuQuant;-><init>([BII)V

    .line 272
    invoke-virtual {v3}, Lcom/android/camera/util/NeuQuant;->process()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    const/4 v0, 0x0

    move v1, v0

    .line 274
    :goto_0
    iget-object v4, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    array-length v5, v4

    if-ge v1, v5, :cond_0

    .line 275
    aget-byte v5, v4, v1

    add-int/lit8 v6, v1, 0x2

    .line 276
    aget-byte v7, v4, v6

    aput-byte v7, v4, v1

    .line 277
    aput-byte v5, v4, v6

    .line 278
    iget-object v4, p0, Lcom/android/camera/util/GifEncoder;->usedEntry:[Z

    div-int/lit8 v5, v1, 0x3

    aput-boolean v0, v4, v5

    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_1
    if-ge v0, v2, :cond_1

    .line 283
    iget-object v4, p0, Lcom/android/camera/util/GifEncoder;->pixels:[B

    add-int/lit8 v5, v1, 0x1

    aget-byte v1, v4, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v6, v5, 0x1

    aget-byte v5, v4, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v7, v6, 0x1

    aget-byte v4, v4, v6

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v1, v5, v4}, Lcom/android/camera/util/NeuQuant;->map(III)I

    move-result v1

    .line 284
    iget-object v4, p0, Lcom/android/camera/util/GifEncoder;->usedEntry:[Z

    const/4 v5, 0x1

    aput-boolean v5, v4, v1

    .line 285
    iget-object v4, p0, Lcom/android/camera/util/GifEncoder;->indexedPixels:[B

    int-to-byte v1, v1

    aput-byte v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    move v1, v7

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 287
    iput-object v0, p0, Lcom/android/camera/util/GifEncoder;->pixels:[B

    const/16 v0, 0x8

    .line 288
    iput v0, p0, Lcom/android/camera/util/GifEncoder;->colorDepth:I

    const/4 v0, 0x7

    .line 289
    iput v0, p0, Lcom/android/camera/util/GifEncoder;->palSize:I

    .line 291
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->transparent:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 292
    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->findClosest(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/util/GifEncoder;->transIndex:I

    :cond_2
    return-void
.end method

.method protected findClosest(I)I
    .locals 9

    .line 301
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x0

    shr-int/2addr p1, v3

    and-int/lit16 p1, p1, 0xff

    .line 308
    array-length v0, v0

    const/high16 v4, 0x1000000

    move v5, v4

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_2

    .line 310
    iget-object v6, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    add-int/lit8 v7, v3, 0x1

    aget-byte v3, v6, v3

    and-int/lit16 v3, v3, 0xff

    sub-int v3, v1, v3

    add-int/lit8 v8, v7, 0x1

    .line 311
    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    sub-int v7, v2, v7

    .line 312
    aget-byte v6, v6, v8

    and-int/lit16 v6, v6, 0xff

    sub-int v6, p1, v6

    mul-int/2addr v3, v3

    mul-int/2addr v7, v7

    add-int/2addr v3, v7

    mul-int/2addr v6, v6

    add-int/2addr v3, v6

    .line 314
    div-int/lit8 v6, v8, 0x3

    .line 315
    iget-object v7, p0, Lcom/android/camera/util/GifEncoder;->usedEntry:[Z

    aget-boolean v7, v7, v6

    if-eqz v7, :cond_1

    if-ge v3, v5, :cond_1

    move v5, v3

    move v4, v6

    :cond_1
    add-int/lit8 v3, v8, 0x1

    goto :goto_0

    :cond_2
    return v4
.end method

.method public finish()Z
    .locals 4

    .line 151
    iget-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->started:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 154
    :cond_0
    iput-boolean v1, p0, Lcom/android/camera/util/GifEncoder;->started:Z

    const/4 v0, 0x1

    .line 156
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    .line 157
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 158
    iget-boolean v2, p0, Lcom/android/camera/util/GifEncoder;->closeStream:Z

    if-eqz v2, :cond_1

    .line 159
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    move v2, v0

    goto :goto_0

    :catch_0
    move v2, v1

    .line 166
    :goto_0
    iput v1, p0, Lcom/android/camera/util/GifEncoder;->transIndex:I

    const/4 v3, 0x0

    .line 167
    iput-object v3, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    .line 168
    iput-object v3, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    .line 169
    iput-object v3, p0, Lcom/android/camera/util/GifEncoder;->pixels:[B

    .line 170
    iput-object v3, p0, Lcom/android/camera/util/GifEncoder;->indexedPixels:[B

    .line 171
    iput-object v3, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    .line 172
    iput-boolean v1, p0, Lcom/android/camera/util/GifEncoder;->closeStream:Z

    .line 173
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->firstFrame:Z

    return v2
.end method

.method protected getImageData(Landroid/graphics/Bitmap;)[I
    .locals 8

    .line 353
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    .line 354
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int p0, v6, v7

    .line 356
    new-array p0, p0, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p0

    move v3, v6

    .line 357
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    return-object p0
.end method

.method protected getImagePixels()V
    .locals 7

    .line 328
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 329
    iget-object v1, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 330
    iget v2, p0, Lcom/android/camera/util/GifEncoder;->width:I

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/android/camera/util/GifEncoder;->height:I

    if-eq v1, v0, :cond_2

    .line 332
    :cond_0
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->height:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 333
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 334
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 335
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 340
    :cond_1
    iput-object v0, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    .line 342
    :cond_2
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->getImageData(Landroid/graphics/Bitmap;)[I

    move-result-object v0

    .line 343
    array-length v1, v0

    mul-int/lit8 v1, v1, 0x3

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/camera/util/GifEncoder;->pixels:[B

    const/4 v1, 0x0

    .line 344
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    .line 345
    aget v2, v0, v1

    mul-int/lit8 v3, v1, 0x3

    .line 347
    iget-object v4, p0, Lcom/android/camera/util/GifEncoder;->pixels:[B

    add-int/lit8 v5, v3, 0x1

    shr-int/lit8 v6, v2, 0x0

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v4, v3

    add-int/lit8 v3, v5, 0x1

    shr-int/lit8 v6, v2, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    .line 348
    aput-byte v6, v4, v5

    shr-int/lit8 v2, v2, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    .line 349
    aput-byte v2, v4, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public setDelay(I)V
    .locals 0

    .line 49
    div-int/lit8 p1, p1, 0xa

    iput p1, p0, Lcom/android/camera/util/GifEncoder;->delay:I

    return-void
.end method

.method public setDispose(I)V
    .locals 0

    if-ltz p1, :cond_0

    .line 62
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->dispose:I

    :cond_0
    return-void
.end method

.method public setFrameRate(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr v0, p1

    float-to-int p1, v0

    .line 187
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->delay:I

    :cond_0
    return-void
.end method

.method public setPosition(II)V
    .locals 0

    .line 237
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->x:I

    .line 238
    iput p2, p0, Lcom/android/camera/util/GifEncoder;->y:I

    return-void
.end method

.method public setQuality(I)V
    .locals 1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    move p1, v0

    .line 205
    :cond_0
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->sample:I

    return-void
.end method

.method public setRepeat(I)V
    .locals 0

    if-ltz p1, :cond_0

    .line 77
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->repeat:I

    :cond_0
    return-void
.end method

.method public setSize(II)V
    .locals 1

    .line 218
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->width:I

    .line 219
    iput p2, p0, Lcom/android/camera/util/GifEncoder;->height:I

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    const/16 p1, 0x140

    .line 221
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->width:I

    :cond_0
    if-ge p2, v0, :cond_1

    const/16 p1, 0xf0

    .line 223
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->height:I

    .line 224
    :cond_1
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->sizeSet:Z

    return-void
.end method

.method public setTransparent(I)V
    .locals 0

    .line 92
    iput p1, p0, Lcom/android/camera/util/GifEncoder;->transparent:I

    return-void
.end method

.method public start(Ljava/io/OutputStream;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 253
    :cond_0
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->closeStream:Z

    .line 254
    iput-object p1, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    :try_start_0
    const-string p1, "GIF89a"

    .line 256
    invoke-virtual {p0, p1}, Lcom/android/camera/util/GifEncoder;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    .line 260
    :catch_0
    iput-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->started:Z

    return v0
.end method

.method protected writeGraphicCtrlExt()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 366
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0xf9

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 367
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 369
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->transparent:I

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v3

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    move v1, v2

    .line 376
    :goto_0
    iget v4, p0, Lcom/android/camera/util/GifEncoder;->dispose:I

    if-ltz v4, :cond_1

    and-int/lit8 v1, v4, 0x7

    :cond_1
    shl-int/2addr v1, v2

    .line 382
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    or-int/2addr v1, v3

    or-int/2addr v1, v3

    or-int/2addr v0, v1

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 387
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->delay:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 388
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lcom/android/camera/util/GifEncoder;->transIndex:I

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 389
    iget-object p0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeImageDesc()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 397
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->x:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 398
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->y:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 399
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->width:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 400
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->height:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 402
    iget-boolean v0, p0, Lcom/android/camera/util/GifEncoder;->firstFrame:Z

    if-eqz v0, :cond_0

    .line 404
    iget-object p0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    iget p0, p0, Lcom/android/camera/util/GifEncoder;->palSize:I

    or-int/lit16 p0, p0, 0x80

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write(I)V

    :goto_0
    return-void
.end method

.method protected writeLSD()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 420
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->width:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 421
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->height:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 423
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lcom/android/camera/util/GifEncoder;->palSize:I

    or-int/lit16 v1, v1, 0xf0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 428
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 429
    iget-object p0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeNetscapeExt()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 436
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 437
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 438
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    const-string v0, "NETSCAPE2.0"

    .line 439
    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeString(Ljava/lang/String;)V

    .line 440
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 441
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 442
    iget v0, p0, Lcom/android/camera/util/GifEncoder;->repeat:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/GifEncoder;->writeShort(I)V

    .line 443
    iget-object p0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writePalette()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 450
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 451
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->colorTab:[B

    array-length v0, v0

    rsub-int v0, v0, 0x300

    move v1, v3

    :goto_0
    if-ge v1, v0, :cond_0

    .line 453
    iget-object v2, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected writePixels()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 461
    new-instance v0, Lcom/android/camera/util/LZWEncoder;

    iget v1, p0, Lcom/android/camera/util/GifEncoder;->width:I

    iget v2, p0, Lcom/android/camera/util/GifEncoder;->height:I

    iget-object v3, p0, Lcom/android/camera/util/GifEncoder;->indexedPixels:[B

    iget v4, p0, Lcom/android/camera/util/GifEncoder;->colorDepth:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/camera/util/LZWEncoder;-><init>(II[BI)V

    .line 462
    iget-object p0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p0}, Lcom/android/camera/util/LZWEncoder;->encode(Ljava/io/OutputStream;)V

    return-void
.end method

.method protected writeShort(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 470
    iget-object p0, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeString(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 477
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 478
    iget-object v1, p0, Lcom/android/camera/util/GifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
