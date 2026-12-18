.class public Lcom/android/camera/mpo/MpoImageData;
.super Ljava/lang/Object;
.source "MpoImageData.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MpoImageData"


# instance fields
.field private final mByteOrder:Ljava/nio/ByteOrder;

.field private final mJpegData:[B

.field private final mMpAttribIfdData:Lcom/android/camera/mpo/MpoIfdData;

.field private final mMpIndexIfdData:Lcom/android/camera/mpo/MpoIfdData;


# direct methods
.method public constructor <init>([BLjava/nio/ByteOrder;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/android/camera/mpo/MpoIfdData;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/android/camera/mpo/MpoIfdData;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/mpo/MpoImageData;->mMpIndexIfdData:Lcom/android/camera/mpo/MpoIfdData;

    .line 38
    new-instance v0, Lcom/android/camera/mpo/MpoIfdData;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/android/camera/mpo/MpoIfdData;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/mpo/MpoImageData;->mMpAttribIfdData:Lcom/android/camera/mpo/MpoIfdData;

    .line 43
    iput-object p1, p0, Lcom/android/camera/mpo/MpoImageData;->mJpegData:[B

    .line 44
    iput-object p2, p0, Lcom/android/camera/mpo/MpoImageData;->mByteOrder:Ljava/nio/ByteOrder;

    return-void
.end method

.method private calculateOffsetOfIfd(Lcom/android/camera/mpo/MpoIfdData;I)I
    .locals 4

    .line 219
    invoke-virtual {p1}, Lcom/android/camera/mpo/MpoIfdData;->getTagCount()I

    move-result p0

    mul-int/lit8 p0, p0, 0xc

    add-int/lit8 p0, p0, 0x2

    const/4 v0, 0x4

    add-int/2addr p0, v0

    add-int/2addr p2, p0

    .line 220
    invoke-virtual {p1}, Lcom/android/camera/mpo/MpoIfdData;->getAllTags()[Lcom/android/camera/mpo/MpoTag;

    move-result-object p0

    .line 221
    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    aget-object v2, p0, v1

    .line 222
    invoke-virtual {v2}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v3

    if-le v3, v0, :cond_0

    .line 223
    invoke-virtual {v2, p2}, Lcom/android/camera/exif/ExifTag;->setOffset(I)V

    .line 224
    invoke-virtual {v2}, Lcom/android/camera/exif/ExifTag;->getDataSize()I

    move-result v2

    add-int/2addr p2, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method


# virtual methods
.method protected addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;
    .locals 1

    if-eqz p1, :cond_0

    .line 97
    invoke-virtual {p1}, Lcom/android/camera/exif/ExifTag;->getIfd()I

    move-result v0

    .line 98
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;I)Lcom/android/camera/mpo/MpoTag;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected addTag(Lcom/android/camera/mpo/MpoTag;I)Lcom/android/camera/mpo/MpoTag;
    .locals 1

    if-eqz p1, :cond_0

    .line 108
    invoke-static {p2}, Lcom/android/camera/exif/ExifTag;->isValidIfd(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {p0, p2}, Lcom/android/camera/mpo/MpoImageData;->getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/mpo/MpoIfdData;->setTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public calculateAllIfdOffsets()I
    .locals 4

    .line 232
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoImageData;->getIndexIfdData()Lcom/android/camera/mpo/MpoIfdData;

    move-result-object v0

    .line 233
    invoke-virtual {v0}, Lcom/android/camera/mpo/MpoIfdData;->getTagCount()I

    move-result v1

    const/16 v2, 0x8

    if-lez v1, :cond_0

    .line 234
    invoke-direct {p0, v0, v2}, Lcom/android/camera/mpo/MpoImageData;->calculateOffsetOfIfd(Lcom/android/camera/mpo/MpoIfdData;I)I

    move-result v2

    .line 236
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoImageData;->getAttribIfdData()Lcom/android/camera/mpo/MpoIfdData;

    move-result-object v1

    .line 237
    invoke-virtual {v1}, Lcom/android/camera/mpo/MpoIfdData;->getTagCount()I

    move-result v3

    if-lez v3, :cond_1

    .line 238
    invoke-virtual {v0, v2}, Lcom/android/camera/mpo/MpoIfdData;->setOffsetToNextIfd(I)V

    .line 239
    invoke-direct {p0, v1, v2}, Lcom/android/camera/mpo/MpoImageData;->calculateOffsetOfIfd(Lcom/android/camera/mpo/MpoIfdData;I)I

    move-result v2

    :cond_1
    return v2
.end method

.method public calculateImageSize()I
    .locals 1

    .line 246
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoImageData;->calculateAllIfdOffsets()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mJpegData:[B

    array-length p0, p0

    add-int/2addr v0, p0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 196
    :cond_1
    instance-of v2, p1, Lcom/android/camera/mpo/MpoImageData;

    if-eqz v2, :cond_5

    .line 197
    check-cast p1, Lcom/android/camera/mpo/MpoImageData;

    .line 198
    iget-object v2, p1, Lcom/android/camera/mpo/MpoImageData;->mByteOrder:Ljava/nio/ByteOrder;

    iget-object v3, p0, Lcom/android/camera/mpo/MpoImageData;->mByteOrder:Ljava/nio/ByteOrder;

    if-eq v2, v3, :cond_2

    return v1

    .line 202
    :cond_2
    invoke-virtual {p1, v0}, Lcom/android/camera/mpo/MpoImageData;->getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;

    move-result-object v2

    .line 203
    invoke-virtual {p0, v0}, Lcom/android/camera/mpo/MpoImageData;->getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;

    move-result-object v3

    if-eq v2, v3, :cond_3

    if-eqz v2, :cond_3

    .line 204
    invoke-virtual {v2, v3}, Lcom/android/camera/mpo/MpoIfdData;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    const/4 v2, 0x2

    .line 208
    invoke-virtual {p1, v2}, Lcom/android/camera/mpo/MpoImageData;->getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;

    move-result-object p1

    .line 209
    invoke-virtual {p0, v2}, Lcom/android/camera/mpo/MpoImageData;->getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;

    move-result-object p0

    if-eq p1, p0, :cond_4

    if-eqz p1, :cond_4

    .line 210
    invoke-virtual {p1, p0}, Lcom/android/camera/mpo/MpoIfdData;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v1

    :cond_4
    return v0

    :cond_5
    return v1
.end method

.method protected getAttribIfdData()Lcom/android/camera/mpo/MpoIfdData;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mMpAttribIfdData:Lcom/android/camera/mpo/MpoIfdData;

    return-object p0
.end method

.method protected getByteOrder()Ljava/nio/ByteOrder;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mByteOrder:Ljava/nio/ByteOrder;

    return-object p0
.end method

.method protected getIndexIfdData()Lcom/android/camera/mpo/MpoIfdData;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mMpIndexIfdData:Lcom/android/camera/mpo/MpoIfdData;

    return-object p0
.end method

.method protected getJpegData()[B
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mJpegData:[B

    return-object p0
.end method

.method protected getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 79
    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mMpIndexIfdData:Lcom/android/camera/mpo/MpoIfdData;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/camera/mpo/MpoImageData;->mMpAttribIfdData:Lcom/android/camera/mpo/MpoIfdData;

    :goto_0
    return-object p0
.end method

.method protected getTag(SI)Lcom/android/camera/mpo/MpoTag;
    .locals 0

    .line 87
    invoke-virtual {p0, p2}, Lcom/android/camera/mpo/MpoImageData;->getMpIfdData(I)Lcom/android/camera/mpo/MpoIfdData;

    move-result-object p0

    .line 88
    invoke-virtual {p0, p1}, Lcom/android/camera/mpo/MpoIfdData;->getTag(S)Lcom/android/camera/mpo/MpoTag;

    move-result-object p0

    return-object p0
.end method
