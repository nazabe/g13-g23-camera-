.class public Lcom/morphoinc/utils/VideoRec/VideoRecorder;
.super Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;
.source "VideoRecorder.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MORPHO"


# instance fields
.field private mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

.field private mShader:Lcom/morphoinc/utils/render/ShaderHelper;


# direct methods
.method public constructor <init>(IIIFLjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "bitrate",
            "frame_rate",
            "output_path"
        }
    .end annotation

    const v5, 0x7f000789

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 22
    invoke-direct/range {v0 .. v6}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;-><init>(IIIFILjava/lang/String;)V

    const/4 p1, 0x0

    .line 19
    iput-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mShader:Lcom/morphoinc/utils/render/ShaderHelper;

    const-string p1, "VideoRecorder enter"

    const-string p2, "MORPHO"

    .line 23
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object p1

    .line 25
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentDisplay()Landroid/opengl/EGLDisplay;

    move-result-object p3

    const/16 p4, 0x305a

    .line 26
    invoke-static {p4}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object p4

    const/16 p5, 0x3059

    .line 27
    invoke-static {p5}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object p5

    .line 29
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {p3, v0, v0, v1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 32
    new-instance v0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->mSurface:Landroid/view/Surface;

    invoke-direct {v0, v1, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;-><init>(Landroid/view/Surface;Landroid/opengl/EGLContext;)V

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    .line 34
    invoke-virtual {v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->makeCurrent()V

    .line 35
    new-instance v0, Lcom/morphoinc/utils/render/ShaderHelper;

    invoke-direct {v0}, Lcom/morphoinc/utils/render/ShaderHelper;-><init>()V

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mShader:Lcom/morphoinc/utils/render/ShaderHelper;

    const/4 v1, 0x0

    .line 36
    invoke-virtual {v0, v1}, Lcom/morphoinc/utils/render/ShaderHelper;->initShader(I)V

    .line 37
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->unbind()V

    .line 39
    invoke-static {p3, p5, p4, p1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    const-string p0, "VideoRecorder exit"

    .line 40
    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public encodeFrame(JI)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "timestamp",
            "texid"
        }
    .end annotation

    .line 45
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v0

    .line 46
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v1

    const/16 v2, 0x305a

    .line 47
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object v2

    const/16 v3, 0x3059

    .line 48
    invoke-static {v3}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object v3

    .line 50
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {v4}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->makeCurrent()V

    const/4 v4, 0x0

    .line 52
    invoke-super {p0, v4}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->drainEncoder(Z)V

    .line 54
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mShader:Lcom/morphoinc/utils/render/ShaderHelper;

    const/4 v5, 0x0

    invoke-virtual {v4, p3, v5}, Lcom/morphoinc/utils/render/ShaderHelper;->renderTexture(ILandroid/graphics/Rect;)V

    .line 56
    iget-object p3, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {p3, p1, p2}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->setPresentationTime(J)V

    .line 57
    iget-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->swapBuffers()V

    .line 58
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->unbind()V

    .line 60
    invoke-static {v1, v3, v2, v0}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    return-void
.end method

.method public end()V
    .locals 6

    .line 65
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v0

    .line 66
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v1

    const/16 v2, 0x305a

    .line 67
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object v2

    const/16 v3, 0x3059

    .line 68
    invoke-static {v3}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object v3

    .line 69
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {v4}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->unbind()V

    const-string v4, "end process start..."

    const-string v5, "MORPHO"

    .line 70
    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    invoke-virtual {v4}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->makeCurrent()V

    const/4 v4, 0x1

    .line 72
    invoke-super {p0, v4}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->drainEncoder(Z)V

    .line 73
    invoke-super {p0}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->releaseEncoder()V

    .line 75
    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    if-eqz v4, :cond_0

    .line 76
    invoke-virtual {v4}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->release()V

    const/4 v4, 0x0

    .line 77
    iput-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder;->mInputSurface:Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;

    :cond_0
    const-string p0, "record ended!!!!"

    .line 79
    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-static {v1, v3, v2, v0}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    return-void
.end method

.method public bridge synthetic getOutputFilePath()Ljava/lang/String;
    .locals 0

    .line 15
    invoke-super {p0}, Lcom/morphoinc/utils/VideoRec/BaseVideoRecoder;->getOutputFilePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
