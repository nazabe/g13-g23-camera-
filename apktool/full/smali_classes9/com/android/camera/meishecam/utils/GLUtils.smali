.class public Lcom/android/camera/meishecam/utils/GLUtils;
.super Ljava/lang/Object;
.source "GLUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createBitmapFromGLSurface(IILjavax/microedition/khronos/opengles/GL10;)Landroid/graphics/Bitmap;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/OutOfMemoryError;
        }
    .end annotation

    mul-int v0, p0, p1

    .line 34
    new-array v1, v0, [I

    .line 35
    new-array v0, v0, [I

    .line 36
    invoke-static {v1}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object v9

    const/4 v10, 0x0

    .line 37
    invoke-virtual {v9, v10}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    move-object v2, p2

    move v5, p0

    move v6, p1

    .line 40
    :try_start_0
    invoke-interface/range {v2 .. v9}, Ljavax/microedition/khronos/opengles/GL10;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    move p2, v10

    :goto_0
    if-ge p2, p1, :cond_1

    mul-int v2, p2, p0

    sub-int v3, p1, p2

    add-int/lit8 v3, v3, -0x1

    mul-int/2addr v3, p0

    move v4, v10

    :goto_1
    if-ge v4, p0, :cond_0

    add-int v5, v2, v4

    .line 48
    aget v5, v1, v5

    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v7, v5, 0x10

    const/high16 v8, 0xff0000

    and-int/2addr v7, v8

    const v8, -0xff0100

    and-int/2addr v5, v8

    or-int/2addr v5, v7

    or-int/2addr v5, v6

    add-int v6, v3, v4

    .line 52
    aput v5, v0, v6
    :try_end_0
    .catch Landroid/opengl/GLException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 58
    :cond_1
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p0, p1, p2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createGlTexture(II)I
    .locals 1

    const/4 p0, 0x1

    new-array p1, p0, [I

    const/4 v0, 0x0

    .line 19
    invoke-static {p0, p1, v0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const-string p0, "Texture generate"

    .line 20
    invoke-static {p0}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    aget p0, p1, v0

    return p0
.end method

.method public static destroyGlTexture(I)V
    .locals 2

    if-gtz p0, :cond_0

    return-void

    .line 29
    :cond_0
    filled-new-array {p0}, [I

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 30
    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    return-void
.end method
