.class public Lcom/android/camera/uvfilter/GLRenderer1;
.super Ljava/lang/Object;
.source "GLRenderer1.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "filter_GLRenderer"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

.field private mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field private mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private mFilterId:I

.field private mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mHeight:I

.field private mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mOESTextureId:[I

.field private mTextureView:Landroid/view/TextureView;

.field private mTransformMatrix:[F

.field private mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 41
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 42
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 43
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 50
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTransformMatrix:[F

    .line 56
    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/uvfilter/GLRenderer1;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->initEGL()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/camera/uvfilter/GLRenderer1;)Lcom/android/camera/uvfilter/GPUImageRenderer;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/uvfilter/GLRenderer1;Lcom/android/camera/uvfilter/GPUImageRenderer;)Lcom/android/camera/uvfilter/GPUImageRenderer;
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/uvfilter/GLRenderer1;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/android/camera/uvfilter/GLRenderer1;->drawFrame()V

    return-void
.end method

.method private drawFrame()V
    .locals 6

    const-string v0, "drawFrame"

    const-string v1, "filter_GLRenderer"

    .line 154
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x8d65

    const/4 v2, 0x0

    .line 155
    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 156
    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    aget v3, v3, v2

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 157
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1

    .line 159
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v5, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v3, v4, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 160
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    const-string v0, "updateTexImage"

    .line 161
    invoke-static {v1, v0}, Lcom/android/camera/uvfilter/util/OpenGlUtils;->checkGlError(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTransformMatrix:[F

    invoke-virtual {v0, v3}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 164
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mWidth:I

    .line 165
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHeight:I

    .line 166
    iget v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mWidth:I

    invoke-static {v2, v2, v3, v0}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 167
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    if-eqz v0, :cond_0

    .line 168
    iget v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mFilterId:I

    invoke-virtual {v0, v2}, Lcom/android/camera/uvfilter/GPUImageRenderer;->setFilterId(I)V

    .line 169
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTransformMatrix:[F

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/uvfilter/GPUImageRenderer;->onFilterDraw([I[F)V

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v2, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "drawFrame "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private initEGL()V
    .locals 8

    const-string v0, "filter_GLRenderer"

    const-string v1, "initEGL"

    .line 96
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 98
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 99
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 107
    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v3, v0, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0xf

    new-array v4, v0, [I

    .line 112
    fill-array-data v4, :array_0

    const/4 v0, 0x1

    new-array v7, v0, [I

    .line 125
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v5, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v6, 0x1

    invoke-interface/range {v2 .. v7}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 129
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 134
    :cond_0
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v0, v6}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    const/16 v0, 0x3098

    const/16 v2, 0x3038

    .line 136
    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    aget-object v3, v3, v5

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 142
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v1, v2, :cond_2

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eq v0, v2, :cond_2

    .line 146
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v2, v1, v3, v3, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 147
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglMakeCurrent failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglCreateContext fail failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglChooseConfig failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 108
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglInitialize failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 100
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglGetDisplay failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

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

    const-string v0, "filter_GLRenderer"

    const-string v1, "destroy+"

    .line 198
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    monitor-enter v0

    .line 201
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 203
    invoke-virtual {v1, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 204
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->release()V

    .line 205
    iput-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 207
    :cond_0
    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_1

    const/4 v3, 0x3

    .line 208
    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 209
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    :try_start_1
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 213
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    .line 214
    iput-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandlerThread:Landroid/os/HandlerThread;

    .line 215
    iput-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandler:Landroid/os/Handler;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 220
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const-string p0, "filter_GLRenderer"

    const-string v0, "destroy-"

    .line 222
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    .line 209
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public destroyEGL()V
    .locals 5

    const-string v0, "destroyEGL+"

    const-string v1, "filter_GLRenderer"

    .line 226
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mGPUImageRenderer:Lcom/android/camera/uvfilter/GPUImageRenderer;

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {v0}, Lcom/android/camera/uvfilter/GPUImageRenderer;->destroy()V

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    if-eqz v0, :cond_1

    .line 231
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    const/4 v0, 0x0

    .line 232
    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    .line 234
    :cond_1
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v2, :cond_2

    .line 235
    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v2, v0, v3, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 238
    :cond_2
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 239
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 240
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    const-string p0, "destroyEGL-"

    .line 241
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public init(Landroid/view/TextureView;)V
    .locals 2

    const-string v0, "filter_GLRenderer"

    const-string v1, "init"

    .line 61
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mTextureView:Landroid/view/TextureView;

    .line 63
    invoke-static {}, Lcom/android/camera/uvfilter/util/OpenGlUtils;->createOESTextureObject()[I

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    .line 64
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "GLRenderer Thread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandlerThread:Landroid/os/HandlerThread;

    .line 65
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 66
    new-instance p1, Lcom/android/camera/uvfilter/GLRenderer1$1;

    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/android/camera/uvfilter/GLRenderer1$1;-><init>(Lcom/android/camera/uvfilter/GLRenderer1;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandler:Landroid/os/Handler;

    const/4 p0, 0x1

    .line 90
    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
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

    .line 480
    new-instance v0, Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    invoke-direct {v0}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;-><init>()V

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    .line 481
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->init(Ljava/util/List;III)V

    return-void
.end method

.method public initOESTexture()Landroid/graphics/SurfaceTexture;
    .locals 3

    .line 189
    iget-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 191
    :cond_0
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESTextureId:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 192
    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 193
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    const-string p1, "filter_GLRenderer"

    const-string v0, "onFrameAvailable"

    .line 183
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    const/4 p1, 0x2

    .line 185
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public update(I)V
    .locals 0

    .line 474
    iput p1, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mFilterId:I

    return-void
.end method

.method public update(Landroid/graphics/Bitmap;III)V
    .locals 0

    .line 496
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    if-eqz p0, :cond_0

    .line 498
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->update(Landroid/graphics/Bitmap;III)V

    return-void

    :cond_0
    const-string p0, "filter_GLRenderer"

    const-string p1, "update small preview class is err"

    .line 501
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateId(I)V
    .locals 0

    .line 486
    iget-object p0, p0, Lcom/android/camera/uvfilter/GLRenderer1;->mUVFilterSmallPreview:Lcom/android/camera/uvfilter/UVFilterSmallPreview;

    if-eqz p0, :cond_0

    .line 488
    invoke-virtual {p0, p1}, Lcom/android/camera/uvfilter/UVFilterSmallPreview;->updateId(I)V

    return-void

    :cond_0
    const-string p0, "filter_GLRenderer"

    const-string p1, "updateId small preview class is err"

    .line 491
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
