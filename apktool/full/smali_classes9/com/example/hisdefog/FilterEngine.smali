.class public Lcom/example/hisdefog/FilterEngine;
.super Ljava/lang/Object;
.source "FilterEngine.java"


# static fields
.field public static final POSITION_ATTRIBUTE:Ljava/lang/String; = "aPosition"

.field public static final TEXTURE_COORD_ATTRIBUTE:Ljava/lang/String; = "aTextureCoordinate"

.field public static final TEXTURE_MATRIX_UNIFORM:Ljava/lang/String; = "uTextureMatrix"

.field public static final TEXTURE_SAMPLER_UNIFORM:Ljava/lang/String; = "uTextureSampler"

.field public static final base_fragment_shader:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nuniform samplerExternalOES uTextureSampler;\nuniform float delta;\nuniform float invA;\nvarying vec2 vTextureCoord;\nvoid main()\n{\nvec4 vCameraColor = texture2D(uTextureSampler, vTextureCoord);\nfloat minVal = min(vCameraColor.r, vCameraColor.g);\nminVal = min(vCameraColor.b, minVal);\nminVal = minVal * delta;\nfloat tmp = 1.0 / (1.0 - minVal * invA);\nfloat red = (vCameraColor.r - minVal) * tmp;\nfloat green = (vCameraColor.g - minVal)* tmp;\nfloat blue = (vCameraColor.b - minVal) * tmp;\nfloat fGrayColor = (0.3*vCameraColor.r + 0.59*vCameraColor.g + 0.11*vCameraColor.b);\ngl_FragColor = vec4(red, green, blue, 1.0);\n}\n"

.field public static final base_vertex_shader:Ljava/lang/String; = "attribute vec4 aPosition;\nuniform mat4 uTextureMatrix;\nattribute vec4 aTextureCoordinate;\nvarying vec2 vTextureCoord;\nvoid main()\n{\nvTextureCoord = (uTextureMatrix * aTextureCoordinate).xy;\ngl_Position = aPosition;\n}\n"

.field private static filterEngine:Lcom/example/hisdefog/FilterEngine;

.field private static final vertexData:[F


# instance fields
.field private aPositionLocation:I

.field private aTextureCoordLocation:I

.field private fragmentShader:I

.field private mBuffer:Ljava/nio/FloatBuffer;

.field private mContext:Landroid/content/Context;

.field private mDeltaLocation:I

.field private mInvALocation:I

.field private mOESTextureId:I

.field private mShaderProgram:I

.field private uTextureMatrixLocation:I

.field private uTextureSamplerLocation:I

.field private vertexShader:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x18

    new-array v0, v0, [F

    .line 104
    fill-array-data v0, :array_0

    sput-object v0, Lcom/example/hisdefog/FilterEngine;->vertexData:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public constructor <init>(ILandroid/content/Context;)V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 45
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->vertexShader:I

    .line 46
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->fragmentShader:I

    .line 48
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    .line 50
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->aPositionLocation:I

    .line 51
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->aTextureCoordLocation:I

    .line 52
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->uTextureMatrixLocation:I

    .line 53
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->uTextureSamplerLocation:I

    .line 54
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->mDeltaLocation:I

    .line 55
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->mInvALocation:I

    .line 88
    iput-object p2, p0, Lcom/example/hisdefog/FilterEngine;->mContext:Landroid/content/Context;

    .line 89
    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->mOESTextureId:I

    .line 90
    sget-object p1, Lcom/example/hisdefog/FilterEngine;->vertexData:[F

    invoke-virtual {p0, p1}, Lcom/example/hisdefog/FilterEngine;->createBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/example/hisdefog/FilterEngine;->mBuffer:Ljava/nio/FloatBuffer;

    const p1, 0x8b31

    const-string p2, "attribute vec4 aPosition;\nuniform mat4 uTextureMatrix;\nattribute vec4 aTextureCoordinate;\nvarying vec2 vTextureCoord;\nvoid main()\n{\nvTextureCoord = (uTextureMatrix * aTextureCoordinate).xy;\ngl_Position = aPosition;\n}\n"

    .line 91
    invoke-virtual {p0, p1, p2}, Lcom/example/hisdefog/FilterEngine;->loadShader(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->vertexShader:I

    const p1, 0x8b30

    const-string p2, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nuniform samplerExternalOES uTextureSampler;\nuniform float delta;\nuniform float invA;\nvarying vec2 vTextureCoord;\nvoid main()\n{\nvec4 vCameraColor = texture2D(uTextureSampler, vTextureCoord);\nfloat minVal = min(vCameraColor.r, vCameraColor.g);\nminVal = min(vCameraColor.b, minVal);\nminVal = minVal * delta;\nfloat tmp = 1.0 / (1.0 - minVal * invA);\nfloat red = (vCameraColor.r - minVal) * tmp;\nfloat green = (vCameraColor.g - minVal)* tmp;\nfloat blue = (vCameraColor.b - minVal) * tmp;\nfloat fGrayColor = (0.3*vCameraColor.r + 0.59*vCameraColor.g + 0.11*vCameraColor.b);\ngl_FragColor = vec4(red, green, blue, 1.0);\n}\n"

    .line 92
    invoke-virtual {p0, p1, p2}, Lcom/example/hisdefog/FilterEngine;->loadShader(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->fragmentShader:I

    .line 93
    iget p2, p0, Lcom/example/hisdefog/FilterEngine;->vertexShader:I

    invoke-virtual {p0, p2, p1}, Lcom/example/hisdefog/FilterEngine;->linkProgram(II)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    const-string p2, "aPosition"

    .line 94
    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->aPositionLocation:I

    .line 95
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    const-string p2, "aTextureCoordinate"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->aTextureCoordLocation:I

    .line 96
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    const-string p2, "uTextureMatrix"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->uTextureMatrixLocation:I

    .line 97
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    const-string p2, "uTextureSampler"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->uTextureSamplerLocation:I

    .line 98
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    const-string p2, "delta"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->mDeltaLocation:I

    .line 99
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    const-string p2, "invA"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->mInvALocation:I

    return-void
.end method


# virtual methods
.method public createBuffer([F)Ljava/nio/FloatBuffer;
    .locals 2

    .line 119
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x4

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 120
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 121
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    .line 122
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public destroy()V
    .locals 2

    .line 195
    iget v0, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    iget v1, p0, Lcom/example/hisdefog/FilterEngine;->fragmentShader:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glDetachShader(II)V

    .line 196
    iget v0, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    iget v1, p0, Lcom/example/hisdefog/FilterEngine;->vertexShader:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glDetachShader(II)V

    .line 197
    iget v0, p0, Lcom/example/hisdefog/FilterEngine;->fragmentShader:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 198
    iget v0, p0, Lcom/example/hisdefog/FilterEngine;->vertexShader:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    const/4 v0, -0x1

    .line 199
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->fragmentShader:I

    .line 200
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->vertexShader:I

    .line 201
    iget v1, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 202
    iput v0, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    return-void
.end method

.method public drawTexture([F[F)V
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 151
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "para[0] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, p2, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "FilterEngine"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, p2, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget v2, p0, Lcom/example/hisdefog/FilterEngine;->mDeltaLocation:I

    aget v3, p2, v1

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 154
    iget v2, p0, Lcom/example/hisdefog/FilterEngine;->mInvALocation:I

    aget p2, p2, v0

    invoke-static {v2, p2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    :cond_0
    const p2, 0x84c0

    .line 158
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const p2, 0x8d65

    .line 159
    iget v2, p0, Lcom/example/hisdefog/FilterEngine;->mOESTextureId:I

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 160
    iget p2, p0, Lcom/example/hisdefog/FilterEngine;->uTextureSamplerLocation:I

    invoke-static {p2, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 161
    iget p2, p0, Lcom/example/hisdefog/FilterEngine;->uTextureMatrixLocation:I

    invoke-static {p2, v0, v1, p1, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 163
    iget-object p1, p0, Lcom/example/hisdefog/FilterEngine;->mBuffer:Ljava/nio/FloatBuffer;

    if-eqz p1, :cond_1

    .line 164
    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 165
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->aPositionLocation:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 166
    iget v2, p0, Lcom/example/hisdefog/FilterEngine;->aPositionLocation:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/16 v6, 0x10

    iget-object v7, p0, Lcom/example/hisdefog/FilterEngine;->mBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 168
    iget-object p1, p0, Lcom/example/hisdefog/FilterEngine;->mBuffer:Ljava/nio/FloatBuffer;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 169
    iget p1, p0, Lcom/example/hisdefog/FilterEngine;->aTextureCoordLocation:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 170
    iget v2, p0, Lcom/example/hisdefog/FilterEngine;->aTextureCoordLocation:I

    iget-object v7, p0, Lcom/example/hisdefog/FilterEngine;->mBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const/4 p0, 0x4

    const/4 p1, 0x6

    .line 172
    invoke-static {p0, v1, p1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    :cond_1
    return-void
.end method

.method public getBuffer()Ljava/nio/FloatBuffer;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/example/hisdefog/FilterEngine;->mBuffer:Ljava/nio/FloatBuffer;

    return-object p0
.end method

.method public getOESTextureId()I
    .locals 0

    .line 185
    iget p0, p0, Lcom/example/hisdefog/FilterEngine;->mOESTextureId:I

    return p0
.end method

.method public getShaderProgram()I
    .locals 0

    .line 177
    iget p0, p0, Lcom/example/hisdefog/FilterEngine;->mShaderProgram:I

    return p0
.end method

.method public linkProgram(II)I
    .locals 0

    .line 137
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result p0

    if-eqz p0, :cond_0

    .line 141
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 142
    invoke-static {p0, p2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 143
    invoke-static {p0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 145
    invoke-static {p0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    return p0

    .line 139
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Create Program Failed!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public loadShader(ILjava/lang/String;)I
    .locals 0

    .line 127
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    if-eqz p0, :cond_0

    .line 131
    invoke-static {p0, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 132
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    return p0

    .line 129
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Create Shader Failed!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOESTextureId(I)V
    .locals 0

    .line 189
    iput p1, p0, Lcom/example/hisdefog/FilterEngine;->mOESTextureId:I

    return-void
.end method
