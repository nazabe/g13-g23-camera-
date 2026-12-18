.class public Lcom/android/camera/encoder/utils/GLDrawer2D;
.super Ljava/lang/Object;
.source "GLDrawer2D.java"


# static fields
.field private static final DEBUG:Z = true

.field private static final FLOAT_SZ:I = 0x4

.field private static final TAG:Ljava/lang/String; = "MOTOCAM__GLDrawer2D"

.field private static final TEXCOORD:[F

.field private static final TEXCOORD_flipx:[F

.field private static final TEXCOORD_flipy:[F

.field private static final TEXCOORD_flipy_flipx:[F

.field private static final VERTEX_NUM:I = 0x4

.field private static final VERTEX_SZ:I = 0x8

.field private static final VERTICES:[F

.field private static final fss:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D sTexture;\nvarying highp vec2 vTextureCoord;\nvoid main() {\n  gl_FragColor = texture2D(sTexture, vTextureCoord);\n}"

.field private static final vss:Ljava/lang/String; = "uniform mat4 uMVPMatrix;\nuniform mat4 uTexMatrix;\nattribute highp vec4 aPosition;\nattribute highp vec4 aTextureCoord;\nvarying highp vec2 vTextureCoord;\n\nvoid main() {\n\tgl_Position = uMVPMatrix * aPosition;\n\tvTextureCoord = (uTexMatrix * aTextureCoord).xy;\n}\n"


# instance fields
.field private hProgram:I

.field private final mMvpMatrix:[F

.field maPositionLoc:I

.field maTextureCoordLoc:I

.field muMVPMatrixLoc:I

.field muTexMatrixLoc:I

.field private final pTexCoord:Ljava/nio/FloatBuffer;

.field private final pVertex:Ljava/nio/FloatBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 37
    fill-array-data v1, :array_0

    sput-object v1, Lcom/android/camera/encoder/utils/GLDrawer2D;->VERTICES:[F

    new-array v1, v0, [F

    .line 38
    fill-array-data v1, :array_1

    sput-object v1, Lcom/android/camera/encoder/utils/GLDrawer2D;->TEXCOORD:[F

    new-array v1, v0, [F

    .line 39
    fill-array-data v1, :array_2

    sput-object v1, Lcom/android/camera/encoder/utils/GLDrawer2D;->TEXCOORD_flipy:[F

    new-array v1, v0, [F

    .line 40
    fill-array-data v1, :array_3

    sput-object v1, Lcom/android/camera/encoder/utils/GLDrawer2D;->TEXCOORD_flipy_flipx:[F

    new-array v0, v0, [F

    .line 41
    fill-array-data v0, :array_4

    sput-object v0, Lcom/android/camera/encoder/utils/GLDrawer2D;->TEXCOORD_flipx:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_3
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

    :array_4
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

.method public constructor <init>()V
    .locals 9

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 50
    iput-object v0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->mMvpMatrix:[F

    const/16 v1, 0x20

    .line 60
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 61
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v8

    iput-object v8, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->pVertex:Ljava/nio/FloatBuffer;

    .line 62
    sget-object v2, Lcom/android/camera/encoder/utils/GLDrawer2D;->VERTICES:[F

    invoke-virtual {v8, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 63
    invoke-virtual {v8}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    .line 64
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 65
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->pTexCoord:Ljava/nio/FloatBuffer;

    .line 66
    sget-object v2, Lcom/android/camera/encoder/utils/GLDrawer2D;->TEXCOORD_flipx:[F

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 67
    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    const-string v2, "uniform mat4 uMVPMatrix;\nuniform mat4 uTexMatrix;\nattribute highp vec4 aPosition;\nattribute highp vec4 aTextureCoord;\nvarying highp vec2 vTextureCoord;\n\nvoid main() {\n\tgl_Position = uMVPMatrix * aPosition;\n\tvTextureCoord = (uTexMatrix * aTextureCoord).xy;\n}\n"

    const-string v3, "precision mediump float;\nuniform sampler2D sTexture;\nvarying highp vec2 vTextureCoord;\nvoid main() {\n  gl_FragColor = texture2D(sTexture, vTextureCoord);\n}"

    .line 69
    invoke-static {v2, v3}, Lcom/android/camera/encoder/utils/GLDrawer2D;->loadShader(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    .line 70
    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 71
    iget v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    const-string v3, "aPosition"

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->maPositionLoc:I

    .line 72
    iget v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    const-string v3, "aTextureCoord"

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->maTextureCoordLoc:I

    .line 73
    iget v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    const-string v3, "uMVPMatrix"

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->muMVPMatrixLoc:I

    .line 74
    iget v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    const-string v3, "uTexMatrix"

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->muTexMatrixLoc:I

    const/4 v2, 0x0

    .line 76
    invoke-static {v0, v2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 77
    iget v3, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->muMVPMatrixLoc:I

    const/4 v4, 0x1

    invoke-static {v3, v4, v2, v0, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 78
    iget v3, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->muTexMatrixLoc:I

    invoke-static {v3, v4, v2, v0, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 79
    iget v3, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->maPositionLoc:I

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    const/16 v7, 0x8

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 80
    iget v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->maTextureCoordLoc:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object v7, v1

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 81
    iget v0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->maPositionLoc:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 82
    iget p0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->maTextureCoordLoc:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    return-void
.end method

.method public static deleteTex(I)V
    .locals 2

    const-string v0, "MOTOCAM__GLDrawer2D"

    const-string v1, "deleteTex:"

    .line 147
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    filled-new-array {p0}, [I

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 149
    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    return-void
.end method

.method public static initTex()I
    .locals 5

    const-string v0, "MOTOCAM__GLDrawer2D"

    const-string v1, "initTex:"

    .line 128
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 130
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v0, v1, v2

    const v3, 0x8d65

    .line 131
    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2802

    const v4, 0x812f

    .line 132
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 134
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2801

    const/16 v4, 0x2600

    .line 136
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2800

    .line 138
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    aget v0, v1, v2

    return v0
.end method

.method public static loadShader(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    const-string v0, "loadShader:"

    const-string v1, "MOTOCAM__GLDrawer2D"

    .line 159
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x8b31

    .line 160
    invoke-static {v0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v0

    .line 161
    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 162
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p0, 0x1

    new-array p0, p0, [I

    const v2, 0x8b81

    const/4 v3, 0x0

    .line 164
    invoke-static {v0, v2, p0, v3}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget v4, p0, v3

    if-nez v4, :cond_0

    .line 166
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to compile vertex shader:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-static {v0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 166
    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    move v0, v3

    :cond_0
    const v4, 0x8b30

    .line 172
    invoke-static {v4}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v4

    .line 173
    invoke-static {v4, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 174
    invoke-static {v4}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 175
    invoke-static {v4, v2, p0, v3}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget p0, p0, v3

    if-nez p0, :cond_1

    .line 177
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Failed to compile fragment shader:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    invoke-static {v4}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 177
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    invoke-static {v4}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    goto :goto_0

    :cond_1
    move v3, v4

    .line 183
    :goto_0
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result p0

    .line 184
    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 185
    invoke-static {p0, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 186
    invoke-static {p0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    return p0
.end method


# virtual methods
.method public draw(I[F)V
    .locals 3

    .line 100
    iget v0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 102
    iget v2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->muTexMatrixLoc:I

    invoke-static {v2, v0, v1, p2, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 103
    :cond_0
    iget p2, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->muMVPMatrixLoc:I

    iget-object p0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->mMvpMatrix:[F

    invoke-static {p2, v0, v1, p0, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const p0, 0x84c0

    .line 104
    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 p0, 0xde1

    .line 105
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/4 p1, 0x5

    const/4 p2, 0x4

    .line 106
    invoke-static {p1, v1, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 107
    invoke-static {p0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 108
    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    return-void
.end method

.method public release()V
    .locals 1

    .line 89
    iget v0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    if-ltz v0, :cond_0

    .line 90
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    :cond_0
    const/4 v0, -0x1

    .line 91
    iput v0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->hProgram:I

    return-void
.end method

.method public setMatrix([FI)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 117
    array-length v1, p1

    add-int/lit8 v2, p2, 0x10

    if-lt v1, v2, :cond_0

    .line 118
    iget-object p0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->mMvpMatrix:[F

    const/16 v1, 0x10

    invoke-static {p1, p2, p0, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 120
    :cond_0
    iget-object p0, p0, Lcom/android/camera/encoder/utils/GLDrawer2D;->mMvpMatrix:[F

    invoke-static {p0, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    :goto_0
    return-void
.end method
