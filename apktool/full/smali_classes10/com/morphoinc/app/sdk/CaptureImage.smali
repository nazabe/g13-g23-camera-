.class public abstract Lcom/morphoinc/app/sdk/CaptureImage;
.super Ljava/lang/Object;
.source "CaptureImage.java"


# instance fields
.field final mByteBuffer:[Ljava/nio/ByteBuffer;

.field private mExposureTime:J

.field protected mHeight:I

.field protected mImage:Landroid/media/Image;

.field protected mImageFormat:Ljava/lang/String;

.field private mImagePlane:[Landroid/media/Image$Plane;

.field private mImageTimeStamp:J

.field final mPixelStride:[I

.field private mRaw:[B

.field private mRollingShutterSkew:J

.field final mRowStride:[I

.field private mSensitivity:I

.field private mSensorTimeStamp:J

.field protected mWidth:I


# direct methods
.method constructor <init>(Landroid/media/Image;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/nio/ByteBuffer;

    .line 21
    iput-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mByteBuffer:[Ljava/nio/ByteBuffer;

    new-array v1, v0, [I

    .line 22
    iput-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRowStride:[I

    new-array v0, v0, [I

    .line 23
    iput-object v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mPixelStride:[I

    .line 33
    iput-object p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImage:Landroid/media/Image;

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 34
    iput-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRaw:[B

    if-eqz p1, :cond_0

    .line 35
    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    :goto_0
    iput-wide v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImageTimeStamp:J

    .line 36
    invoke-virtual {p0, v0}, Lcom/morphoinc/app/sdk/CaptureImage;->setSensitivity(I)V

    const-wide/16 v1, 0x0

    .line 37
    invoke-virtual {p0, v1, v2}, Lcom/morphoinc/app/sdk/CaptureImage;->setExposureTime(J)V

    .line 38
    invoke-virtual {p0, v1, v2}, Lcom/morphoinc/app/sdk/CaptureImage;->setRollingShutterSkew(J)V

    .line 39
    invoke-virtual {p0, v1, v2}, Lcom/morphoinc/app/sdk/CaptureImage;->setSensorTimeStamp(J)V

    if-eqz p1, :cond_1

    .line 41
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    iput-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImagePlane:[Landroid/media/Image$Plane;

    .line 42
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mWidth:I

    .line 43
    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mHeight:I

    .line 44
    iget-object p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImage:Landroid/media/Image;

    invoke-static {p1}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(Landroid/media/Image;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImageFormat:Ljava/lang/String;

    .line 46
    :goto_1
    iget-object p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mByteBuffer:[Ljava/nio/ByteBuffer;

    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 47
    iget-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImagePlane:[Landroid/media/Image$Plane;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    aput-object v1, p1, v0

    .line 48
    iget-object p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRowStride:[I

    iget-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImagePlane:[Landroid/media/Image$Plane;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v1

    aput v1, p1, v0

    .line 49
    iget-object p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mPixelStride:[I

    iget-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImagePlane:[Landroid/media/Image$Plane;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v1

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method constructor <init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "yBuffer",
            "uBuffer",
            "vBuffer",
            "yRowStride",
            "uRowStride",
            "vRowStride",
            "yPixelStride",
            "uPixelStride",
            "vPixelStride"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/nio/ByteBuffer;

    .line 21
    iput-object v1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mByteBuffer:[Ljava/nio/ByteBuffer;

    new-array v2, v0, [I

    .line 22
    iput-object v2, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRowStride:[I

    new-array v0, v0, [I

    .line 23
    iput-object v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mPixelStride:[I

    const/4 v3, 0x0

    .line 57
    iput-object v3, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImage:Landroid/media/Image;

    const/4 v3, 0x0

    new-array v4, v3, [B

    .line 58
    iput-object v4, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRaw:[B

    .line 59
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImageTimeStamp:J

    .line 60
    invoke-virtual {p0, v3}, Lcom/morphoinc/app/sdk/CaptureImage;->setSensitivity(I)V

    const-wide/16 v4, 0x0

    .line 61
    invoke-virtual {p0, v4, v5}, Lcom/morphoinc/app/sdk/CaptureImage;->setExposureTime(J)V

    .line 62
    invoke-virtual {p0, v4, v5}, Lcom/morphoinc/app/sdk/CaptureImage;->setRollingShutterSkew(J)V

    .line 63
    invoke-virtual {p0, v4, v5}, Lcom/morphoinc/app/sdk/CaptureImage;->setSensorTimeStamp(J)V

    aput-object p1, v1, v3

    const/4 p0, 0x1

    aput-object p2, v1, p0

    const/4 p1, 0x2

    aput-object p3, v1, p1

    aput p4, v2, v3

    aput p5, v2, p0

    aput p6, v2, p1

    aput p7, v0, v3

    aput p8, v0, p0

    aput p9, v0, p1

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImage:Landroid/media/Image;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImage:Landroid/media/Image;

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 90
    iput-object v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRaw:[B

    return-void
.end method

.method public getByteBuffer()[Ljava/nio/ByteBuffer;
    .locals 0

    .line 145
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mByteBuffer:[Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public getExposureTime()J
    .locals 2

    .line 110
    iget-wide v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mExposureTime:J

    return-wide v0
.end method

.method public abstract getHeight()I
.end method

.method public abstract getImageFormat()Ljava/lang/String;
.end method

.method public getImagePlane()[Landroid/media/Image$Plane;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImagePlane:[Landroid/media/Image$Plane;

    return-object p0
.end method

.method public getPixelStride()[I
    .locals 0

    .line 153
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mPixelStride:[I

    return-object p0
.end method

.method public getRollingShutterSkew()J
    .locals 2

    .line 118
    iget-wide v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRollingShutterSkew:J

    return-wide v0
.end method

.method public getRowStride()[I
    .locals 0

    .line 149
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRowStride:[I

    return-object p0
.end method

.method public getSensitivity()I
    .locals 0

    .line 102
    iget p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mSensitivity:I

    return p0
.end method

.method public getSensorTimeStamp()J
    .locals 2

    .line 126
    iget-wide v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mSensorTimeStamp:J

    return-wide v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 94
    iget-wide v0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImageTimeStamp:J

    return-wide v0
.end method

.method public abstract getWidth()I
.end method

.method public image()Landroid/media/Image;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImage:Landroid/media/Image;

    return-object p0
.end method

.method public raw()[B
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRaw:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public setExposureTime(J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 106
    iput-wide p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mExposureTime:J

    return-void
.end method

.method public setRollingShutterSkew(J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 114
    iput-wide p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mRollingShutterSkew:J

    return-void
.end method

.method public setSensitivity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 98
    iput p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mSensitivity:I

    return-void
.end method

.method public setSensorTimeStamp(J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 122
    iput-wide p1, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mSensorTimeStamp:J

    return-void
.end method
