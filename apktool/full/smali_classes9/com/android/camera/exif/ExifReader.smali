.class Lcom/android/camera/exif/ExifReader;
.super Ljava/lang/Object;
.source "ExifReader.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ExifReader"


# instance fields
.field private final mInterface:Lcom/android/camera/exif/ExifInterface;


# direct methods
.method constructor <init>(Lcom/android/camera/exif/ExifInterface;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/android/camera/exif/ExifReader;->mInterface:Lcom/android/camera/exif/ExifInterface;

    return-void
.end method


# virtual methods
.method protected read(Ljava/io/InputStream;)Lcom/android/camera/exif/ExifData;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/camera/exif/ExifInvalidFormatException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object p0, p0, Lcom/android/camera/exif/ExifReader;->mInterface:Lcom/android/camera/exif/ExifInterface;

    invoke-static {p1, p0}, Lcom/android/camera/exif/ExifParser;->parse(Ljava/io/InputStream;Lcom/android/camera/exif/ExifInterface;)Lcom/android/camera/exif/ExifParser;

    move-result-object p0

    .line 47
    new-instance p1, Lcom/android/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/camera/exif/ExifData;-><init>(Ljava/nio/ByteOrder;)V

    .line 50
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->next()I

    move-result v0

    :goto_0
    const/4 v1, 0x5

    if-eq v0, v1, :cond_9

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    const-string v2, "ExifReader"

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getStripSize()I

    move-result v0

    new-array v1, v0, [B

    .line 81
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifParser;->read([B)I

    move-result v3

    if-ne v0, v3, :cond_1

    .line 82
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getStripIndex()I

    move-result v0

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/exif/ExifData;->setStripBytes(I[B)V

    goto :goto_1

    :cond_1
    const-string v0, "Failed to read the strip bytes"

    .line 84
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 72
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getCompressedImageSize()I

    move-result v0

    new-array v1, v0, [B

    .line 73
    invoke-virtual {p0, v1}, Lcom/android/camera/exif/ExifParser;->read([B)I

    move-result v3

    if-ne v0, v3, :cond_3

    .line 74
    invoke-virtual {p1, v1}, Lcom/android/camera/exif/ExifData;->setCompressedThumbnail([B)V

    goto :goto_1

    :cond_3
    const-string v0, "Failed to read the compressed thumbnail"

    .line 76
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 65
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getTag()Lcom/android/camera/exif/ExifTag;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifTag;->getDataType()S

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_5

    .line 67
    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifParser;->readFullTagValue(Lcom/android/camera/exif/ExifTag;)V

    .line 69
    :cond_5
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifTag;->getIfd()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    goto :goto_1

    .line 57
    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getTag()Lcom/android/camera/exif/ExifTag;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifTag;->hasValue()Z

    move-result v1

    if-nez v1, :cond_7

    .line 59
    invoke-virtual {p0, v0}, Lcom/android/camera/exif/ExifParser;->registerForTagValue(Lcom/android/camera/exif/ExifTag;)V

    goto :goto_1

    .line 61
    :cond_7
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifTag;->getIfd()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/exif/ExifData;->getIfdData(I)Lcom/android/camera/exif/IfdData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/exif/IfdData;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    goto :goto_1

    .line 54
    :cond_8
    new-instance v0, Lcom/android/camera/exif/IfdData;

    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->getCurrentIfd()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/android/camera/exif/IfdData;-><init>(I)V

    invoke-virtual {p1, v0}, Lcom/android/camera/exif/ExifData;->addIfdData(Lcom/android/camera/exif/IfdData;)V

    .line 88
    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/exif/ExifParser;->next()I

    move-result v0

    goto/16 :goto_0

    :cond_9
    return-object p1
.end method
