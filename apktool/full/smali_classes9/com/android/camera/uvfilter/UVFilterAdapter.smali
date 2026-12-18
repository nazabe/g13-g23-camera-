.class public Lcom/android/camera/uvfilter/UVFilterAdapter;
.super Ljava/lang/Object;
.source "UVFilterAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "filter_UVFilterAdapter"


# instance fields
.field private mGLRenderer:Lcom/android/camera/uvfilter/GLRenderer;

.field private mGLRenderer1:Lcom/android/camera/uvfilter/GLRenderer1;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-direct {v0, p1}, Lcom/android/camera/uvfilter/GLRenderer1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/uvfilter/UVFilterAdapter;->mGLRenderer1:Lcom/android/camera/uvfilter/GLRenderer1;

    return-void
.end method

.method private callbackData([IIII)V
    .locals 0

    .line 0
    return-void
.end method

.method private storeBitmapToFile(Landroid/graphics/Bitmap;I)V
    .locals 4

    .line 209
    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/DCIM/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 214
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, p0, p2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 215
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 216
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 224
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 220
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    const-string v0, "destroy+"

    const-string v1, "filter_UVFilterAdapter"

    .line 64
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object p0, p0, Lcom/android/camera/uvfilter/UVFilterAdapter;->mGLRenderer1:Lcom/android/camera/uvfilter/GLRenderer1;

    if-eqz p0, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->destroy()V

    goto :goto_0

    :cond_0
    const-string p0, "mGLRenderer = null"

    .line 71
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string p0, "destroy-"

    .line 73
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public destroySP()V
    .locals 0

    .line 0
    return-void
.end method

.method public init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;
    .locals 3

    const-string v0, "init"

    const-string v1, "filter_UVFilterAdapter"

    .line 34
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p0, "textureView = null"

    .line 37
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 40
    :cond_0
    iget-object v2, p0, Lcom/android/camera/uvfilter/UVFilterAdapter;->mGLRenderer1:Lcom/android/camera/uvfilter/GLRenderer1;

    if-nez v2, :cond_1

    const-string p0, "mGLRenderer = null"

    .line 42
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 45
    :cond_1
    invoke-virtual {v2, p1}, Lcom/android/camera/uvfilter/GLRenderer1;->init(Landroid/view/TextureView;)V

    .line 46
    iget-object p0, p0, Lcom/android/camera/uvfilter/UVFilterAdapter;->mGLRenderer1:Lcom/android/camera/uvfilter/GLRenderer1;

    invoke-virtual {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->initOESTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p0

    return-object p0
.end method

.method public init(Ljava/util/List;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/SurfaceView;",
            ">;III)V"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public update(I)V
    .locals 2

    const-string v0, "update"

    const-string v1, "filter_UVFilterAdapter"

    .line 51
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    iget-object p0, p0, Lcom/android/camera/uvfilter/UVFilterAdapter;->mGLRenderer1:Lcom/android/camera/uvfilter/GLRenderer1;

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/GLRenderer1;->update(I)V

    goto :goto_0

    :cond_0
    const-string p0, "mGLRenderer = null"

    .line 58
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public update([BIIII)V
    .locals 0

    .line 0
    return-void
.end method

.method public updateId(I)V
    .locals 0

    .line 0
    return-void
.end method
