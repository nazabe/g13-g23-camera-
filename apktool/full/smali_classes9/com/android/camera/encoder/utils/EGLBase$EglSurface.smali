.class public Lcom/android/camera/encoder/utils/EGLBase$EglSurface;
.super Ljava/lang/Object;
.source "EGLBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/encoder/utils/EGLBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EglSurface"
.end annotation


# instance fields
.field private final mEgl:Lcom/android/camera/encoder/utils/EGLBase;

.field private mEglSurface:Landroid/opengl/EGLSurface;

.field private final mHeight:I

.field private final mWidth:I


# direct methods
.method constructor <init>(Lcom/android/camera/encoder/utils/EGLBase;II)V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    const-string v0, "MOTOCAM__EGLBase"

    const-string v1, "EglSurface:"

    .line 47
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    iput-object p1, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    .line 49
    invoke-static {p1, p2, p3}, Lcom/android/camera/encoder/utils/EGLBase;->access$100(Lcom/android/camera/encoder/utils/EGLBase;II)Landroid/opengl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 50
    iput p2, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mWidth:I

    .line 51
    iput p3, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mHeight:I

    return-void
.end method

.method constructor <init>(Lcom/android/camera/encoder/utils/EGLBase;Ljava/lang/Object;)V
    .locals 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    const-string v0, "EglSurface:"

    const-string v1, "MOTOCAM__EGLBase"

    .line 33
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    instance-of v0, p2, Landroid/view/SurfaceView;

    if-nez v0, :cond_1

    instance-of v0, p2, Landroid/view/Surface;

    if-nez v0, :cond_1

    instance-of v0, p2, Landroid/view/SurfaceHolder;

    if-nez v0, :cond_1

    instance-of v0, p2, Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "unsupported surface"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 39
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    .line 40
    invoke-static {p1, p2}, Lcom/android/camera/encoder/utils/EGLBase;->access$000(Lcom/android/camera/encoder/utils/EGLBase;Ljava/lang/Object;)Landroid/opengl/EGLSurface;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    const/16 v0, 0x3057

    .line 41
    invoke-virtual {p1, p2, v0}, Lcom/android/camera/encoder/utils/EGLBase;->querySurface(Landroid/opengl/EGLSurface;I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mWidth:I

    .line 42
    iget-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    const/16 v2, 0x3056

    invoke-virtual {p1, v0, v2}, Lcom/android/camera/encoder/utils/EGLBase;->querySurface(Landroid/opengl/EGLSurface;I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mHeight:I

    .line 43
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "EglSurface:size(%d,%d)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public getContext()Landroid/opengl/EGLContext;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    invoke-virtual {p0}, Lcom/android/camera/encoder/utils/EGLBase;->getContext()Landroid/opengl/EGLContext;

    move-result-object p0

    return-object p0
.end method

.method public getHeight()I
    .locals 0

    .line 78
    iget p0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mHeight:I

    return p0
.end method

.method public getWidth()I
    .locals 0

    .line 74
    iget p0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mWidth:I

    return p0
.end method

.method public makeCurrent()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    iget-object p0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, p0}, Lcom/android/camera/encoder/utils/EGLBase;->access$200(Lcom/android/camera/encoder/utils/EGLBase;Landroid/opengl/EGLSurface;)Z

    return-void
.end method

.method public release()V
    .locals 2

    const-string v0, "MOTOCAM__EGLBase"

    const-string v1, "EglSurface:release:"

    .line 67
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    iget-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    invoke-static {v0}, Lcom/android/camera/encoder/utils/EGLBase;->access$400(Lcom/android/camera/encoder/utils/EGLBase;)V

    .line 69
    iget-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    iget-object v1, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Lcom/android/camera/encoder/utils/EGLBase;->access$500(Lcom/android/camera/encoder/utils/EGLBase;Landroid/opengl/EGLSurface;)V

    .line 70
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    return-void
.end method

.method public swap()V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEgl:Lcom/android/camera/encoder/utils/EGLBase;

    iget-object p0, p0, Lcom/android/camera/encoder/utils/EGLBase$EglSurface;->mEglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, p0}, Lcom/android/camera/encoder/utils/EGLBase;->access$300(Lcom/android/camera/encoder/utils/EGLBase;Landroid/opengl/EGLSurface;)I

    return-void
.end method
