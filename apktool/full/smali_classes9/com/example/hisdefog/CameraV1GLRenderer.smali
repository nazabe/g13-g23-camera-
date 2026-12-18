.class public Lcom/example/hisdefog/CameraV1GLRenderer;
.super Ljava/lang/Object;
.source "CameraV1GLRenderer.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# static fields
.field private static final MSG_DEINIT:I = 0x3

.field private static final MSG_INIT:I = 0x1

.field private static final MSG_RENDER:I = 0x2

.field private static final TAG:Ljava/lang/String; = "CameraV1GLRenderer"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDataBuffer:Ljava/nio/FloatBuffer;

.field private mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

.field private mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field private mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private mFilterEngine:Lcom/example/hisdefog/FilterEngine;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mOESTextureId:[I

.field private mShaderProgram:I

.field private mTextureView:Landroid/view/TextureView;

.field private para:[F

.field private transformMatrix:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mShaderProgram:I

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 34
    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->transformMatrix:[F

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 37
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 38
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 39
    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 46
    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->para:[F

    .line 48
    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/example/hisdefog/CameraV1GLRenderer;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->initEGL()V

    return-void
.end method

.method static synthetic access$100(Lcom/example/hisdefog/CameraV1GLRenderer;)Lcom/example/hisdefog/FilterEngine;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mFilterEngine:Lcom/example/hisdefog/FilterEngine;

    return-object p0
.end method

.method static synthetic access$102(Lcom/example/hisdefog/CameraV1GLRenderer;Lcom/example/hisdefog/FilterEngine;)Lcom/example/hisdefog/FilterEngine;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mFilterEngine:Lcom/example/hisdefog/FilterEngine;

    return-object p1
.end method

.method static synthetic access$200(Lcom/example/hisdefog/CameraV1GLRenderer;)[I
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESTextureId:[I

    return-object p0
.end method

.method static synthetic access$300(Lcom/example/hisdefog/CameraV1GLRenderer;)Landroid/content/Context;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$402(Lcom/example/hisdefog/CameraV1GLRenderer;Ljava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mDataBuffer:Ljava/nio/FloatBuffer;

    return-object p1
.end method

.method static synthetic access$502(Lcom/example/hisdefog/CameraV1GLRenderer;I)I
    .locals 0

    .line 24
    iput p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mShaderProgram:I

    return p1
.end method

.method static synthetic access$600(Lcom/example/hisdefog/CameraV1GLRenderer;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->drawFrame()V

    return-void
.end method

.method private drawFrame()V
    .locals 4

    .line 144
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 146
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->transformMatrix:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v3, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 149
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/16 v0, 0x4000

    .line 150
    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 151
    invoke-static {v0, v0, v1, v1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 152
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mFilterEngine:Lcom/example/hisdefog/FilterEngine;

    if-eqz v0, :cond_1

    .line 153
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->transformMatrix:[F

    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->para:[F

    invoke-virtual {v0, v1, v2}, Lcom/example/hisdefog/FilterEngine;->drawTexture([F[F)V

    .line 154
    :cond_1
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    return-void
.end method

.method private initEGL()V
    .locals 8

    .line 85
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 88
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 89
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 97
    iget-object v3, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v3, v0, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0xf

    new-array v4, v0, [I

    .line 102
    fill-array-data v4, :array_0

    const/4 v0, 0x1

    new-array v7, v0, [I

    .line 115
    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v5, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v6, 0x1

    invoke-interface/range {v2 .. v7}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 118
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 123
    :cond_0
    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v0, v6}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    const/16 v0, 0x3098

    const/16 v2, 0x3038

    .line 126
    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    .line 130
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLConfig:[Ljavax/microedition/khronos/egl/EGLConfig;

    aget-object v3, v3, v5

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 132
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v1, v2, :cond_2

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eq v0, v2, :cond_2

    .line 136
    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v2, v1, v3, v3, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 137
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglMakeCurrent failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglCreateContext fail failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 116
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglChooseConfig failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 98
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglInitialize failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 90
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "eglGetDisplay failed! "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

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
.method public destory()V
    .locals 4

    .line 194
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    monitor-enter v0

    .line 196
    :try_start_0
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 198
    invoke-virtual {v1, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 199
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->release()V

    .line 200
    iput-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 202
    :cond_0
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_1

    const/4 v3, 0x3

    .line 203
    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 204
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    :try_start_1
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 208
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    .line 209
    iput-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    .line 210
    iput-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandler:Landroid/os/Handler;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 215
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void

    :catchall_0
    move-exception p0

    .line 204
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public destroyEGL()V
    .locals 4

    .line 175
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 176
    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v0, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 181
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 182
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 183
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mFilterEngine:Lcom/example/hisdefog/FilterEngine;

    if-eqz v0, :cond_1

    .line 185
    invoke-virtual {v0}, Lcom/example/hisdefog/FilterEngine;->destroy()V

    const/4 v0, 0x0

    .line 186
    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mFilterEngine:Lcom/example/hisdefog/FilterEngine;

    .line 188
    :cond_1
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESTextureId:[I

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 189
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESTextureId:[I

    const/4 v0, -0x1

    aput v0, p0, v2

    return-void
.end method

.method public init(Landroid/view/TextureView;)Landroid/graphics/SurfaceTexture;
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->para:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    aput v2, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    .line 53
    aput v1, v0, v2

    .line 54
    invoke-static {}, Lcom/example/hisdefog/Utils;->createOESTextureObject()[I

    move-result-object v0

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESTextureId:[I

    .line 55
    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mTextureView:Landroid/view/TextureView;

    .line 57
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "Renderer Thread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    .line 58
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 59
    new-instance p1, Lcom/example/hisdefog/CameraV1GLRenderer$1;

    iget-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/example/hisdefog/CameraV1GLRenderer$1;-><init>(Lcom/example/hisdefog/CameraV1GLRenderer;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandler:Landroid/os/Handler;

    .line 80
    invoke-virtual {p1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 81
    invoke-virtual {p0}, Lcom/example/hisdefog/CameraV1GLRenderer;->initOESTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p0

    return-object p0
.end method

.method public initOESTexture()Landroid/graphics/SurfaceTexture;
    .locals 3

    .line 165
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESTextureId:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 166
    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 167
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 159
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    const/4 p1, 0x2

    .line 160
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public setPara([F)V
    .locals 2

    .line 171
    iget-object p0, p0, Lcom/example/hisdefog/CameraV1GLRenderer;->para:[F

    const/4 v0, 0x0

    aget v1, p1, v0

    aput v1, p0, v0

    const/4 v0, 0x1

    .line 172
    aget p1, p1, v0

    aput p1, p0, v0

    return-void
.end method
