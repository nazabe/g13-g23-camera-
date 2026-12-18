.class public Lcom/android/camera/GLUtils/GLImageFilter;
.super Ljava/lang/Object;
.source "GLImageFilter.java"


# instance fields
.field protected TAG:Ljava/lang/String;

.field protected mContext:Landroid/content/Context;

.field protected mCoordsPerVertex:I

.field protected mDisplayHeight:I

.field protected mDisplayWidth:I

.field protected mFilterEnable:Z

.field protected mFragmentShader:Ljava/lang/String;

.field protected mFrameBufferTextures:[I

.field protected mFrameBuffers:[I

.field protected mFrameHeight:I

.field protected mFrameWidth:I

.field protected mImageHeight:I

.field protected mImageWidth:I

.field protected mInputTextureHandle:I

.field protected mIsInitialized:Z

.field protected mPositionHandle:I

.field protected mProgramHandle:I

.field private final mRunOnDraw:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field protected mTextureCoordinateHandle:I

.field protected mVertexCount:I

.field protected mVertexShader:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "attribute vec4 aPosition;                                  \nattribute vec4 aTextureCoord;                              \nvarying vec2 textureCoordinate;                            \nvoid main() {                                              \n    gl_Position = aPosition;                               \n    textureCoordinate = aTextureCoord.xy;                  \n}                                                          \n"

    const-string v1, "precision mediump float;                                   \nvarying vec2 textureCoordinate;                            \nuniform sampler2D inputTexture;                                \nvoid main() {                                              \n    gl_FragColor = texture2D(inputTexture, textureCoordinate); \n}                                                          \n"

    .line 81
    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/GLUtils/GLImageFilter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "MOTOCAM_GLImageFilter"

    .line 37
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFilterEnable:Z

    const/4 v0, 0x2

    .line 53
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mCoordsPerVertex:I

    .line 55
    sget-object v1, Lcom/android/camera/GLUtils/TextureRotationUtils;->CubeVertices:[F

    array-length v1, v1

    div-int/2addr v1, v0

    iput v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mVertexCount:I

    const/4 v0, -0x1

    .line 72
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameWidth:I

    .line 73
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameHeight:I

    .line 85
    iput-object p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mContext:Landroid/content/Context;

    .line 86
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    .line 88
    iput-object p2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mVertexShader:Ljava/lang/String;

    .line 89
    iput-object p3, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFragmentShader:Ljava/lang/String;

    .line 91
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->initProgramHandle()V

    return-void
.end method


# virtual methods
.method public destroyFrameBuffer()V
    .locals 4

    .line 319
    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 322
    :cond_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 323
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 324
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    .line 327
    :cond_1
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_2

    .line 328
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES30;->glDeleteFramebuffers(I[II)V

    .line 329
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    :cond_2
    const/4 v0, -0x1

    .line 332
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameWidth:I

    return-void
.end method

.method public drawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)Z
    .locals 3

    .line 142
    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFilterEnable:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 147
    :cond_0
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mDisplayWidth:I

    iget v2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mDisplayHeight:I

    invoke-static {v1, v1, v0, v2}, Landroid/opengl/GLES30;->glViewport(IIII)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 148
    invoke-static {v1, v1, v1, v0}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    const/16 v0, 0x4000

    .line 149
    invoke-static {v0}, Landroid/opengl/GLES30;->glClear(I)V

    .line 152
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 154
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->runPendingOnDrawTasks()V

    .line 159
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawTexture(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v1
.end method

.method public drawFrameBuffer(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I
    .locals 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 173
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFilterEnable:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameWidth:I

    iget v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameHeight:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 180
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    aget v0, v0, v2

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 182
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 184
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->runPendingOnDrawTasks()V

    .line 187
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawTexture(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V

    .line 189
    invoke-static {v1, v2}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 190
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    aget p0, p0, v2

    return p0

    :cond_1
    :goto_0
    return p1
.end method

.method public drawFrameBufferClear(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I
    .locals 4

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 196
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFilterEnable:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameWidth:I

    iget v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameHeight:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 203
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    aget v0, v0, v2

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 204
    invoke-static {v3, v3, v3, v0}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    const/16 v0, 0x4000

    .line 205
    invoke-static {v0}, Landroid/opengl/GLES30;->glClear(I)V

    .line 207
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 209
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->runPendingOnDrawTasks()V

    .line 212
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawTexture(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V

    .line 214
    invoke-static {v1, v2}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 215
    iget-object p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    aget p0, p0, v2

    return p0

    :cond_1
    :goto_0
    return p1
.end method

.method public getDisplayHeight()I
    .locals 0

    .line 364
    iget p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mDisplayHeight:I

    return p0
.end method

.method public getDisplayWidth()I
    .locals 0

    .line 356
    iget p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mDisplayWidth:I

    return p0
.end method

.method public getTextureType()I
    .locals 0

    .line 0
    const/16 p0, 0xde1

    return p0
.end method

.method public initFrameBuffer(II)V
    .locals 2

    .line 300
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameWidth:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameHeight:I

    if-eq v0, p2, :cond_2

    .line 304
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->destroyFrameBuffer()V

    .line 306
    :cond_2
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    if-nez v0, :cond_3

    .line 307
    iput p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameWidth:I

    .line 308
    iput p2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameHeight:I

    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 309
    iput-object v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBuffers:[I

    new-array v0, v0, [I

    .line 310
    iput-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFrameBufferTextures:[I

    .line 311
    invoke-static {v1, v0, p1, p2}, Lcom/android/camera/GLUtils/OpenGLUtils;->createFrameBuffer([I[III)V

    :cond_3
    return-void
.end method

.method public initProgramHandle()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mVertexShader:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFragmentShader:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mVertexShader:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFragmentShader:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->createProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    const-string v1, "aPosition"

    .line 101
    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mPositionHandle:I

    .line 102
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    const-string v1, "aTextureCoord"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mTextureCoordinateHandle:I

    .line 103
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    const-string v1, "inputTexture"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mInputTextureHandle:I

    const/4 v0, 0x1

    .line 104
    iput-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 106
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mPositionHandle:I

    .line 107
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mTextureCoordinateHandle:I

    .line 108
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mInputTextureHandle:I

    const/4 v0, 0x0

    .line 109
    iput-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    :goto_0
    return-void
.end method

.method public isInitialized()Z
    .locals 0

    .line 340
    iget-boolean p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    return p0
.end method

.method public onDisplaySizeChanged(II)V
    .locals 0

    .line 129
    iput p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mDisplayWidth:I

    .line 130
    iput p2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mDisplayHeight:I

    return-void
.end method

.method protected onDrawFrame()V
    .locals 2

    const/4 v0, 0x0

    .line 261
    iget p0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mVertexCount:I

    const/4 v1, 0x5

    invoke-static {v1, v0, p0}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    return-void
.end method

.method public onDrawFrameAfter()V
    .locals 0

    .line 0
    return-void
.end method

.method public onDrawFrameBegin()V
    .locals 0

    .line 0
    return-void
.end method

.method protected onDrawTexture(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V
    .locals 7

    const/4 v0, 0x0

    .line 226
    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 227
    iget v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mPositionHandle:I

    iget v2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mCoordsPerVertex:I

    const/16 v3, 0x1406

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p2

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 229
    iget p2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mPositionHandle:I

    invoke-static {p2}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 231
    invoke-virtual {p3, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 232
    iget v1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mTextureCoordinateHandle:I

    const/4 v2, 0x2

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 234
    iget p2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mTextureCoordinateHandle:I

    invoke-static {p2}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const p2, 0x84c0

    .line 236
    invoke-static {p2}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 237
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->getTextureType()I

    move-result p2

    invoke-static {p2, p1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 238
    iget p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mInputTextureHandle:I

    invoke-static {p1, v0}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 239
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawFrameBegin()V

    .line 240
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawFrame()V

    .line 241
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->onDrawFrameAfter()V

    .line 243
    iget p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mPositionHandle:I

    invoke-static {p1}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 244
    iget p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mTextureCoordinateHandle:I

    invoke-static {p1}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 245
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->getTextureType()I

    move-result p0

    invoke-static {p0, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 247
    invoke-static {v0}, Landroid/opengl/GLES30;->glUseProgram(I)V

    return-void
.end method

.method public onInputSizeChanged(II)V
    .locals 0

    .line 119
    iput p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mImageWidth:I

    .line 120
    iput p2, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mImageHeight:I

    return-void
.end method

.method public release()V
    .locals 1

    .line 287
    iget-boolean v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mIsInitialized:Z

    if-eqz v0, :cond_0

    .line 288
    iget v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glDeleteProgram(I)V

    const/4 v0, -0x1

    .line 289
    iput v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mProgramHandle:I

    .line 291
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/GLImageFilter;->destroyFrameBuffer()V

    return-void
.end method

.method protected runPendingOnDrawTasks()V
    .locals 1

    .line 469
    :goto_0
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 470
    iget-object v0, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mRunOnDraw:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setFilterEnable(Z)V
    .locals 0

    .line 348
    iput-boolean p1, p0, Lcom/android/camera/GLUtils/GLImageFilter;->mFilterEnable:Z

    return-void
.end method
