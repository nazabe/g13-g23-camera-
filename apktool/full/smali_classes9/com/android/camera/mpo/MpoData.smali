.class public Lcom/android/camera/mpo/MpoData;
.super Ljava/lang/Object;
.source "MpoData.java"


# instance fields
.field private mAuxiliaryImages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/mpo/MpoImageData;",
            ">;"
        }
    .end annotation
.end field

.field private mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/mpo/MpoData;->mAuxiliaryImages:Ljava/util/ArrayList;

    return-void
.end method

.method private updateAttribIfdTags()V
    .locals 9

    .line 164
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    if-eqz v0, :cond_2

    .line 166
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v0

    if-eqz v0, :cond_1

    .line 172
    new-instance v0, Lcom/android/camera/mpo/MpoTag;

    sget v1, Lcom/android/camera/mpo/MpoInterface;->TAG_IMAGE_NUMBER:I

    int-to-short v2, v1

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    const-wide v1, 0xffffffffL

    .line 174
    invoke-virtual {v0, v1, v2}, Lcom/android/camera/exif/ExifTag;->setValue(J)Z

    .line 175
    iget-object v1, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v1, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    .line 177
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryMpoImages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/mpo/MpoImageData;

    .line 178
    new-instance v8, Lcom/android/camera/mpo/MpoTag;

    sget v2, Lcom/android/camera/mpo/MpoInterface;->TAG_IMAGE_NUMBER:I

    int-to-short v3, v2

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    add-int/lit8 v2, v0, 0x1

    .line 180
    invoke-virtual {v8, v0}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 181
    invoke-virtual {v1, v8}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    move v0, v2

    goto :goto_0

    :cond_0
    return-void

    .line 167
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No auxiliary images have been added"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Primary Mpo Image has not been set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private updateIndexIfdTags()V
    .locals 10

    .line 128
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    if-eqz v0, :cond_3

    .line 130
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v0

    if-eqz v0, :cond_2

    .line 133
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    sget v1, Lcom/android/camera/mpo/MpoInterface;->TAG_NUM_IMAGES:I

    int-to-short v2, v1

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/mpo/MpoImageData;->getTag(SI)Lcom/android/camera/mpo/MpoTag;

    move-result-object v0

    if-nez v0, :cond_0

    .line 136
    new-instance v0, Lcom/android/camera/mpo/MpoTag;

    int-to-short v5, v1

    const/4 v6, 0x4

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 140
    iget-object v1, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v1, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    .line 143
    new-instance v0, Lcom/android/camera/mpo/MpoTag;

    sget v1, Lcom/android/camera/mpo/MpoInterface;->TAG_MP_ENTRY:I

    int-to-short v5, v1

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 145
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v2

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 149
    new-instance v2, Lcom/android/camera/mpo/MpoTag$MpEntry;

    iget-object v3, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v3}, Lcom/android/camera/mpo/MpoImageData;->calculateImageSize()I

    move-result v3

    const/high16 v4, 0x20000000

    const/4 v5, 0x0

    invoke-direct {v2, v4, v3, v5}, Lcom/android/camera/mpo/MpoTag$MpEntry;-><init>(III)V

    .line 150
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    iget-object v2, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v2}, Lcom/android/camera/mpo/MpoImageData;->calculateImageSize()I

    move-result v2

    add-int/2addr v2, v5

    .line 153
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryMpoImages()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/camera/mpo/MpoImageData;

    .line 154
    invoke-virtual {v4}, Lcom/android/camera/mpo/MpoImageData;->calculateImageSize()I

    move-result v4

    .line 155
    new-instance v5, Lcom/android/camera/mpo/MpoTag$MpEntry;

    const v6, 0x20002

    invoke-direct {v5, v6, v4, v2}, Lcom/android/camera/mpo/MpoTag$MpEntry;-><init>(III)V

    .line 156
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v2, v4

    goto :goto_0

    .line 159
    :cond_1
    invoke-virtual {v0, v1}, Lcom/android/camera/mpo/MpoTag;->setValue(Ljava/util/List;)Z

    .line 160
    iget-object p0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {p0, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    return-void

    .line 131
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No auxiliary images have been added"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 129
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Primary Mpo Image has not been set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addAuxiliaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mAuxiliaryImages:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    add-int/2addr v0, v1

    .line 54
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/mpo/MpoData;->addDefaultAttribIfdTags(Lcom/android/camera/mpo/MpoImageData;I)V

    return-void
.end method

.method public addDefaultAttribIfdTags(Lcom/android/camera/mpo/MpoImageData;I)V
    .locals 7

    .line 75
    new-instance p0, Lcom/android/camera/mpo/MpoTag;

    sget v0, Lcom/android/camera/mpo/MpoInterface;->TAG_MP_FORMAT_VERSION:I

    int-to-short v1, v0

    const/4 v2, 0x7

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 77
    sget-object v0, Lcom/android/camera/mpo/MpoIfdData;->MP_FORMAT_VER_VALUE:[B

    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifTag;->setValue([B)Z

    .line 78
    invoke-virtual {p1, p0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    .line 80
    new-instance p0, Lcom/android/camera/mpo/MpoTag;

    sget v0, Lcom/android/camera/mpo/MpoInterface;->TAG_IMAGE_NUMBER:I

    int-to-short v2, v0

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 82
    invoke-virtual {p0, p2}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 83
    invoke-virtual {p1, p0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    return-void
.end method

.method public addDefaultIndexIfdTags()V
    .locals 10

    .line 87
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    if-eqz v0, :cond_4

    .line 89
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v0

    if-eqz v0, :cond_3

    .line 92
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    sget v1, Lcom/android/camera/mpo/MpoInterface;->TAG_MP_FORMAT_VERSION:I

    int-to-short v2, v1

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/mpo/MpoImageData;->getTag(SI)Lcom/android/camera/mpo/MpoTag;

    move-result-object v0

    if-nez v0, :cond_0

    .line 95
    new-instance v0, Lcom/android/camera/mpo/MpoTag;

    int-to-short v5, v1

    const/4 v6, 0x7

    const/4 v7, 0x4

    const/4 v8, 0x1

    const/4 v9, 0x1

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 97
    sget-object v1, Lcom/android/camera/mpo/MpoIfdData;->MP_FORMAT_VER_VALUE:[B

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifTag;->setValue([B)Z

    .line 98
    iget-object v1, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v1, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    sget v1, Lcom/android/camera/mpo/MpoInterface;->TAG_NUM_IMAGES:I

    int-to-short v2, v1

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/mpo/MpoImageData;->getTag(SI)Lcom/android/camera/mpo/MpoTag;

    move-result-object v0

    if-nez v0, :cond_1

    .line 104
    new-instance v0, Lcom/android/camera/mpo/MpoTag;

    int-to-short v5, v1

    const/4 v6, 0x4

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 107
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/android/camera/exif/ExifTag;->setValue(I)Z

    .line 108
    iget-object v1, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {v1, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    .line 111
    new-instance v0, Lcom/android/camera/mpo/MpoTag;

    sget v1, Lcom/android/camera/mpo/MpoInterface;->TAG_MP_ENTRY:I

    int-to-short v5, v1

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/mpo/MpoTag;-><init>(SSIIZ)V

    .line 113
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v2

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 114
    new-instance v2, Lcom/android/camera/mpo/MpoTag$MpEntry;

    invoke-direct {v2}, Lcom/android/camera/mpo/MpoTag$MpEntry;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    .line 115
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->getAuxiliaryImageCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 116
    new-instance v3, Lcom/android/camera/mpo/MpoTag$MpEntry;

    invoke-direct {v3}, Lcom/android/camera/mpo/MpoTag$MpEntry;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 118
    :cond_2
    invoke-virtual {v0, v1}, Lcom/android/camera/mpo/MpoTag;->setValue(Ljava/util/List;)Z

    .line 119
    iget-object p0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    invoke-virtual {p0, v0}, Lcom/android/camera/mpo/MpoImageData;->addTag(Lcom/android/camera/mpo/MpoTag;)Lcom/android/camera/mpo/MpoTag;

    return-void

    .line 90
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No auxiliary images have been added"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 88
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Primary Mpo Image has not been set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAuxiliaryImageCount()I
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/android/camera/mpo/MpoData;->mAuxiliaryImages:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public getAuxiliaryMpoImages()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/mpo/MpoImageData;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object p0, p0, Lcom/android/camera/mpo/MpoData;->mAuxiliaryImages:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getPrimaryMpoImage()Lcom/android/camera/mpo/MpoImageData;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    return-object p0
.end method

.method public removeAuxiliaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)Z
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/camera/mpo/MpoData;->mAuxiliaryImages:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setPrimaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V
    .locals 1

    .line 46
    iput-object p1, p0, Lcom/android/camera/mpo/MpoData;->mPrimaryMpoImage:Lcom/android/camera/mpo/MpoImageData;

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/mpo/MpoData;->addDefaultAttribIfdTags(Lcom/android/camera/mpo/MpoImageData;I)V

    .line 48
    invoke-virtual {p0}, Lcom/android/camera/mpo/MpoData;->addDefaultIndexIfdTags()V

    return-void
.end method

.method public updateAllTags()V
    .locals 0

    .line 123
    invoke-direct {p0}, Lcom/android/camera/mpo/MpoData;->updateAttribIfdTags()V

    .line 124
    invoke-direct {p0}, Lcom/android/camera/mpo/MpoData;->updateIndexIfdTags()V

    return-void
.end method
