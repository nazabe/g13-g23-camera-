.class public Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;
.super Ljava/lang/Object;
.source "MorphoPanoramaImageFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;
    }
.end annotation


# static fields
.field public static FORMAT_JPGE:I = 0x1

.field public static FORMAT_NV21:I = 0x2

.field public static final MORPHO_YUV420_PLANAR:Ljava/lang/String; = "YUV420_PLANAR"

.field public static final MORPHO_YUV420_SEMIPLANAR:Ljava/lang/String; = "YUV420_SEMIPLANAR"

.field public static final MORPHO_YVU420_PLANAR:Ljava/lang/String; = "YVU420_PLANAR"

.field public static final MORPHO_YVU420_SEMIPLANAR:Ljava/lang/String; = "YVU420_SEMIPLANAR"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getByteBufferAddress(Ljava/nio/ByteBuffer;)J
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "buffer"
        }
    .end annotation

    const/4 v0, 0x1

    .line 34
    :try_start_0
    const-class v1, Ljava/nio/Buffer;

    const-string v2, "effectiveDirectAddress"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 35
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 36
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 41
    :catch_0
    :try_start_1
    const-class v1, Ljava/nio/Buffer;

    const-string v2, "address"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 42
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 43
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1

    return-wide v0

    :catch_1
    move-exception p0

    .line 45
    invoke-virtual {p0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static getImageFormat(JJ)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "uvBuffer",
            "vuBuffer"
        }
    .end annotation

    .line 0
    cmp-long p0, p0, p2

    if-lez p0, :cond_0

    const-string p0, "YVU420_SEMIPLANAR"

    return-object p0

    :cond_0
    const-string p0, "YUV420_SEMIPLANAR"

    return-object p0
.end method

.method public static getImageFormat(Landroid/media/Image;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    if-ne v0, v1, :cond_0

    const-string p0, "YUV420_PLANAR"

    return-object p0

    .line 74
    :cond_0
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 75
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p0

    const/4 v1, 0x2

    aget-object p0, p0, v1

    invoke-virtual {p0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 76
    invoke-static {v0}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getByteBufferAddress(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    invoke-static {p0}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getByteBufferAddress(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(JJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getImageFormat(Lcom/morphoinc/app/sdk/Camera2Image;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/CaptureImage;->getPixelStride()[I

    move-result-object v0

    const/4 v1, 0x1

    aget v0, v0, v1

    if-ne v0, v1, :cond_0

    const-string p0, "YUV420_PLANAR"

    return-object p0

    .line 85
    :cond_0
    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/CaptureImage;->getByteBuffer()[Ljava/nio/ByteBuffer;

    move-result-object v0

    aget-object v0, v0, v1

    .line 86
    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/CaptureImage;->getByteBuffer()[Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v1, 0x2

    aget-object p0, p0, v1

    .line 87
    invoke-static {v0}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getByteBufferAddress(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    invoke-static {p0}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getByteBufferAddress(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(JJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
