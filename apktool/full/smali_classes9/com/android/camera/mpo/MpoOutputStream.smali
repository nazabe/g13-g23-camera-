.class Lcom/android/camera/mpo/MpoOutputStream;
.super Ljava/io/FilterOutputStream;
.source "MpoOutputStream.java"


# static fields
.field private static final DC_CROP_INFO:Ljava/lang/String; = "Qualcomm Dual Camera Attributes"

.field private static final DC_CROP_INFO_BYTE_SIZE:I

.field private static final DEBUG:Z

.field private static final MAX_EXIF_SIZE:I = 0xffff

.field private static final STATE_FRAME_HEADER:I = 0x1

.field private static final STATE_JPEG_DATA:I = 0x3

.field private static final STATE_SKIP_CROP:I = 0x2

.field private static final STATE_SOI:I = 0x0

.field private static final STREAMBUFFER_SIZE:I = 0x10000

.field private static final TAG:Ljava/lang/String; = "MpoOutputStream"

.field private static final TIFF_BIG_ENDIAN:S = 0x4d4ds

.field private static final TIFF_HEADER:S = 0x2as

.field private static final TIFF_LITTLE_ENDIAN:S = 0x4949s


# instance fields
.field private mBuffer:Ljava/nio/ByteBuffer;

.field private mByteToCopy:I

.field private mByteToSkip:I

.field private mCropInfo:Ljava/nio/ByteBuffer;

.field private mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

.field private mMpoData:Lcom/android/camera/mpo/MpoData;

.field private mMpoOffsetStart:I

.field private mSingleByteArray:[B

.field private mSize:I

.field private mSkipCropData:Z

.field private mState:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 40
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Debug()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 41
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Debug()I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    sput-boolean v0, Lcom/android/camera/mpo/MpoOutputStream;->DEBUG:Z

    const/16 v0, 0x1f

    .line 55
    sput v0, Lcom/android/camera/mpo/MpoOutputStream;->DC_CROP_INFO_BYTE_SIZE:I

    return-void
.end method

.method protected constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    .line 70
    new-instance v0, Ljava/io/BufferedOutputStream;

    const/high16 v1, 0x10000

    invoke-direct {v0, p1, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p0, v0}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 62
    iput-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSingleByteArray:[B

    const/4 v0, 0x4

    .line 63
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 64
    sget v0, Lcom/android/camera/mpo/MpoOutputStream;->DC_CROP_INFO_BYTE_SIZE:I

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCropInfo:Ljava/nio/ByteBuffer;

    const/4 v0, -0x1

    .line 65
    iput v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoOffsetStart:I

    .line 66
    iput p1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 67
    iput-boolean p1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSkipCropData:Z

    return-void
.end method

.method private isDualCamCropInfo()Z
    .locals 4

    .line 98
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCropInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sget v1, Lcom/android/camera/mpo/MpoOutputStream;->DC_CROP_INFO_BYTE_SIZE:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCropInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move v0, v2

    :goto_0
    const/16 v1, 0x1f

    if-ge v0, v1, :cond_2

    .line 104
    iget-object v1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCropInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    int-to-char v1, v1

    const-string v3, "Qualcomm Dual Camera Attributes"

    .line 106
    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private requestByteToBuffer(Ljava/nio/ByteBuffer;I[BII)I
    .locals 0

    .line 90
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    sub-int/2addr p2, p0

    if-le p5, p2, :cond_0

    move p5, p2

    .line 92
    :cond_0
    invoke-virtual {p1, p3, p4, p5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return p5
.end method

.method private resetStates()V
    .locals 1

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    .line 84
    iput v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mByteToSkip:I

    .line 85
    iput v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    .line 86
    iget-object p0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    return-void
.end method

.method private updateIndexIfdOffsets(Lcom/android/camera/mpo/MpoIfdData;I)V
    .locals 3

    .line 322
    iget-object p0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoData:Lcom/android/camera/mpo/MpoData;

    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getPrimaryMpoImage()Lcom/android/camera/mpo/MpoImageData;

    move-result-object p0

    sget p1, Lcom/android/camera/mpo/MpoInterface;->TAG_MP_ENTRY:I

    int-to-short p1, p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/mpo/MpoImageData;->getTag(SI)Lcom/android/camera/mpo/MpoTag;

    move-result-object p0

    .line 324
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoTag;->getMpEntryValue()Ljava/util/List;

    move-result-object p1

    .line 325
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 327
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/mpo/MpoTag$MpEntry;

    .line 328
    invoke-virtual {v1}, Lcom/android/camera/mpo/MpoTag$MpEntry;->getImageOffset()I

    move-result v2

    sub-int/2addr v2, p2

    invoke-virtual {v1, v2}, Lcom/android/camera/mpo/MpoTag$MpEntry;->setImageOffset(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 331
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/camera/mpo/MpoTag;->setValue(Ljava/util/List;)Z

    return-void
.end method

.method private writeAllTags(Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoImageData;->getIndexIfdData()Lcom/android/camera/mpo/MpoIfdData;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoIfdData;->getTagCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 337
    iget v1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoOffsetStart:I

    invoke-direct {p0, v0, v1}, Lcom/android/camera/mpo/MpoOutputStream;->updateIndexIfdOffsets(Lcom/android/camera/mpo/MpoIfdData;I)V

    .line 338
    invoke-direct {p0, v0, p1}, Lcom/android/camera/mpo/MpoOutputStream;->writeIfd(Lcom/android/camera/mpo/MpoIfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 341
    :cond_0
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoImageData;->getAttribIfdData()Lcom/android/camera/mpo/MpoIfdData;

    move-result-object v0

    .line 342
    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoIfdData;->getTagCount()I

    move-result v1

    if-lez v1, :cond_1

    .line 343
    invoke-direct {p0, v0, p1}, Lcom/android/camera/mpo/MpoOutputStream;->writeIfd(Lcom/android/camera/mpo/MpoIfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    :cond_1
    return-void
.end method

.method private writeIfd(Lcom/android/camera/mpo/MpoIfdData;Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 348
    invoke-virtual {p1}, Lcom/android/camera/mpo/MpoIfdData;->getAllTags()[Lcom/android/camera/mpo/MpoTag;

    move-result-object p0

    .line 349
    array-length v0, p0

    int-to-short v0, v0

    invoke-virtual {p2, v0}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 350
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v0, :cond_3

    aget-object v4, p0, v2

    .line 351
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getTagId()S

    move-result v5

    invoke-virtual {p2, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 352
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getDataType()S

    move-result v5

    invoke-virtual {p2, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 353
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v5

    invoke-virtual {p2, v5}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 354
    sget-boolean v5, Lcom/android/camera/mpo/MpoOutputStream;->DEBUG:Z

    if-eqz v5, :cond_0

    .line 355
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "MpoOutputStream"

    invoke-static {v6, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    :cond_0
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v5

    if-le v5, v3, :cond_1

    .line 358
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getOffset()I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    goto :goto_2

    .line 360
    :cond_1
    invoke-static {v4, p2}, Lcom/android/camera/mpo/MpoOutputStream;->writeTagValue(Lcom/android/camera/mpo/MpoTag;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    .line 361
    invoke-virtual {v4}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v4

    sub-int/2addr v3, v4

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_2

    .line 362
    invoke-virtual {p2, v1}, Ljava/io/FilterOutputStream;->write(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 366
    :cond_3
    invoke-virtual {p1}, Lcom/android/camera/mpo/MpoIfdData;->getOffsetToNextIfd()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 367
    array-length p1, p0

    :goto_3
    if-ge v1, p1, :cond_5

    aget-object v0, p0, v1

    .line 368
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v2

    if-le v2, v3, :cond_4

    .line 369
    invoke-static {v0, p2}, Lcom/android/camera/mpo/MpoOutputStream;->writeTagValue(Lcom/android/camera/mpo/MpoTag;Lcom/android/camera/exif/OrderedDataOutputStream;)V

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    return-void
.end method

.method private writeMpoData()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoData:Lcom/android/camera/mpo/MpoData;

    if-nez v0, :cond_0

    return-void

    .line 289
    :cond_0
    sget-boolean v0, Lcom/android/camera/mpo/MpoOutputStream;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "MpoOutputStream"

    const-string v1, "Writing mpo data..."

    .line 290
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    :cond_1
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoImageData;->calculateAllIfdOffsets()I

    move-result v0

    add-int/lit8 v0, v0, 0x6

    const v1, 0xffff

    if-gt v0, v1, :cond_5

    .line 296
    new-instance v1, Lcom/android/camera/exif/OrderedDataOutputStream;

    iget-object v2, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-direct {v1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 297
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->setByteOrder(Ljava/nio/ByteOrder;)Lcom/android/camera/exif/OrderedDataOutputStream;

    const/16 v3, -0x1e

    .line 298
    invoke-virtual {v1, v3}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    int-to-short v3, v0

    .line 299
    invoke-virtual {v1, v3}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    const v3, 0x4d504600    # 2.1839053E8f

    .line 300
    invoke-virtual {v1, v3}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 301
    iget v3, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoOffsetStart:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 302
    iget v3, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    invoke-virtual {v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->size()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoOffsetStart:I

    .line 304
    :cond_2
    iget-object v3, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v3}, Lcom/android/camera/mpo/MpoImageData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    if-ne v3, v2, :cond_3

    const/16 v2, 0x4d4d

    .line 305
    invoke-virtual {v1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    goto :goto_0

    :cond_3
    const/16 v2, 0x4949

    .line 307
    invoke-virtual {v1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 309
    :goto_0
    iget-object v2, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v2}, Lcom/android/camera/mpo/MpoImageData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->setByteOrder(Ljava/nio/ByteOrder;)Lcom/android/camera/exif/OrderedDataOutputStream;

    const/16 v2, 0x2a

    .line 310
    invoke-virtual {v1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    const/16 v2, 0xe

    if-le v0, v2, :cond_4

    const/16 v0, 0x8

    .line 312
    invoke-virtual {v1, v0}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 313
    invoke-direct {p0, v1}, Lcom/android/camera/mpo/MpoOutputStream;->writeAllTags(Lcom/android/camera/exif/OrderedDataOutputStream;)V

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    .line 315
    invoke-virtual {v1, v0}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    .line 317
    :goto_1
    iget v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    invoke-virtual {v1}, Lcom/android/camera/exif/OrderedDataOutputStream;->size()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    return-void

    .line 294
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Exif header is too large (>64Kb)"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static writeTagValue(Lcom/android/camera/mpo/MpoTag;Lcom/android/camera/exif/OrderedDataOutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 376
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getDataType()S

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_3

    .line 395
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 396
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifTag;->getRational(I)Lcom/android/camera/exif/Rational;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeRational(Lcom/android/camera/exif/Rational;)Lcom/android/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 389
    :pswitch_2
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 390
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {p1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/android/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 406
    :pswitch_3
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_2
    if-ge v1, v0, :cond_1

    .line 407
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v2

    long-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {p1, v2}, Lcom/android/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/android/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 378
    :pswitch_4
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getStringByte()[B

    move-result-object v0

    .line 379
    array-length v2, v0

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result p0

    if-ne v2, p0, :cond_0

    .line 380
    array-length p0, v0

    add-int/lit8 p0, p0, -0x1

    aput-byte v1, v0, p0

    .line 381
    invoke-virtual {p1, v0}, Ljava/io/FilterOutputStream;->write([B)V

    goto :goto_3

    .line 383
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/FilterOutputStream;->write([B)V

    .line 384
    invoke-virtual {p1, v1}, Ljava/io/FilterOutputStream;->write(I)V

    goto :goto_3

    .line 401
    :pswitch_5
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    new-array v0, v0, [B

    .line 402
    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifTag;->getBytes([B)V

    .line 403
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


# virtual methods
.method protected setMpoData(Lcom/android/camera/mpo/MpoData;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoData:Lcom/android/camera/mpo/MpoData;

    .line 79
    invoke-virtual {p1}, Lcom/android/camera/mpo/MpoData;->updateAllTags()V

    return-void
.end method

.method size()I
    .locals 0

    .line 414
    iget p0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    return p0
.end method

.method public write(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 273
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSingleByteArray:[B

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    .line 274
    invoke-virtual {p0, v0}, Lcom/android/camera/mpo/MpoOutputStream;->write([B)V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/android/camera/mpo/MpoOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p2

    move/from16 v1, p3

    .line 139
    :goto_0
    iget v2, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToSkip:I

    const/4 v8, 0x3

    if-gtz v2, :cond_0

    iget v3, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    if-gtz v3, :cond_0

    iget v3, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    if-eq v3, v8, :cond_15

    :cond_0
    if-lez v1, :cond_15

    if-lez v2, :cond_2

    if-le v1, v2, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    sub-int/2addr v1, v3

    sub-int/2addr v2, v3

    .line 143
    iput v2, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToSkip:I

    add-int/2addr v0, v3

    .line 146
    :cond_2
    iget v2, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    if-lez v2, :cond_4

    if-le v1, v2, :cond_3

    goto :goto_2

    :cond_3
    move v2, v1

    .line 148
    :goto_2
    iget-object v3, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v3, v7, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 149
    iget v3, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v3, v2

    iput v3, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    sub-int/2addr v1, v2

    .line 151
    iget v3, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    sub-int/2addr v3, v2

    iput v3, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    add-int/2addr v0, v2

    :cond_4
    move v9, v0

    move v10, v1

    if-nez v10, :cond_5

    return-void

    .line 157
    :cond_5
    iget v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x2

    if-eqz v0, :cond_12

    const/16 v14, -0x27

    const v15, 0xffff

    const/4 v5, 0x4

    if-eq v0, v11, :cond_c

    if-eq v0, v13, :cond_6

    :goto_3
    move v0, v9

    move v1, v10

    goto :goto_0

    .line 208
    :cond_6
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    const/4 v2, 0x4

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move v4, v9

    move v8, v5

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/mpo/MpoOutputStream;->requestByteToBuffer(Ljava/nio/ByteBuffer;I[BII)I

    move-result v0

    .line 210
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-ne v1, v13, :cond_7

    .line 211
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    if-ne v1, v14, :cond_7

    .line 213
    iget-object v1, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v2, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2, v12, v13}, Ljava/io/OutputStream;->write([BII)V

    .line 214
    iget v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v1, v13

    iput v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 215
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 218
    :cond_7
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-ge v1, v8, :cond_8

    return-void

    :cond_8
    add-int/2addr v9, v0

    sub-int/2addr v10, v0

    .line 224
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 226
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    .line 227
    invoke-static {v0}, Lcom/android/camera/exif/JpegHeader;->isSofMarker(S)Z

    move-result v0

    if-nez v0, :cond_b

    .line 230
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mCropInfo:Ljava/nio/ByteBuffer;

    sget v2, Lcom/android/camera/mpo/MpoOutputStream;->DC_CROP_INFO_BYTE_SIZE:I

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move v4, v9

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/mpo/MpoOutputStream;->requestByteToBuffer(Ljava/nio/ByteBuffer;I[BII)I

    .line 231
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/mpo/MpoOutputStream;->isDualCamCropInfo()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 233
    iget-object v0, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1, v12, v8}, Ljava/io/OutputStream;->write([BII)V

    .line 234
    iget v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v0, v8

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 236
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v15

    sub-int/2addr v0, v13

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToSkip:I

    :goto_4
    if-lez v0, :cond_9

    .line 238
    iget-object v1, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v12}, Ljava/io/OutputStream;->write(I)V

    .line 239
    iget v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v1, v11

    iput v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_9
    const/4 v0, 0x3

    .line 242
    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    goto :goto_5

    .line 246
    :cond_a
    iget-object v0, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1, v12, v8}, Ljava/io/OutputStream;->write([BII)V

    .line 247
    iget v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v0, v8

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 248
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v15

    sub-int/2addr v0, v13

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    .line 250
    :goto_5
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mCropInfo:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto :goto_6

    .line 253
    :cond_b
    iget-object v0, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1, v12, v8}, Ljava/io/OutputStream;->write([BII)V

    .line 254
    iget v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v0, v8

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    const/4 v0, 0x3

    .line 255
    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    .line 257
    :goto_6
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto/16 :goto_3

    :cond_c
    move v8, v5

    .line 177
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    const/4 v2, 0x4

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move v4, v9

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/mpo/MpoOutputStream;->requestByteToBuffer(Ljava/nio/ByteBuffer;I[BII)I

    move-result v0

    .line 179
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-ne v1, v13, :cond_d

    .line 180
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    if-ne v1, v14, :cond_d

    .line 182
    iget-object v1, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v2, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2, v12, v13}, Ljava/io/OutputStream;->write([BII)V

    .line 183
    iget v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v1, v13

    iput v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 184
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 187
    :cond_d
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-ge v1, v8, :cond_e

    return-void

    .line 190
    :cond_e
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 191
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const/16 v2, -0x1f

    if-eq v1, v2, :cond_11

    const/16 v2, -0x20

    if-ne v1, v2, :cond_f

    goto :goto_7

    .line 199
    :cond_f
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/mpo/MpoOutputStream;->writeMpoData()V

    .line 200
    iget-boolean v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSkipCropData:Z

    if-eqz v0, :cond_10

    .line 201
    iput v13, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    goto :goto_8

    :cond_10
    const/4 v0, 0x3

    .line 203
    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    goto :goto_8

    .line 193
    :cond_11
    :goto_7
    iget-object v1, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v2, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2, v12, v8}, Ljava/io/OutputStream;->write([BII)V

    .line 194
    iget v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v1, v8

    iput v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 195
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v15

    sub-int/2addr v1, v13

    iput v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mByteToCopy:I

    add-int/2addr v9, v0

    sub-int/2addr v10, v0

    .line 205
    :goto_8
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto/16 :goto_3

    .line 159
    :cond_12
    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    const/4 v2, 0x2

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move v4, v9

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/mpo/MpoOutputStream;->requestByteToBuffer(Ljava/nio/ByteBuffer;I[BII)I

    move-result v0

    add-int/2addr v9, v0

    sub-int/2addr v10, v0

    .line 162
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-ge v0, v13, :cond_13

    return-void

    .line 165
    :cond_13
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 166
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const/16 v1, -0x28

    if-ne v0, v1, :cond_14

    .line 169
    iget-object v0, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1, v12, v13}, Ljava/io/OutputStream;->write([BII)V

    .line 170
    iget v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v0, v13

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    .line 171
    iput v11, v6, Lcom/android/camera/mpo/MpoOutputStream;->mState:I

    .line 172
    iget-object v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto/16 :goto_3

    .line 167
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not a valid jpeg image, cannot write exif"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    if-lez v1, :cond_16

    .line 262
    iget-object v2, v6, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v7, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 263
    iget v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    add-int/2addr v0, v1

    iput v0, v6, Lcom/android/camera/mpo/MpoOutputStream;->mSize:I

    :cond_16
    return-void
.end method

.method writeMpoFile()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoData:Lcom/android/camera/mpo/MpoData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoData;->getPrimaryMpoImage()Lcom/android/camera/mpo/MpoImageData;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    .line 117
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoData:Lcom/android/camera/mpo/MpoData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 118
    iput-boolean v1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSkipCropData:Z

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoImageData;->getJpegData()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/mpo/MpoOutputStream;->write([B)V

    .line 121
    invoke-virtual {p0}, Ljava/io/FilterOutputStream;->flush()V

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mSkipCropData:Z

    .line 125
    iget-object v0, p0, Lcom/android/camera/mpo/MpoOutputStream;->mMpoData:Lcom/android/camera/mpo/MpoData;

    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryMpoImages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/mpo/MpoImageData;

    .line 126
    invoke-direct {p0}, Lcom/android/camera/mpo/MpoOutputStream;->resetStates()V

    .line 127
    iput-object v1, p0, Lcom/android/camera/mpo/MpoOutputStream;->mCurrentImageData:Lcom/android/camera/mpo/MpoImageData;

    .line 128
    invoke-virtual {v1}, Lcom/android/camera/mpo/MpoImageData;->getJpegData()[B

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/camera/mpo/MpoOutputStream;->write([B)V

    .line 129
    invoke-virtual {p0}, Ljava/io/FilterOutputStream;->flush()V

    goto :goto_0

    :cond_1
    return-void
.end method
