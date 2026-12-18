.class Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;
.super Ljava/lang/Object;
.source "ConvertFromYuv420.java"

# interfaces
.implements Lcom/morphoinc/util/IImage2BytesConverter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/util/ConvertFromYuv420;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConvertFromYuv420Null"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/morphoinc/util/ConvertFromYuv420;


# direct methods
.method private constructor <init>(Lcom/morphoinc/util/ConvertFromYuv420;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;->this$0:Lcom/morphoinc/util/ConvertFromYuv420;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/morphoinc/util/ConvertFromYuv420;Lcom/morphoinc/util/ConvertFromYuv420$1;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;-><init>(Lcom/morphoinc/util/ConvertFromYuv420;)V

    return-void
.end method


# virtual methods
.method public image2bytes(Landroid/media/Image;)[B
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 33
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    const/4 v6, 0x2

    aget-object v5, v5, v6

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v3, v5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "ImageFormat.YUV_420_888 RowStride [%d][%d][%d]"

    invoke-static {v0, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Camera2App"

    invoke-static {v3, v1}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v4, v5, v4

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "ImageFormat.YUV_420_888 PixelStride [%d][%d][%d]"

    invoke-static {v0, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/morphoinc/app/LogFilter;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-static {p1}, Lcom/morphoinc/app/sdk/MorphoPanoramaImageFormat;->getImageFormat(Landroid/media/Image;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "YUV420_PLANAR"

    .line 37
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 38
    iget-object v0, p0, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;->this$0:Lcom/morphoinc/util/ConvertFromYuv420;

    new-instance v1, Lcom/morphoinc/util/ConvertFromYuv420Planar;

    invoke-direct {v1}, Lcom/morphoinc/util/ConvertFromYuv420Planar;-><init>()V

    invoke-static {v0, v1}, Lcom/morphoinc/util/ConvertFromYuv420;->access$102(Lcom/morphoinc/util/ConvertFromYuv420;Lcom/morphoinc/util/IImage2BytesConverter;)Lcom/morphoinc/util/IImage2BytesConverter;

    goto :goto_0

    :cond_0
    const-string v1, "YUV420_SEMIPLANAR"

    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    iget-object v0, p0, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;->this$0:Lcom/morphoinc/util/ConvertFromYuv420;

    new-instance v1, Lcom/morphoinc/util/ConvertFromYuv420SemiPlanar;

    invoke-direct {v1}, Lcom/morphoinc/util/ConvertFromYuv420SemiPlanar;-><init>()V

    invoke-static {v0, v1}, Lcom/morphoinc/util/ConvertFromYuv420;->access$102(Lcom/morphoinc/util/ConvertFromYuv420;Lcom/morphoinc/util/IImage2BytesConverter;)Lcom/morphoinc/util/IImage2BytesConverter;

    goto :goto_0

    :cond_1
    const-string v1, "YVU420_SEMIPLANAR"

    .line 41
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 42
    iget-object v0, p0, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;->this$0:Lcom/morphoinc/util/ConvertFromYuv420;

    new-instance v1, Lcom/morphoinc/util/ConvertFromYvu420SemiPlanar;

    invoke-direct {v1}, Lcom/morphoinc/util/ConvertFromYvu420SemiPlanar;-><init>()V

    invoke-static {v0, v1}, Lcom/morphoinc/util/ConvertFromYuv420;->access$102(Lcom/morphoinc/util/ConvertFromYuv420;Lcom/morphoinc/util/IImage2BytesConverter;)Lcom/morphoinc/util/IImage2BytesConverter;

    .line 47
    :goto_0
    iget-object p0, p0, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;->this$0:Lcom/morphoinc/util/ConvertFromYuv420;

    invoke-static {p0}, Lcom/morphoinc/util/ConvertFromYuv420;->access$100(Lcom/morphoinc/util/ConvertFromYuv420;)Lcom/morphoinc/util/IImage2BytesConverter;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/morphoinc/util/IImage2BytesConverter;->image2bytes(Landroid/media/Image;)[B

    move-result-object p0

    return-object p0

    :cond_2
    new-array p0, v2, [B

    return-object p0
.end method
