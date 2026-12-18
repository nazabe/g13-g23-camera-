.class Lcom/android/camera/exif/ExifOutputStream;
.super Ljava/io/FilterOutputStream;
.source "ExifOutputStream.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final EXIF_HEADER:I = 0x45786966

.field private static final MAX_EXIF_SIZE:I = 0xffff

.field private static final STATE_FRAME_HEADER:I = 0x1

.field private static final STATE_JPEG_DATA:I = 0x2

.field private static final STATE_SOI:I = 0x0

.field private static final STREAMBUFFER_SIZE:I = 0x10000

.field private static final TAG:Ljava/lang/String; = "ExifOutputStream"

.field private static final TAG_SIZE:S = 0xcs

.field private static final TIFF_BIG_ENDIAN:S = 0x4d4ds

.field private static final TIFF_HEADER:S = 0x2as

.field private static final TIFF_HEADER_SIZE:S = 0x8s

.field private static final TIFF_LITTLE_ENDIAN:S = 0x4949s


# instance fields
.field private mBuffer:Ljava/nio/ByteBuffer;

.field private mByteToCopy:I

.field private mByteToSkip:I

.field private mExifData:Lcom/android/camera/exif/ExifData;

.field private final mInterface:Lcom/android/camera/exif/ExifInterface;

.field private mSingleByteArray:[B

.field private mSize:I

.field private mState:I


# direct methods
.method protected constructor <init>(Ljava/io/OutputStream;Lcom/android/camera/exif/ExifInterface;)V
    .locals 2

    .line 88
    new-instance v0, Ljava/io/BufferedOutputStream;

    const/high16 v1, 0x10000

    invoke-direct {v0, p1, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p0, v0}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 p1, 0x0

    .line 78
    iput p1, p0, Lcom/android/camera/exif/ExifOutputStream;->mState:I

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 81
    iput-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSingleByteArray:[B

    const/4 v0, 0x4

    .line 82
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 85
    iput p1, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    .line 89
    iput-object p2, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    return-void
.end method

.method private calculateAllOffset()I
    .locals 6

    .line 450
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    const/16 v2, 0x8

    .line 451
    invoke-direct {p0, v0, v2}, Lcom/android/camera/exif/ExifOutputStream;->calculateOffsetOfIfd(Lcom/android/camera/exif/IfdData;I)I

    move-result v2

    .line 452
    sget v3, Lcom/android/camera/exif/ExifInterface;->TAG_EXIF_IFD:I

    invoke-static {v3}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/camera/exif/IfdData;->getTag(S)Lcom/android/camera/exif/ExifTag;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 454
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v3

    .line 455
    invoke-direct {p0, v3, v2}, Lcom/android/camera/exif/ExifOutputStream;->calculateOffsetOfIfd(Lcom/android/camera/exif/IfdData;I)I

    move-result v2

    .line 457
    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 459
    sget v5, Lcom/android/camera/exif/ExifInterface;->TAG_INTEROPERABILITY_IFD:I

    invoke-static {v5}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result v5

    invoke-virtual {v3, v5}, Lcom/android/camera/exif/IfdData;->getTag(S)Lcom/android/camera/exif/ExifTag;

    move-result-object v3

    .line 460
    invoke-virtual {v3, v2}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 461
    invoke-direct {p0, v4, v2}, Lcom/android/camera/exif/ExifOutputStream;->calculateOffsetOfIfd(Lcom/android/camera/exif/IfdData;I)I

    move-result v2

    .line 464
    :cond_0
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 466
    sget v4, Lcom/android/camera/exif/ExifInterface;->TAG_GPS_IFD:I

    invoke-static {v4}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result v4

    invoke-virtual {v0, v4}, Lcom/android/camera/exif/IfdData;->getTag(S)Lcom/android/camera/exif/ExifTag;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 467
    invoke-direct {p0, v3, v2}, Lcom/android/camera/exif/ExifOutputStream;->calculateOffsetOfIfd(Lcom/android/camera/exif/IfdData;I)I

    move-result v2

    .line 470
    :cond_1
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 472
    invoke-virtual {v0, v2}, Lcom/android/camera/exif/IfdData;->setOffsetToNextIfd(I)V

    .line 473
    invoke-direct {p0, v3, v2}, Lcom/android/camera/exif/ExifOutputStream;->calculateOffsetOfIfd(Lcom/android/camera/exif/IfdData;I)I

    move-result v2

    .line 477
    :cond_2
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 478
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {v0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result v0

    invoke-virtual {v3, v0}, Lcom/android/camera/exif/IfdData;->getTag(S)Lcom/android/camera/exif/ExifTag;

    move-result-object v0

    .line 479
    invoke-virtual {v0, v2}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 480
    iget-object p0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    array-length p0, p0

    add-int/2addr v2, p0

    goto :goto_1

    .line 481
    :cond_3
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 482
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifData;->getStripCount()I

    move-result v0

    .line 483
    new-array v0, v0, [J

    .line 484
    :goto_0
    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v4}, Lcom/android/camera/exif/ExifData;->getStripCount()I

    move-result v4

    if-ge v1, v4, :cond_4

    int-to-long v4, v2

    .line 485
    aput-wide v4, v0, v1

    .line 486
    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v4, v1}, Lcom/android/camera/exif/ExifData;->getStrip(I)[B

    move-result-object v4

    array-length v4, v4

    add-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 488
    :cond_4
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_OFFSETS:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v3, p0}, Lcom/android/camera/exif/IfdData;->getTag(S)Lcom/android/camera/exif/ExifTag;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifTag;->setValue([J)Z

    :cond_5
    :goto_1
    return v2
.end method

.method private calculateOffsetOfIfd(Lcom/android/camera/exif/IfdData;I)I
    .locals 4

    .line 324
    invoke-virtual {p1}, Lcom/android/camera/exif/IfdData;->getTagCount()I

    move-result p0

    mul-int/lit8 p0, p0, 0xc

    add-int/lit8 p0, p0, 0x2

    const/4 v0, 0x4

    add-int/2addr p0, v0

    add-int/2addr p2, p0

    .line 325
    invoke-virtual {p1}, Lcom/android/camera/exif/IfdData;->getAllTags()[Lcom/android/camera/exif/ExifTag;

    move-result-object p0

    .line 326
    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    aget-object v2, p0, v1

    .line 327
    invoke-virtual {v2}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v3

    if-le v3, v0, :cond_0

    .line 328
    invoke-virtual {v2, p2}, Lcom/android/camera/exif/ExifTag;->setOffset(I)V

    .line 329
    invoke-virtual {v2}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v2

    add-int/2addr p2, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method

.method private createRequiredIfdAndTag()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    if-nez v0, :cond_0

    .line 339
    new-instance v0, Lcom/android/camera/exif/IfdData;

    invoke-direct {v0, v1}, Lcom/android/camera/exif/IfdData;-><init>(I)V

    .line 340
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v2, v0}, Lcom/android/camera/exif/ExifData;->addIfdData(Lcom/android/camera/exif/IfdData;)V

    .line 342
    :cond_0
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v3, Lcom/android/camera/exif/ExifInterface;->TAG_EXIF_IFD:I

    invoke-virtual {v2, v3}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v2

    const-string v4, "No definition for crucial exif tag: "

    if-eqz v2, :cond_10

    .line 347
    invoke-virtual {v0, v2}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 350
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v2

    if-nez v2, :cond_1

    .line 352
    new-instance v2, Lcom/android/camera/exif/IfdData;

    invoke-direct {v2, v3}, Lcom/android/camera/exif/IfdData;-><init>(I)V

    .line 353
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v3, v2}, Lcom/android/camera/exif/ExifData;->addIfdData(Lcom/android/camera/exif/IfdData;)V

    .line 357
    :cond_1
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 359
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v5, Lcom/android/camera/exif/ExifInterface;->TAG_GPS_IFD:I

    invoke-virtual {v3, v5}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 364
    invoke-virtual {v0, v3}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    goto :goto_0

    .line 361
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 368
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 370
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v3, Lcom/android/camera/exif/ExifInterface;->TAG_INTEROPERABILITY_IFD:I

    .line 371
    invoke-virtual {v0, v3}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 376
    invoke-virtual {v2, v0}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    goto :goto_1

    .line 373
    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 379
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    .line 382
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v3}, Lcom/android/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v3

    if-eqz v3, :cond_9

    if-nez v0, :cond_6

    .line 385
    new-instance v0, Lcom/android/camera/exif/IfdData;

    invoke-direct {v0, v2}, Lcom/android/camera/exif/IfdData;-><init>(I)V

    .line 386
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v1, v0}, Lcom/android/camera/exif/ExifData;->addIfdData(Lcom/android/camera/exif/IfdData;)V

    .line 389
    :cond_6
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v2, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT:I

    .line 390
    invoke-virtual {v1, v2}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 396
    invoke-virtual {v0, v1}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 397
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v2, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    .line 398
    invoke-virtual {v1, v2}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 404
    iget-object p0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    array-length p0, p0

    invoke-virtual {v1, p0}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 405
    invoke-virtual {v0, v1}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 408
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_OFFSETS:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    .line 409
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_BYTE_COUNTS:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    goto/16 :goto_3

    .line 400
    :cond_7
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 392
    :cond_8
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 410
    :cond_9
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v3}, Lcom/android/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result v3

    if-eqz v3, :cond_e

    if-nez v0, :cond_a

    .line 412
    new-instance v0, Lcom/android/camera/exif/IfdData;

    invoke-direct {v0, v2}, Lcom/android/camera/exif/IfdData;-><init>(I)V

    .line 413
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v2, v0}, Lcom/android/camera/exif/ExifData;->addIfdData(Lcom/android/camera/exif/IfdData;)V

    .line 415
    :cond_a
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v2}, Lcom/android/camera/exif/ExifData;->getStripCount()I

    move-result v2

    .line 416
    iget-object v3, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v5, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_OFFSETS:I

    invoke-virtual {v3, v5}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 421
    iget-object v5, p0, Lcom/android/camera/exif/ExifOutputStream;->mInterface:Lcom/android/camera/exif/ExifInterface;

    sget v6, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_BYTE_COUNTS:I

    .line 422
    invoke-virtual {v5, v6}, Lcom/android/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/android/camera/exif/ExifTag;

    move-result-object v5

    if-eqz v5, :cond_c

    .line 427
    new-array v2, v2, [J

    .line 428
    :goto_2
    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v4}, Lcom/android/camera/exif/ExifData;->getStripCount()I

    move-result v4

    if-ge v1, v4, :cond_b

    .line 429
    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v4, v1}, Lcom/android/camera/exif/ExifData;->getStrip(I)[B

    move-result-object v4

    array-length v4, v4

    int-to-long v6, v4

    aput-wide v6, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 431
    :cond_b
    invoke-virtual {v5, v2}, Lcom/android/camera/exif/ExifTag;->setValue([J)Z

    .line 432
    invoke-virtual {v0, v3}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 433
    invoke-virtual {v0, v5}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 435
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    .line 436
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    .line 437
    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    .line 436
    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    goto :goto_3

    .line 424
    :cond_c
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 418
    :cond_d
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    if-eqz v0, :cond_f

    .line 440
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_OFFSETS:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    .line 441
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_STRIP_BYTE_COUNTS:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    .line 442
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    .line 443
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    .line 444
    invoke-static {p0}, Lcom/android/camera/exif/ExifInterface;->getTrueTagKey(I)S

    move-result p0

    .line 443
    invoke-virtual {v0, p0}, Lcom/android/camera/exif/IfdData;->removeTag(S)V

    :cond_f
    :goto_3
    return-void

    .line 344
    :cond_10
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private requestByteToBuffer(I[BII)I
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr p1, v0

    if-le p4, p1, :cond_0

    move p4, p1

    .line 111
    :cond_0
    iget-object p0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p2, p3, p4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return p4
.end method

.method private stripNullValueTags(Lcom/android/camera/exif/ExifData;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/exif/ExifData;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 258
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 259
    invoke-virtual {p1}, Lcom/android/camera/exif/ExifData;->getAllTags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/exif/ExifTag;

    .line 260
    invoke-virtual {v1}, Lcom/android/camera/exif/ExifTag;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/android/camera/exif/ExifTag;->getTagId()S

    move-result v2

    invoke-static {v2}, Lcom/android/camera/exif/ExifInterface;->isOffsetTag(S)Z

    move-result v2

    if-nez v2, :cond_0

    .line 261
    invoke-virtual {v1}, Lcom/android/camera/exif/ExifTag;->getTagId()S

    move-result v2

    invoke-virtual {v1}, Lcom/android/camera/exif/ExifTag;->getIfd()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Lcom/android/camera/exif/ExifData;->removeTag(SI)V

    .line 262
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private writeAllTags(Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/android/camera/exif/ExifOutputStream;->writeIfd(Lcom/android/camera/exif/IfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 280
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/android/camera/exif/ExifOutputStream;->writeIfd(Lcom/android/camera/exif/IfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 281
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 283
    invoke-direct {p0, v0, p1}, Lcom/android/camera/exif/ExifOutputStream;->writeIfd(Lcom/android/camera/exif/IfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 287
    invoke-direct {p0, v0, p1}, Lcom/android/camera/exif/ExifOutputStream;->writeIfd(Lcom/android/camera/exif/IfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 289
    :cond_1
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 291
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/android/camera/exif/ExifOutputStream;->writeIfd(Lcom/android/camera/exif/IfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    :cond_2
    return-void
.end method

.method private writeExifData()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-direct {p0, v0}, Lcom/android/camera/exif/ExifOutputStream;->stripNullValueTags(Lcom/android/camera/exif/ExifData;)Ljava/util/ArrayList;

    move-result-object v0

    .line 230
    invoke-direct {p0}, Lcom/android/camera/exif/ExifOutputStream;->createRequiredIfdAndTag()V

    .line 231
    invoke-direct {p0}, Lcom/android/camera/exif/ExifOutputStream;->calculateAllOffset()I

    move-result v1

    const/16 v2, 0x8

    add-int/2addr v1, v2

    const v3, 0xffff

    if-gt v1, v3, :cond_3

    .line 235
    new-instance v3, Lcom/android/camera/exif/OrderedDataOutputStream;

    iget-object v4, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-direct {v3, v4}, Lcom/android/camera/exif/OrderedDataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 236
    sget-object v4, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Lcom/android/camera/exif/OrderedDataOutputStream;->setByteOrder(Ljava/nio/ByteOrder;)Lcom/android/camera/exif/OrderedDataOutputStream;

    const/16 v5, -0x1f

    .line 237
    invoke-virtual {v3, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    int-to-short v1, v1

    .line 238
    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    const v1, 0x45786966

    .line 239
    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    const/4 v1, 0x0

    .line 240
    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 241
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v1}, Lcom/android/camera/exif/ExifData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    if-ne v1, v4, :cond_1

    const/16 v1, 0x4d4d

    .line 242
    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    goto :goto_0

    :cond_1
    const/16 v1, 0x4949

    .line 244
    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 246
    :goto_0
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v1}, Lcom/android/camera/exif/ExifData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->setByteOrder(Ljava/nio/ByteOrder;)Lcom/android/camera/exif/OrderedDataOutputStream;

    const/16 v1, 0x2a

    .line 247
    invoke-virtual {v3, v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 248
    invoke-virtual {v3, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 249
    invoke-direct {p0, v3}, Lcom/android/camera/exif/ExifOutputStream;->writeAllTags(Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 250
    invoke-direct {p0, v3}, Lcom/android/camera/exif/ExifOutputStream;->writeThumbnail(Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 251
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/exif/ExifTag;

    .line 252
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v2, v1}, Lcom/android/camera/exif/ExifData;->addTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    goto :goto_1

    .line 254
    :cond_2
    iget v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    invoke-virtual {v3}, Lcom/android/camera/exif/OrderedDataOutputStream;->size()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    return-void

    .line 233
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Exif header is too large (>64Kb)"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private writeIfd(Lcom/android/camera/exif/IfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    invoke-virtual {p1}, Lcom/android/camera/exif/IfdData;->getAllTags()[Lcom/android/camera/exif/ExifTag;

    move-result-object p0

    .line 298
    array-length v0, p0

    int-to-short v0, v0

    invoke-virtual {p2, v0}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 299
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v0, :cond_2

    aget-object v4, p0, v2

    .line 300
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getTagId()S

    move-result v5

    invoke-virtual {p2, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 301
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getDataType()S

    move-result v5

    invoke-virtual {p2, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 302
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v5

    invoke-virtual {p2, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 306
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v5

    if-le v5, v3, :cond_0

    .line 307
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getOffset()I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    goto :goto_2

    .line 309
    :cond_0
    invoke-static {v4, p2}, Lcom/android/camera/exif/ExifOutputStream;->writeTagValue(Lcom/android/camera/exif/ExifTag;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 310
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v4

    sub-int/2addr v3, v4

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    .line 311
    invoke-virtual {p2, v1}, Ljava/io/FilterOutputStream;->write(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 315
    :cond_2
    invoke-virtual {p1}, Lcom/android/camera/exif/IfdData;->getOffsetToNextIfd()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 316
    array-length p1, p0

    :goto_3
    if-ge v1, p1, :cond_4

    aget-object v0, p0, v1

    .line 317
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v2

    if-le v2, v3, :cond_3

    .line 318
    invoke-static {v0, p2}, Lcom/android/camera/exif/ExifOutputStream;->writeTagValue(Lcom/android/camera/exif/ExifTag;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method static writeTagValue(Lcom/android/camera/exif/ExifTag;Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 496
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getDataType()S

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_3

    .line 515
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 516
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifTag;->getRational(I)Lcom/android/camera/exif/Rational;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeRational(Lcom/android/camera/exif/Rational;)Lcom/android/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 509
    :pswitch_2
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 510
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {p1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 526
    :pswitch_3
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_2
    if-ge v1, v0, :cond_1

    .line 527
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v2

    long-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {p1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 498
    :pswitch_4
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getStringByte()[B

    move-result-object v0

    .line 499
    array-length v2, v0

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result p0

    if-ne v2, p0, :cond_0

    .line 500
    array-length p0, v0

    add-int/lit8 p0, p0, -0x1

    aput-byte v1, v0, p0

    .line 501
    invoke-virtual {p1, v0}, Ljava/io/FilterOutputStream;->write([B)V

    goto :goto_3

    .line 503
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/FilterOutputStream;->write([B)V

    .line 504
    invoke-virtual {p1, v1}, Ljava/io/FilterOutputStream;->write(I)V

    goto :goto_3

    .line 521
    :pswitch_5
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    new-array v0, v0, [B

    .line 522
    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifTag;->getBytes([B)V

    .line 523
    invoke-virtual {p1, v0}, Ljava/io/FilterOutputStream;->write([B)V

    :cond_1
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private writeThumbnail(Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 270
    iget-object p0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FilterOutputStream;->write([B)V

    goto :goto_1

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/android/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 272
    :goto_0
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v1}, Lcom/android/camera/exif/ExifData;->getStripCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 273
    iget-object v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    invoke-virtual {v1, v0}, Lcom/android/camera/exif/ExifData;->getStrip(I)[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/FilterOutputStream;->write([B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method protected setExifData(Lcom/android/camera/exif/ExifData;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/android/camera/exif/ExifOutputStream;->mExifData:Lcom/android/camera/exif/ExifData;

    return-void
.end method

.method size()I
    .locals 0

    .line 534
    iget p0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    return p0
.end method

.method public write(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSingleByteArray:[B

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    .line 211
    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifOutputStream;->write([B)V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/android/camera/exif/ExifOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    :goto_0
    iget v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToSkip:I

    const/4 v1, 0x2

    if-gtz v0, :cond_0

    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToCopy:I

    if-gtz v2, :cond_0

    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mState:I

    if-eq v2, v1, :cond_e

    :cond_0
    if-lez p3, :cond_e

    if-lez v0, :cond_2

    if-le p3, v0, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, p3

    :goto_1
    sub-int/2addr p3, v2

    sub-int/2addr v0, v2

    .line 126
    iput v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToSkip:I

    add-int/2addr p2, v2

    .line 129
    :cond_2
    iget v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToCopy:I

    if-lez v0, :cond_4

    if-le p3, v0, :cond_3

    goto :goto_2

    :cond_3
    move v0, p3

    .line 131
    :goto_2
    iget-object v2, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 132
    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    sub-int/2addr p3, v0

    .line 134
    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToCopy:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToCopy:I

    add-int/2addr p2, v0

    :cond_4
    if-nez p3, :cond_5

    return-void

    .line 140
    :cond_5
    iget v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mState:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_b

    if-eq v0, v2, :cond_6

    goto :goto_0

    :cond_6
    const/4 v0, 0x4

    .line 161
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/camera/exif/ExifOutputStream;->requestByteToBuffer(I[BII)I

    move-result v2

    add-int/2addr p2, v2

    sub-int/2addr p3, v2

    .line 165
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    if-ne v2, v1, :cond_7

    .line 166
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/16 v4, -0x27

    if-ne v2, v4, :cond_7

    .line 168
    iget-object v2, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v2, v4, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 169
    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    .line 170
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 173
    :cond_7
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    if-ge v2, v0, :cond_8

    return-void

    .line 176
    :cond_8
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 177
    iget-object v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/16 v4, -0x1f

    const v5, 0xffff

    if-ne v2, v4, :cond_9

    .line 179
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v5

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToSkip:I

    .line 180
    iput v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mState:I

    goto :goto_3

    .line 181
    :cond_9
    invoke-static {v2}, Lcom/android/camera/exif/JpegHeader;->isSofMarker(S)Z

    move-result v2

    if-nez v2, :cond_a

    .line 182
    iget-object v2, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v2, v4, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 183
    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    .line 184
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v5

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mByteToCopy:I

    goto :goto_3

    .line 186
    :cond_a
    iget-object v2, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v2, v4, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 187
    iget v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    .line 188
    iput v1, p0, Lcom/android/camera/exif/ExifOutputStream;->mState:I

    .line 190
    :goto_3
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto/16 :goto_0

    .line 142
    :cond_b
    invoke-direct {p0, v1, p1, p2, p3}, Lcom/android/camera/exif/ExifOutputStream;->requestByteToBuffer(I[BII)I

    move-result v0

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 145
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-ge v0, v1, :cond_c

    return-void

    .line 148
    :cond_c
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 149
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const/16 v4, -0x28

    if-ne v0, v4, :cond_d

    .line 152
    iget-object v0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v0, v4, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 153
    iget v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    .line 154
    iput v2, p0, Lcom/android/camera/exif/ExifOutputStream;->mState:I

    .line 155
    iget-object v0, p0, Lcom/android/camera/exif/ExifOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 156
    invoke-direct {p0}, Lcom/android/camera/exif/ExifOutputStream;->writeExifData()V

    goto/16 :goto_0

    .line 150
    :cond_d
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Not a valid jpeg image, cannot write exif"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    if-lez p3, :cond_f

    .line 195
    :try_start_0
    iget-object v0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 196
    iget p1, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/camera/exif/ExifOutputStream;->mSize:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 199
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 200
    iget-object p0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    :cond_f
    :goto_4
    return-void
.end method
