.class Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;
.super Ljava/lang/Object;
.source "VideoRecorder.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/utils/VideoRec/VideoRecorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CodecInputSurface"
.end annotation


# static fields
.field private static final EGL_RECORDABLE_ANDROID:I = 0x3142


# instance fields
.field private mEGLContext:Landroid/opengl/EGLContext;

.field private mEGLDisplay:Landroid/opengl/EGLDisplay;

.field private mEGLSurface:Landroid/opengl/EGLSurface;

.field private mParentContext:Landroid/opengl/EGLContext;

.field private mSurface:Landroid/view/Surface;


# direct methods
.method public constructor <init>(Landroid/view/Surface;Landroid/opengl/EGLContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "surface",
            "parent"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    .line 88
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLContext:Landroid/opengl/EGLContext;

    .line 89
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    .line 90
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mParentContext:Landroid/opengl/EGLContext;

    .line 96
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 98
    iput-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mSurface:Landroid/view/Surface;

    .line 99
    iput-object p2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mParentContext:Landroid/opengl/EGLContext;

    .line 101
    invoke-direct {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->eglSetup()V

    return-void
.end method

.method private checkEglError(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 189
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result p0

    const/16 v0, 0x3000

    if-ne p0, v0, :cond_0

    return-void

    .line 190
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": EGL error: 0x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private eglSetup()V
    .locals 13

    const/4 v0, 0x0

    .line 109
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    .line 110
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    .line 114
    invoke-static {v1, v3, v0, v3, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    new-array v6, v1, [I

    .line 119
    fill-array-data v6, :array_0

    new-array v1, v4, [Landroid/opengl/EGLConfig;

    new-array v11, v4, [I

    .line 125
    iget-object v5, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x1

    move-object v8, v1

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    const-string v3, "eglCreateContext RGB888+recordable ES2"

    .line 127
    invoke-direct {p0, v3}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    const/16 v3, 0x3098

    const/16 v4, 0x3038

    .line 130
    filled-new-array {v3, v2, v4}, [I

    move-result-object v2

    .line 132
    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    aget-object v5, v1, v0

    iget-object v6, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mParentContext:Landroid/opengl/EGLContext;

    invoke-static {v3, v5, v6, v2, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v2

    iput-object v2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLContext:Landroid/opengl/EGLContext;

    const-string v2, "eglCreateContext"

    .line 134
    invoke-direct {p0, v2}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    .line 138
    filled-new-array {v4}, [I

    move-result-object v2

    .line 139
    iget-object v3, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    aget-object v1, v1, v0

    iget-object v4, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mSurface:Landroid/view/Surface;

    invoke-static {v3, v1, v4, v2, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    const-string v0, "eglCreateWindowSurface"

    .line 141
    invoke-direct {p0, v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    return-void

    .line 115
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "unable to initialize EGL14"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 111
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "unable to get EGL14 display"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3040
        0x4
        0x3142
        0x1
        0x3038
    .end array-data
.end method


# virtual methods
.method public getSurface()Landroid/view/Surface;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mSurface:Landroid/view/Surface;

    return-object p0
.end method

.method public makeCurrent()V
    .locals 3

    .line 162
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    const-string v0, "eglMakeCurrent"

    .line 164
    invoke-direct {p0, v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    return-void
.end method

.method public makeCurrent(Landroid/opengl/EGLSurface;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "readSurface"
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, p1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    const-string p1, "eglMakeCurrent"

    .line 169
    invoke-direct {p0, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    return-void
.end method

.method public release()V
    .locals 3

    .line 145
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 146
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 148
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 149
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 154
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    .line 155
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLContext:Landroid/opengl/EGLContext;

    .line 156
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    const/4 v0, 0x0

    .line 158
    iput-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mSurface:Landroid/view/Surface;

    return-void
.end method

.method public setPresentationTime(J)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nsecs"
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1, p1, p2}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z

    const-string p1, "eglPresentationTimeANDROID"

    .line 184
    invoke-direct {p0, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    return-void
.end method

.method public swapBuffers()V
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    const-string v0, "eglSwapBuffers"

    .line 179
    invoke-direct {p0, v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->checkEglError(Ljava/lang/String;)V

    return-void
.end method

.method public unbind()V
    .locals 2

    .line 173
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorder$CodecInputSurface;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {p0, v0, v0, v1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    return-void
.end method
