.class public Lcom/android/camera/GLUtils/BaseFilter;
.super Ljava/lang/Object;
.source "BaseFilter.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field protected mFragShader:Ljava/lang/String;

.field protected mFragShaderId:I

.field protected mFragShaderStr:Ljava/lang/String;

.field protected final mGlTextureBuffer:Ljava/nio/FloatBuffer;

.field protected final mGlVertexBuffer:Ljava/nio/FloatBuffer;

.field protected mOutputHeight:I

.field protected mOutputWidth:I

.field protected mProgramId:I

.field protected mVertexShader:Ljava/lang/String;

.field protected mVertexShaderId:I

.field protected mVertexShaderStr:Ljava/lang/String;

.field protected vCoord:I

.field protected vMatrix:I

.field protected vPosition:I

.field protected vTexture:I

.field protected x:I

.field protected y:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mContext:Landroid/content/Context;

    .line 33
    iput p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mVertexShaderId:I

    .line 34
    iput p3, p0, Lcom/android/camera/GLUtils/BaseFilter;->mFragShaderId:I

    const/16 p2, 0x20

    .line 37
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    .line 38
    invoke-virtual {p3}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 47
    fill-array-data v1, :array_0

    .line 55
    invoke-virtual {p3, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 57
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    .line 58
    invoke-virtual {p2}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    new-array p3, v0, [F

    .line 67
    fill-array-data p3, :array_1

    .line 75
    invoke-virtual {p2, p3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 77
    invoke-direct {p0, p1}, Lcom/android/camera/GLUtils/BaseFilter;->initilize(Landroid/content/Context;)V

    .line 79
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/BaseFilter;->resetCoordinate()V

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mContext:Landroid/content/Context;

    .line 85
    iput-object p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mVertexShaderStr:Ljava/lang/String;

    .line 86
    iput-object p3, p0, Lcom/android/camera/GLUtils/BaseFilter;->mFragShaderStr:Ljava/lang/String;

    const/16 p2, 0x20

    .line 89
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    .line 90
    invoke-virtual {p3}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 99
    fill-array-data v1, :array_0

    .line 107
    invoke-virtual {p3, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 109
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    .line 110
    invoke-virtual {p2}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    new-array p3, v0, [F

    .line 119
    fill-array-data p3, :array_1

    .line 127
    invoke-virtual {p2, p3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 129
    invoke-direct {p0, p1}, Lcom/android/camera/GLUtils/BaseFilter;->initilize(Landroid/content/Context;)V

    .line 131
    invoke-virtual {p0}, Lcom/android/camera/GLUtils/BaseFilter;->resetCoordinate()V

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private initilize(Landroid/content/Context;)V
    .locals 1

    .line 139
    iget-object p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mVertexShaderStr:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mVertexShader:Ljava/lang/String;

    .line 140
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mFragShaderStr:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mFragShader:Ljava/lang/String;

    .line 142
    invoke-static {p1, v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->loadProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    const-string v0, "vPosition"

    .line 144
    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    .line 145
    iget p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    const-string v0, "vCoord"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    .line 146
    iget p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    const-string v0, "vMatrix"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vMatrix:I

    .line 147
    iget p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    const-string v0, "vTexture"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vTexture:I

    return-void
.end method


# virtual methods
.method public onDrawFrame(I)I
    .locals 8

    .line 161
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->x:I

    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->y:I

    iget v2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputWidth:I

    iget v3, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 163
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 166
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 168
    iget v2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 169
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 171
    iget-object v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 172
    iget v2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    iget-object v7, p0, Lcom/android/camera/GLUtils/BaseFilter;->mGlTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 173
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const v0, 0x84c0

    .line 175
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    .line 177
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 178
    iget p0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vTexture:I

    invoke-static {p0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/4 p0, 0x5

    const/4 v0, 0x4

    .line 179
    invoke-static {p0, v1, v0}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    return p1
.end method

.method public onDrawFrame(ILjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)I
    .locals 7

    .line 188
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->x:I

    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->y:I

    iget v2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputWidth:I

    iget v3, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 190
    iget v0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const/4 v0, 0x0

    .line 192
    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 194
    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p2

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 195
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 197
    invoke-virtual {p3, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 198
    iget v1, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 199
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const p2, 0x84c0

    .line 201
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 p2, 0xde1

    .line 203
    invoke-static {p2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 204
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vTexture:I

    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/4 p2, 0x5

    const/4 p3, 0x4

    .line 205
    invoke-static {p2, v0, p3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 206
    iget p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->vPosition:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 207
    iget p0, p0, Lcom/android/camera/GLUtils/BaseFilter;->vCoord:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    return p1
.end method

.method public prepare(IIII)V
    .locals 0

    .line 152
    iput p1, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputWidth:I

    .line 153
    iput p2, p0, Lcom/android/camera/GLUtils/BaseFilter;->mOutputHeight:I

    .line 154
    iput p3, p0, Lcom/android/camera/GLUtils/BaseFilter;->x:I

    .line 155
    iput p4, p0, Lcom/android/camera/GLUtils/BaseFilter;->y:I

    return-void
.end method

.method public release()V
    .locals 0

    .line 214
    iget p0, p0, Lcom/android/camera/GLUtils/BaseFilter;->mProgramId:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    return-void
.end method

.method protected resetCoordinate()V
    .locals 0

    .line 0
    return-void
.end method
