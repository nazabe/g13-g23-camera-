.class Lcom/android/camera/deepportrait/GLCameraPreview$ContextFactory;
.super Ljava/lang/Object;
.source "GLCameraPreview.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$EGLContextFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/deepportrait/GLCameraPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ContextFactory"
.end annotation


# static fields
.field private static final EGL_CONTEXT_CLIENT_VERSION:I = 0x3098

.field public static final EGL_CONTEXT_PRIORITY_HIGH_IMG:I = 0x3101

.field public static final EGL_CONTEXT_PRIORITY_LEVEL_IMG:I = 0x3100

.field public static final EGL_CONTEXT_PRIORITY_MED_IMG:I = 0x3102


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/deepportrait/GLCameraPreview$1;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/android/camera/deepportrait/GLCameraPreview$ContextFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;
    .locals 1

    .line 51
    sget-object p0, Lcom/android/camera/deepportrait/GLCameraPreview;->TAG:Ljava/lang/String;

    const-string v0, "creating OpenGL ES 3.0 context"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "Before eglCreateContext"

    .line 52
    invoke-static {p0, p1}, Lcom/android/camera/deepportrait/GLCameraPreview;->access$000(Ljava/lang/String;Ljavax/microedition/khronos/egl/EGL10;)V

    const/4 p0, 0x6

    new-array p0, p0, [I

    .line 53
    fill-array-data p0, :array_0

    .line 56
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {p1, p2, p3, v0, p0}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object p0

    const-string p2, "After eglCreateContext"

    .line 58
    invoke-static {p2, p1}, Lcom/android/camera/deepportrait/GLCameraPreview;->access$000(Ljava/lang/String;Ljavax/microedition/khronos/egl/EGL10;)V

    return-object p0

    :array_0
    .array-data 4
        0x3098
        0x3
        0x3100
        0x3102
        0x3038
        0x3038
    .end array-data
.end method

.method public destroyContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)V
    .locals 0

    .line 64
    invoke-interface {p1, p2, p3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    return-void
.end method
