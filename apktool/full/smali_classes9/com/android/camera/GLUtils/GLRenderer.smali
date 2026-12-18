.class public Lcom/android/camera/GLUtils/GLRenderer;
.super Ljava/lang/Object;
.source "GLRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;
    }
.end annotation


# static fields
.field private static final EGL_CONTEXT_CLIENT_VERSION:I = 0x3098

.field private static final EGL_OPENGL_ES2_BIT:I = 0x4

.field private static final STATE_DESTROYING:I = -0x1

.field private static final STATE_RUNNING:I = 0x0

.field private static TAG:Ljava/lang/String; = "MOTOCAM__GLRenderer"


# instance fields
.field private cameraFilter:Lcom/android/camera/GLUtils/CameraFilter;

.field private cameraFilter_2:Lcom/android/camera/GLUtils/CameraFilter;

.field private fusionFilter:Lcom/android/camera/GLUtils/FusionFilter;

.field private mContext:Landroid/content/Context;

.field private mCurrentCamera:I

.field private mCurrentLayout:Ljava/lang/String;

.field mEglConfig:[Landroid/opengl/EGLConfig;

.field private mEglContext:Landroid/opengl/EGLContext;

.field private mEglDisplay:Landroid/opengl/EGLDisplay;

.field private mEglRecordSurface:Landroid/opengl/EGLSurface;

.field private mEglSurface:Landroid/opengl/EGLSurface;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mHeight:I

.field private mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

.field private mOESTextureId:[I

.field private mOESTextureId_2:[I

.field private mProgramObject:I

.field private mRecordEnabled:Z

.field private mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

.field private mSSTextureBuffer:Ljava/nio/FloatBuffer;

.field mSmallViewCurrentBottom:I

.field mSmallViewCurrentLeft:I

.field mSmallViewCurrentRight:I

.field mSmallViewCurrentTop:I

.field private mState:I

.field private mSwap:Ljava/lang/String;

.field private mSyncObject:Ljava/lang/Object;

.field private mTexID:I

.field private mTextureBuffer:Ljava/nio/FloatBuffer;

.field public mTextureViewSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mTransformMatrix:[F

.field private mVertexBuffer:Ljava/nio/FloatBuffer;

.field private mWidth:I

.field private recordScreenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

.field private screenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

.field private textureId:I

.field private textureId_2:I

.field private textureId_3:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 41
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTransformMatrix:[F

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSwap:Ljava/lang/String;

    .line 55
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const/4 v1, 0x1

    .line 56
    iput v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentCamera:I

    .line 59
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureViewSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const/4 v0, -0x1

    .line 60
    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId:I

    .line 61
    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_2:I

    .line 62
    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_3:I

    .line 67
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_LEFT:I

    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentLeft:I

    .line 68
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_RIGHT:I

    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentRight:I

    .line 69
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_TOP:I

    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentTop:I

    .line 70
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->SMALL_VIEW_START_BOTTOM:I

    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentBottom:I

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRecordEnabled:Z

    .line 80
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSyncObject:Ljava/lang/Object;

    .line 110
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 113
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    .line 114
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    new-array v0, v1, [Landroid/opengl/EGLConfig;

    .line 115
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglConfig:[Landroid/opengl/EGLConfig;

    .line 120
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mContext:Landroid/content/Context;

    .line 121
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "GLRender Thread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    .line 122
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 123
    new-instance p1, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;-><init>(Lcom/android/camera/GLUtils/GLRenderer;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/GLUtils/GLRenderer;)Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    return-object p0
.end method

.method private initOESTexture_1()V
    .locals 4

    .line 135
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-nez v0, :cond_0

    .line 136
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] initOESTexture_1 E:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    invoke-static {}, Lcom/android/camera/GLUtils/OpenGLUtils;->createOESTextureObject()[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    .line 138
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[DualView] initOESTexture_2 mOESTextureId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    aget v1, v1, v3

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 140
    new-instance v1, Lcom/android/camera/GLUtils/GLRenderer$1;

    invoke-direct {v1, p0}, Lcom/android/camera/GLUtils/GLRenderer$1;-><init>(Lcom/android/camera/GLUtils/GLRenderer;)V

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 148
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] initOESTexture_1 X:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_0
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[DualView] initOESTexture_1 mCurrentLayout = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const-string v1, "PIP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const/16 v0, 0x500

    const/16 v1, 0x2d0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    goto :goto_0

    .line 153
    :cond_1
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const-string v1, "SS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 154
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const/16 v0, 0x5a0

    const/16 v1, 0x438

    invoke-virtual {p0, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method private initOESTexture_2()V
    .locals 4

    .line 159
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    if-nez v0, :cond_0

    .line 160
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] initOESTexture_2 E:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-static {}, Lcom/android/camera/GLUtils/OpenGLUtils;->createOESTextureObject()[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    .line 162
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[DualView] initOESTexture_2 mOESTextureId_2 = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    aget v1, v1, v3

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    .line 164
    new-instance v1, Lcom/android/camera/GLUtils/GLRenderer$2;

    invoke-direct {v1, p0}, Lcom/android/camera/GLUtils/GLRenderer$2;-><init>(Lcom/android/camera/GLUtils/GLRenderer;)V

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 173
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] initOESTexture_2 X:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_0
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[DualView] initOESTexture_2 mCurrentLayout = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const-string v1, "PIP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 177
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    const/16 v0, 0x500

    const/16 v1, 0x2d0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    goto :goto_0

    .line 178
    :cond_1
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const-string v1, "SS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 179
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    const/16 v0, 0x5a0

    const/16 v1, 0x438

    invoke-virtual {p0, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public createEGLSurface(Landroid/view/Surface;[I)Landroid/opengl/EGLSurface;
    .locals 2

    .line 522
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglRecordSurface:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_0

    .line 523
    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v1, v0}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_0
    if-nez p1, :cond_1

    .line 526
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "createEGLSurface surface == null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    :cond_1
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglConfig:[Landroid/opengl/EGLConfig;

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-static {v0, p0, p1, p2, v1}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object p0

    return-object p0
.end method

.method public destroy()V
    .locals 2

    .line 301
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] destroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    if-eqz p0, :cond_0

    const/4 v0, 0x3

    .line 303
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public destroyEGL()V
    .locals 4

    .line 308
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] destroyEGL E:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 311
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 313
    :cond_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 314
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 315
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v0}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 318
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 319
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 320
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 321
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 323
    :cond_1
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 324
    array-length v3, v0

    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 325
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    .line 327
    :cond_2
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_3

    .line 328
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 329
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 330
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    .line 332
    :cond_3
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    if-eqz v0, :cond_4

    .line 333
    array-length v3, v0

    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 334
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    .line 336
    :cond_4
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter:Lcom/android/camera/GLUtils/CameraFilter;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/android/camera/GLUtils/BaseFilter;->release()V

    .line 337
    :cond_5
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter_2:Lcom/android/camera/GLUtils/CameraFilter;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/android/camera/GLUtils/BaseFilter;->release()V

    .line 338
    :cond_6
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->screenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/android/camera/GLUtils/BaseFilter;->release()V

    .line 339
    :cond_7
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->recordScreenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/android/camera/GLUtils/BaseFilter;->release()V

    .line 340
    :cond_8
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->fusionFilter:Lcom/android/camera/GLUtils/FusionFilter;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->release()V

    .line 357
    :cond_9
    sget-object p0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v0, "[zhangcho] destroyEGL X:"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public drawFrame()V
    .locals 10

    .line 361
    monitor-enter p0

    .line 362
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_4

    const v0, 0x8d65

    const/4 v1, 0x0

    .line 364
    :try_start_1
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 365
    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    aget v2, v2, v1

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 366
    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglSurface:Landroid/opengl/EGLSurface;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v2, v3, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 367
    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    const-string v2, "updateTexImage"

    .line 368
    invoke-static {v2}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    .line 369
    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    iget-object v3, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTransformMatrix:[F

    invoke-virtual {v2, v3}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 370
    invoke-static {v3, v3, v3, v2}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 v4, 0x4000

    .line 371
    invoke-static {v4}, Landroid/opengl/GLES20;->glClear(I)V

    .line 372
    iget-object v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter:Lcom/android/camera/GLUtils/CameraFilter;

    iget-object v6, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTransformMatrix:[F

    invoke-virtual {v5, v6}, Lcom/android/camera/GLUtils/CameraFilter;->setMatrix([F)V

    .line 373
    iget-object v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter:Lcom/android/camera/GLUtils/CameraFilter;

    iget-object v6, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId:[I

    aget v6, v6, v1

    iget-object v7, p0, Lcom/android/camera/GLUtils/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    iget-object v8, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v5, v6, v7, v8}, Lcom/android/camera/GLUtils/CameraFilter;->onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I

    move-result v5

    iput v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId:I

    .line 376
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 377
    iget-object v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    aget v5, v5, v1

    invoke-static {v0, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 378
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    const-string v0, "updateTexImage"

    .line 379
    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    .line 380
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    iget-object v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTransformMatrix:[F

    invoke-virtual {v0, v5}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 381
    invoke-static {v3, v3, v3, v2}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 382
    invoke-static {v4}, Landroid/opengl/GLES20;->glClear(I)V

    .line 383
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter_2:Lcom/android/camera/GLUtils/CameraFilter;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTransformMatrix:[F

    invoke-virtual {v0, v2}, Lcom/android/camera/GLUtils/CameraFilter;->setMatrix([F)V

    .line 384
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter_2:Lcom/android/camera/GLUtils/CameraFilter;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESTextureId_2:[I

    aget v2, v2, v1

    iget-object v3, p0, Lcom/android/camera/GLUtils/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/GLUtils/CameraFilter;->onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_2:I

    .line 387
    sget v0, Lcom/android/camera/DualViewCaptureSettings;->DUAL_VIEW_LAYOYT_PIP_WIDTH:I

    .line 393
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const-string v2, "PIP"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x500

    const/16 v3, 0x2d0

    if-eqz v0, :cond_0

    .line 394
    new-instance v0, Landroid/graphics/Rect;

    iget v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentLeft:I

    iget v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentTop:I

    iget v6, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentRight:I

    iget v7, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentBottom:I

    invoke-direct {v0, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 395
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v1, v1, v3, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 396
    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSSTextureBuffer:Ljava/nio/FloatBuffer;

    move-object v9, v0

    move-object v5, v4

    goto :goto_0

    .line 397
    :cond_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    const-string v4, "SS"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 398
    new-instance v0, Landroid/graphics/Rect;

    const/16 v4, 0x280

    invoke-direct {v0, v1, v1, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 399
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1, v4, v3, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v9, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move-object v5, v0

    move-object v9, v5

    .line 401
    :goto_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSwap:Ljava/lang/String;

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 403
    iget v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId:I

    .line 404
    iget v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_2:I

    iput v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId:I

    .line 405
    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_2:I

    .line 407
    :cond_2
    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->fusionFilter:Lcom/android/camera/GLUtils/FusionFilter;

    iget v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId:I

    iget-object v7, p0, Lcom/android/camera/GLUtils/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    iget-object v8, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSSTextureBuffer:Ljava/nio/FloatBuffer;

    iget v6, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_2:I

    move-object v3, v7

    move-object v4, v8

    invoke-virtual/range {v1 .. v9}, Lcom/android/camera/GLUtils/FusionFilter;->drawFrameBuffer(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_3:I

    .line 427
    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->screenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    iget-object v3, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/camera/GLUtils/BaseFilter;->onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I

    .line 428
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 430
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSyncObject:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 431
    :try_start_2
    iget-boolean v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRecordEnabled:Z

    if-eqz v1, :cond_3

    .line 432
    sget-object v1, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v2, " drawToRecordSurface"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->textureId_3:I

    invoke-virtual {p0, v1}, Lcom/android/camera/GLUtils/GLRenderer;->drawToRecordSurface(I)V

    .line 435
    :cond_3
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catch_0
    move-exception v0

    .line 437
    :try_start_4
    sget-object v1, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[DualView] drawFrame "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    :cond_4
    :goto_1
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public drawToRecordSurface(I)V
    .locals 3

    .line 531
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglRecordSurface:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 533
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->recordScreenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/camera/GLUtils/BaseFilter;->onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I

    .line 534
    iget-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglRecordSurface:Landroid/opengl/EGLSurface;

    invoke-static {p1, p0}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    return-void
.end method

.method public getOESTexture()Landroid/graphics/SurfaceTexture;
    .locals 0

    .line 190
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public getOESTexture_2()Landroid/graphics/SurfaceTexture;
    .locals 0

    .line 194
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mOESSurfaceTexture_2:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public init(Landroid/graphics/SurfaceTexture;I)V
    .locals 1

    .line 198
    sget-object p2, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v0, "[DualView] init"

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureViewSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 200
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {p1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, "PIP"

    .line 201
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    .line 202
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {p1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSwap:Ljava/lang/String;

    if-nez p1, :cond_1

    const-string p1, "off"

    .line 203
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSwap:Ljava/lang/String;

    .line 204
    :cond_1
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    if-eqz p0, :cond_2

    const/4 p1, 0x1

    .line 205
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_2
    return-void
.end method

.method public initEGL()V
    .locals 13

    .line 214
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] initEGL E:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 219
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    .line 220
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v2, :cond_6

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    .line 226
    invoke-static {v1, v3, v0, v3, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0xf

    new-array v6, v1, [I

    .line 231
    fill-array-data v6, :array_0

    new-array v11, v4, [I

    .line 242
    iget-object v5, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglConfig:[Landroid/opengl/EGLConfig;

    const/4 v9, 0x0

    array-length v10, v8

    const/4 v12, 0x0

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x3098

    const/16 v3, 0x3038

    .line 247
    filled-new-array {v1, v2, v3}, [I

    move-result-object v1

    .line 251
    iget-object v2, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglConfig:[Landroid/opengl/EGLConfig;

    aget-object v4, v4, v0

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v2, v4, v5, v1, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    .line 252
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v1, v2, :cond_3

    .line 257
    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureViewSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v1, :cond_2

    .line 260
    filled-new-array {v3}, [I

    move-result-object v2

    .line 263
    iget-object v3, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglConfig:[Landroid/opengl/EGLConfig;

    aget-object v4, v4, v0

    invoke-static {v3, v4, v1, v2, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 264
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_1

    .line 270
    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v1, v0, v0, p0}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 273
    sget-object p0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v0, "[DualView] initEGL X:"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 271
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[DualView] eglMakeCurrent failed : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v1

    invoke-static {v1}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 265
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "init egl failed, eglCreateWindowSurface failed "

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 258
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "[DualView] init egl failed, surfaceTexture is null "

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 253
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "eglCreateContext fail failed! "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 243
    :cond_4
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "eglChooseConfig failed : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v1

    invoke-static {v1}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 227
    :cond_5
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "eglInitialize failed : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v1

    invoke-static {v1}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 221
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[DualView] eglGetdisplay failed : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v1

    invoke-static {v1}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :array_0
    .array-data 4
        0x3020
        0x20
        0x3021
        0x8
        0x3022
        0x8
        0x3023
        0x8
        0x3024
        0x8
        0x3040
        0x4
        0x3033
        0x4
        0x3038
    .end array-data
.end method

.method public initFilter()V
    .locals 5

    .line 277
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] initFilter E:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    sget-object v0, Lcom/android/camera/GLUtils/TextureRotationUtils;->CubeVertices:[F

    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    .line 279
    sget-object v0, Lcom/android/camera/GLUtils/TextureRotationUtils;->TextureVertices:[F

    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    const/16 v0, 0x780

    const/16 v1, 0x5a0

    const/16 v2, 0x438

    .line 280
    invoke-static {v2, v0, v2, v1}, Lcom/android/camera/GLUtils/TextureRotationUtils;->calSSTextureVertices(IIII)[F

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSSTextureBuffer:Ljava/nio/FloatBuffer;

    .line 281
    new-instance v0, Lcom/android/camera/GLUtils/CameraFilter;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/camera/GLUtils/CameraFilter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter:Lcom/android/camera/GLUtils/CameraFilter;

    const/16 v1, 0x2d0

    const/16 v2, 0x500

    const/4 v3, 0x0

    .line 282
    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/android/camera/GLUtils/AbstractFBOFilter;->prepare(IIII)V

    .line 284
    new-instance v0, Lcom/android/camera/GLUtils/CameraFilter;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v4}, Lcom/android/camera/GLUtils/CameraFilter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->cameraFilter_2:Lcom/android/camera/GLUtils/CameraFilter;

    .line 285
    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/android/camera/GLUtils/AbstractFBOFilter;->prepare(IIII)V

    .line 287
    new-instance v0, Lcom/android/camera/GLUtils/ScreenFilter;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v4}, Lcom/android/camera/GLUtils/ScreenFilter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->screenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

    .line 288
    invoke-virtual {v0, v2, v1, v3, v3}, Lcom/android/camera/GLUtils/BaseFilter;->prepare(IIII)V

    .line 290
    new-instance v0, Lcom/android/camera/GLUtils/ScreenFilter;

    iget-object v4, p0, Lcom/android/camera/GLUtils/GLRenderer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v4}, Lcom/android/camera/GLUtils/ScreenFilter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->recordScreenFilter:Lcom/android/camera/GLUtils/ScreenFilter;

    .line 291
    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/android/camera/GLUtils/BaseFilter;->prepare(IIII)V

    .line 293
    new-instance v0, Lcom/android/camera/GLUtils/FusionFilter;

    iget-object v3, p0, Lcom/android/camera/GLUtils/GLRenderer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v3}, Lcom/android/camera/GLUtils/FusionFilter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->fusionFilter:Lcom/android/camera/GLUtils/FusionFilter;

    .line 294
    invoke-virtual {v0, v1, v2}, Lcom/android/camera/GLUtils/GLImageFilter;->onInputSizeChanged(II)V

    .line 295
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->fusionFilter:Lcom/android/camera/GLUtils/FusionFilter;

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/GLUtils/GLImageFilter;->initFrameBuffer(II)V

    .line 296
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->fusionFilter:Lcom/android/camera/GLUtils/FusionFilter;

    invoke-virtual {p0, v1, v2}, Lcom/android/camera/GLUtils/GLImageFilter;->onDisplaySizeChanged(II)V

    .line 297
    sget-object p0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v0, "[DualView] initFilter X:"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public initOESTextures()V
    .locals 0

    .line 185
    invoke-direct {p0}, Lcom/android/camera/GLUtils/GLRenderer;->initOESTexture_1()V

    .line 186
    invoke-direct {p0}, Lcom/android/camera/GLUtils/GLRenderer;->initOESTexture_2()V

    return-void
.end method

.method public onLayoutSwap(Ljava/lang/String;)V
    .locals 2

    .line 465
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] onLayoutSwap"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mCurrentLayout:Ljava/lang/String;

    .line 467
    iget-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 468
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public onTextureViewTouch(FFFF)V
    .locals 0

    float-to-int p1, p1

    .line 452
    iput p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentLeft:I

    float-to-int p1, p2

    .line 453
    iput p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentTop:I

    float-to-int p1, p3

    .line 454
    iput p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentRight:I

    float-to-int p1, p4

    .line 455
    iput p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSmallViewCurrentBottom:I

    .line 456
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRenderHandler:Lcom/android/camera/GLUtils/GLRenderer$RenderHandler;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public onViewSwap(Ljava/lang/String;)V
    .locals 2

    .line 460
    sget-object v0, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v1, "[DualView] onViewSwap"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSwap:Ljava/lang/String;

    return-void
.end method

.method public setRecordSurface(Landroid/view/Surface;)V
    .locals 3

    const/16 v0, 0x3038

    .line 506
    filled-new-array {v0}, [I

    move-result-object v0

    if-nez p1, :cond_0

    .line 510
    sget-object v1, Lcom/android/camera/GLUtils/GLRenderer;->TAG:Ljava/lang/String;

    const-string v2, "setRecordSurface surface == null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/GLUtils/GLRenderer;->createEGLSurface(Landroid/view/Surface;[I)Landroid/opengl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mEglRecordSurface:Landroid/opengl/EGLSurface;

    return-void
.end method

.method public setRecordSurface(Z)V
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLRenderer;->mSyncObject:Ljava/lang/Object;

    monitor-enter v0

    .line 517
    :try_start_0
    iput-boolean p1, p0, Lcom/android/camera/GLUtils/GLRenderer;->mRecordEnabled:Z

    .line 518
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
