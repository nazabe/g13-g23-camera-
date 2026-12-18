.class public Lcom/android/camera/GLUtils/FusionFilter;
.super Lcom/android/camera/GLUtils/GLImageFilter;
.source "FusionFilter.java"


# instance fields
.field private TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/android/camera/GLUtils/GLImageFilter;-><init>(Landroid/content/Context;)V

    const-string p1, "MOTOCAM_FusionFilter"

    .line 20
    iput-object p1, p0, Lcom/android/camera/GLUtils/FusionFilter;->TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public drawFrameBuffer(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;)I
    .locals 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 118
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFilterEnable:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    iget v0, p4, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameHeight:I

    iget v2, p4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p4

    invoke-static {v0, v1, v2, p4}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 125
    iget-object p4, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    const/4 v0, 0x0

    aget p4, p4, v0

    const v1, 0x8d40

    invoke-static {v1, p4}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 127
    iget p4, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    invoke-static {p4}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 129
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->runPendingOnDrawTasks()V

    .line 132
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawTexture(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V

    .line 134
    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 135
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    aget p0, p0, v0

    return p0

    :cond_1
    :goto_0
    return p1
.end method

.method public drawFrameBuffer(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;)I
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/camera/GLUtils/FusionFilter;->drawFrameBuffer(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;)I

    .line 35
    invoke-virtual {p0, p5, p6, p7, p8}, Lcom/android/camera/GLUtils/FusionFilter;->drawFrameBuffer(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;Landroid/graphics/Rect;)I

    .line 37
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0
.end method

.method public onDrawFrameAfter()V
    .locals 0

    .line 110
    invoke-super {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawFrameAfter()V

    return-void
.end method

.method public onDrawFrameBegin()V
    .locals 0

    .line 100
    invoke-super {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawFrameBegin()V

    return-void
.end method
