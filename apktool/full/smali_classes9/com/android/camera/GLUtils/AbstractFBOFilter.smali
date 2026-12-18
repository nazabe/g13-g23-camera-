.class public Lcom/android/camera/GLUtils/AbstractFBOFilter;
.super Lcom/android/camera/GLUtils/BaseFilter;
.source "AbstractFBOFilter.java"


# instance fields
.field protected mFBOTextures:[I

.field protected mFrameBuffers:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/BaseFilter;-><init>(Landroid/content/Context;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/BaseFilter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private loadFOB()V
    .locals 13

    .line 43
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/AbstractFBOFilter;->destroyFrameBuffers()V

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 47
    iput-object v1, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    .line 48
    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    new-array v0, v0, [I

    .line 50
    iput-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    .line 51
    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->glGenTextures([I)V

    .line 53
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    aget v0, v0, v3

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    .line 55
    iget v7, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputWidth:I

    iget v8, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    const/4 v9, 0x0

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/4 v12, 0x0

    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 58
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    aget v0, v0, v3

    const v2, 0x8d40

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 61
    iget-object p0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    aget p0, p0, v3

    const v0, 0x8ce0

    invoke-static {v2, v0, v1, p0, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 64
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 65
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void
.end method


# virtual methods
.method public destroyFrameBuffers()V
    .locals 4

    .line 71
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    .line 72
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 73
    iput-object v1, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFBOTextures:[I

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_1

    .line 77
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 78
    iput-object v1, p0, Lcom/android/camera/GLUtils/AbstractFBOFilter;->mFrameBuffers:[I

    :cond_1
    return-void
.end method

.method public prepare(IIII)V
    .locals 0

    .line 35
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/camera/GLUtils/BaseFilter;->prepare(IIII)V

    .line 37
    invoke-direct {p0}, Lcom/android/camera/GLUtils/AbstractFBOFilter;->loadFOB()V

    return-void
.end method

.method protected resetCoordinate()V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    const/16 v0, 0x8

    new-array v0, v0, [F

    .line 23
    fill-array-data v0, :array_0

    .line 29
    iget-object p0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
