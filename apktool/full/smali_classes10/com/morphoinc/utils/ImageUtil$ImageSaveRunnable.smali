.class Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;
.super Ljava/lang/Object;
.source "ImageUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/utils/ImageUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ImageSaveRunnable"
.end annotation


# instance fields
.field buffer:Ljava/nio/ByteBuffer;

.field solutionname:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/media/Image;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "img"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    .line 78
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 79
    iget-object v3, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 81
    iput-object p1, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->solutionname:Ljava/lang/String;

    .line 82
    iput-object p1, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->title:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/media/Image;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "img",
            "solutionname",
            "title"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    .line 69
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 70
    iget-object v3, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 72
    :cond_0
    iput-object p2, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->solutionname:Ljava/lang/String;

    .line 73
    iput-object p3, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->title:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "buffer"
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "buffer",
            "solutionname",
            "title"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    .line 91
    iput-object p2, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->solutionname:Ljava/lang/String;

    .line 92
    iput-object p3, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->title:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 97
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->solutionname:Ljava/lang/String;

    iget-object v2, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->title:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/morphoinc/utils/ImageUtil;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 99
    :try_start_0
    iget-object v1, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 100
    iget-object p0, p0, Lcom/morphoinc/utils/ImageUtil$ImageSaveRunnable;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p0, v0}, Lcom/morphoinc/utils/FileUtil;->writeByteArrayToFile([BLjava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 102
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
