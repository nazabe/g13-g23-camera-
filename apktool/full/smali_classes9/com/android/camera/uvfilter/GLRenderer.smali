.class public Lcom/android/camera/uvfilter/GLRenderer;
.super Ljava/lang/Object;
.source "GLRenderer.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "GLRenderer"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

.field private mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field private mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

.field private mHeight:I

.field private mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mOESTextureId:[I

.field private mTextureView:Landroid/view/TextureView;

.field private mTransformMatrix:[F

.field private mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

.field private mWidth:I

.field private shaderUtil:Lcom/android/camera/uvfilter/filters/ShaderUtil;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 37
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 38
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 39
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 45
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTransformMatrix:[F

    .line 51
    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mContext:Landroid/content/Context;

    return-void
.end method

.method private drawFrame()V
    .locals 4

    .line 132
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1

    .line 133
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 134
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTransformMatrix:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 137
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 138
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mWidth:I

    .line 139
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mHeight:I

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "drawFrame textureView width "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLRenderer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "drawFrame textureView height "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mHeight:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mWidth:I

    iget v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mHeight:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 143
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    if-eqz v0, :cond_0

    .line 144
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESTextureId:[I

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTransformMatrix:[F

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/uvfilter/GPUImageRenderer;->onFilterDraw([I[F)V

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    :cond_1
    return-void
.end method

.method private initEGL()V
    .locals 8

    const-string v0, "GLRenderer"

    const-string v1, "initEGL"

    .line 73
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 75
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 76
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 84
    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v3, v0, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0xf

    new-array v4, v0, [I

    .line 89
    fill-array-data v4, :array_0

    const/4 v0, 0x1

    new-array v7, v0, [I

    .line 102
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v5, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v6, 0x1

    invoke-interface/range {v2 .. v7}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 106
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v0, v6}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    const/16 v0, 0x3098

    const/16 v2, 0x3038

    .line 114
    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    .line 118
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    aget-object v3, v3, v5

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 120
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v1, v2, :cond_2

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eq v0, v2, :cond_2

    .line 124
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v2, v1, v3, v3, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 125
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglMakeCurrent failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglCreateContext fail failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglChooseConfig failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglInitialize failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglGetDisplay failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3020
        0x20
        0x3040
        0x4
        0x3033
        0x4
        0x3038
    .end array-data
.end method


# virtual methods
.method public destroy()V
    .locals 4

    .line 167
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->destroy()V

    .line 169
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/GLRenderer;->destroyEGL()V

    .line 170
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESTextureId:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 171
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 172
    iput-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESTextureId:[I

    .line 174
    :cond_1
    iput-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-void
.end method

.method public destroyEGL()V
    .locals 4

    const-string v0, "GLRenderer"

    const-string v1, "destroyEGL"

    .line 178
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 180
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v0, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 184
    :cond_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 185
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 186
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    return-void
.end method

.method public init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;
    .locals 2

    .line 56
    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mTextureView:Landroid/view/TextureView;

    .line 57
    invoke-virtual {p1}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mWidth:I

    .line 58
    invoke-virtual {p1}, Landroid/view/TextureView;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mHeight:I

    .line 59
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "init textureView width "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mWidth:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GLRenderer"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "init textureView height "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mHeight:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-static {}, Lcom/android/camera/uvfilter/util/OpenGlUtils;->createTextureID()[I

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESTextureId:[I

    .line 62
    invoke-direct {p0}, Lcom/android/camera/uvfilter/GLRenderer;->initEGL()V

    .line 63
    new-instance p1, Lcom/android/camera/uvfilter/filters/ShaderUtil;

    invoke-direct {p1}, Lcom/android/camera/uvfilter/filters/ShaderUtil;-><init>()V

    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->shaderUtil:Lcom/android/camera/uvfilter/filters/ShaderUtil;

    .line 64
    new-instance p1, Lcom/android/camera/uvfilter/GPUImageRenderer;

    invoke-direct {p1}, Lcom/android/camera/uvfilter/GPUImageRenderer;-><init>()V

    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    .line 65
    iget v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mWidth:I

    iget v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mHeight:I

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->setViewSize(II)V

    .line 66
    iget-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    new-instance v0, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;

    invoke-direct {v0}, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilter(Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V

    .line 67
    invoke-virtual {p0}, Lcom/android/camera/uvfilter/GLRenderer;->initOESTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p0

    return-object p0
.end method

.method public init(Ljava/util/List;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/SurfaceView;",
            ">;III)V"
        }
    .end annotation

    .line 431
    new-instance v0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    invoke-direct {v0}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;-><init>()V

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    .line 432
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->init(Ljava/util/List;III)V

    return-void
.end method

.method public initOESTexture()Landroid/graphics/SurfaceTexture;
    .locals 3

    .line 157
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESTextureId:[I

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 159
    :cond_0
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESTextureId:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 160
    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 161
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Lcom/android/camera/uvfilter/GLRenderer;->drawFrame()V

    return-void
.end method

.method public update(I)V
    .locals 2

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLRenderer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-ltz p1, :cond_0

    const/16 v0, 0x64

    if-ge p1, v0, :cond_0

    .line 420
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->shaderUtil:Lcom/android/camera/uvfilter/filters/ShaderUtil;

    if-eqz p0, :cond_1

    .line 421
    new-instance v1, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;

    iget-object p0, p0, Lcom/android/camera/uvfilter/filters/ShaderUtil;->shaderList:[Ljava/lang/String;

    aget-object p0, p0, p1

    const-string p1, "attribute vec4 position;\nattribute vec4 inputTextureCoordinate;\n \nvarying vec2 textureCoordinate;\nuniform mat4 matrix;\nuniform mat4 positionMatrix;\n \nvoid main()\n{\n    gl_Position = positionMatrix*position;\n    textureCoordinate = (matrix*inputTextureCoordinate).xy;\n}"

    invoke-direct {v1, p1, p0}, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilter(Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V

    goto :goto_0

    .line 423
    :cond_0
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    if-eqz p0, :cond_1

    .line 424
    new-instance p1, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;

    invoke-direct {p1}, Lcom/android/camera/uvfilter/filters/GPUImageOESFilter;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilter(Lcom/android/camera/uvfilter/filters/GPUImageFilter;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public update(Landroid/graphics/Bitmap;III)V
    .locals 0

    .line 447
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    if-eqz p0, :cond_0

    .line 449
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->update(Landroid/graphics/Bitmap;III)V

    return-void

    :cond_0
    const-string p0, "GLRenderer"

    const-string p1, "update small preview class is err"

    .line 452
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateId(I)V
    .locals 0

    .line 437
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer;->mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    if-eqz p0, :cond_0

    .line 439
    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->updateId(I)V

    return-void

    :cond_0
    const-string p0, "GLRenderer"

    const-string p1, "updateId small preview class is err"

    .line 442
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
