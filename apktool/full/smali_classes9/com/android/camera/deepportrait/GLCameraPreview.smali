.class public Lcom/android/camera/deepportrait/GLCameraPreview;
.super Landroid/opengl/GLSurfaceView;
.source "GLCameraPreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/deepportrait/GLCameraPreview$ContextFactory;,
        Lcom/android/camera/deepportrait/GLCameraPreview$ConfigChooser;
    }
.end annotation


# static fields
.field public static TAG:Ljava/lang/String; = "<dp><app><GLSurfaceView>"


# instance fields
.field private mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

.field private mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILcom/android/camera/deepportrait/CamGLRenderObserver;)V
    .locals 8

    .line 263
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 264
    iput-object p4, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

    const/4 v0, 0x3

    .line 266
    invoke-virtual {p0, v0}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    .line 272
    new-instance v0, Lcom/android/camera/deepportrait/GLCameraPreview$ContextFactory;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/camera/deepportrait/GLCameraPreview$ContextFactory;-><init>(Lcom/android/camera/deepportrait/GLCameraPreview$1;)V

    invoke-virtual {p0, v0}, Landroid/opengl/GLSurfaceView;->setEGLContextFactory(Landroid/opengl/GLSurfaceView$EGLContextFactory;)V

    .line 286
    new-instance v0, Lcom/android/camera/deepportrait/CamGLRenderer;

    move-object v2, v0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/deepportrait/CamGLRenderer;-><init>(Landroid/content/Context;IILcom/android/camera/deepportrait/CamGLRenderObserver;Landroid/opengl/GLSurfaceView;)V

    iput-object v0, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    .line 287
    invoke-virtual {p0, v0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    const/4 p1, 0x0

    .line 290
    invoke-virtual {p0, p1}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 293
    iget-object p0, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    invoke-virtual {p0}, Lcom/android/camera/deepportrait/CamGLRenderer;->open()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljavax/microedition/khronos/egl/EGL10;)V
    .locals 0

    .line 35
    invoke-static {p0, p1}, Lcom/android/camera/deepportrait/GLCameraPreview;->checkEglError(Ljava/lang/String;Ljavax/microedition/khronos/egl/EGL10;)V

    return-void
.end method

.method private static checkEglError(Ljava/lang/String;Ljavax/microedition/khronos/egl/EGL10;)V
    .locals 3

    .line 71
    :goto_0
    invoke-interface {p1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    const/16 v1, 0x3000

    if-eq v0, v1, :cond_0

    .line 73
    sget-object v1, Lcom/android/camera/deepportrait/GLCameraPreview;->TAG:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%s: EGL error: 0x%x"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getRendererInstance()Lcom/android/camera/deepportrait/CamGLRenderer;
    .locals 0

    .line 341
    iget-object p0, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    return-object p0
.end method

.method public onPause()V
    .locals 0

    .line 299
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 300
    iget-object p0, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    invoke-virtual {p0}, Lcom/android/camera/deepportrait/CamGLRenderer;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 306
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onResume()V

    .line 307
    iget-object p0, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    invoke-virtual {p0}, Lcom/android/camera/deepportrait/CamGLRenderer;->onResume()V

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 313
    invoke-super {p0, p1, p2, p3, p4}, Landroid/opengl/GLSurfaceView;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 319
    invoke-super {p0, p1}, Landroid/opengl/GLSurfaceView;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 320
    iget-object p1, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

    invoke-interface {p1}, Lcom/android/camera/deepportrait/CamGLRenderObserver;->onRenderSurfaceCreated()V

    .line 321
    iget-object p0, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    if-eqz p0, :cond_0

    .line 322
    invoke-virtual {p0}, Lcom/android/camera/deepportrait/CamGLRenderer;->onResume()V

    :cond_0
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 329
    invoke-super {p0, p1}, Landroid/opengl/GLSurfaceView;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 330
    iget-object p1, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    if-eqz p1, :cond_0

    .line 331
    iget-object p1, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

    invoke-interface {p1}, Lcom/android/camera/deepportrait/CamGLRenderObserver;->onRenderSurfaceDestroyed()V

    .line 332
    sget-object p1, Lcom/android/camera/deepportrait/GLCameraPreview;->TAG:Ljava/lang/String;

    const-string v0, " surfaceDestroyed Close renderer"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    iget-object p1, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    invoke-virtual {p1}, Lcom/android/camera/deepportrait/CamGLRenderer;->onPause()V

    .line 334
    iget-object p1, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    invoke-virtual {p1}, Lcom/android/camera/deepportrait/CamGLRenderer;->close()V

    const/4 p1, 0x0

    .line 335
    iput-object p1, p0, Lcom/android/camera/deepportrait/GLCameraPreview;->mRenderer:Lcom/android/camera/deepportrait/CamGLRenderer;

    :cond_0
    return-void
.end method
