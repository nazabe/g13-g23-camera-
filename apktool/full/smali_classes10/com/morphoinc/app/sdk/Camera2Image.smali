.class public Lcom/morphoinc/app/sdk/Camera2Image;
.super Lcom/morphoinc/app/sdk/CaptureImage;
.source "Camera2Image.java"


# direct methods
.method public constructor <init>(Landroid/media/Image;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/CaptureImage;-><init>(Landroid/media/Image;)V

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)V
    .locals 0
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

    .line 14
    invoke-direct/range {p0 .. p9}, Lcom/morphoinc/app/sdk/CaptureImage;-><init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)V

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 0

    .line 30
    iget p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mHeight:I

    return p0
.end method

.method public getImageFormat()Ljava/lang/String;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mImageFormat:Ljava/lang/String;

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    .line 25
    iget p0, p0, Lcom/morphoinc/app/sdk/CaptureImage;->mWidth:I

    return p0
.end method
