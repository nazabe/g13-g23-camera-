.class public Lcom/android/camera/GLUtils/OpenGLUtils;
.super Ljava/lang/Object;
.source "OpenGLUtils.java"


# static fields
.field public static final GL_NOT_INIT:I = -0x1

.field public static final GL_NOT_TEXTURE:I = -0x1

.field public static final IDENTITY_MATRIX:[F

.field private static final SIZEOF_FLOAT:I = 0x4

.field private static final SIZEOF_SHORT:I = 0x2

.field public static final TAG:Ljava/lang/String; = "MOTOCAM_OpenGLUtils"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 43
    sput-object v0, Lcom/android/camera/GLUtils/OpenGLUtils;->IDENTITY_MATRIX:[F

    const/4 v1, 0x0

    .line 44
    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindTexture(III)V
    .locals 1

    const/16 v0, 0xde1

    .line 537
    invoke-static {p0, p1, p2, v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->bindTexture(IIII)V

    return-void
.end method

.method public static bindTexture(IIII)V
    .locals 1

    const/16 v0, 0x1f

    if-gt p2, v0, :cond_0

    const v0, 0x84c0

    add-int/2addr v0, p2

    .line 552
    invoke-static {v0}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 553
    invoke-static {p3, p1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 554
    invoke-static {p0, p2}, Landroid/opengl/GLES30;->glUniform1i(II)V

    return-void

    .line 550
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "index must be no more than 31!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static checkGlError(Ljava/lang/String;)V
    .locals 2

    .line 188
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": glError 0x"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MOTOCAM_OpenGLUtils"

    .line 191
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static createFloatBuffer(Ljava/util/ArrayList;)Ljava/nio/FloatBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)",
            "Ljava/nio/FloatBuffer;"
        }
    .end annotation

    .line 216
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 218
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 220
    :cond_0
    invoke-static {v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->createFloatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static createFloatBuffer([F)Ljava/nio/FloatBuffer;
    .locals 2

    .line 202
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 203
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 204
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 205
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    const/4 p0, 0x0

    .line 206
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method

.method public static createFrameBuffer([I[III)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    .line 259
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v2, p0, v3}, Landroid/opengl/GLES30;->glGenFramebuffers(I[II)V

    .line 260
    array-length v2, v1

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    move v2, v3

    .line 261
    :goto_0
    array-length v4, v1

    if-ge v2, v4, :cond_0

    .line 262
    aget v4, v1, v2

    const/16 v5, 0xde1

    invoke-static {v5, v4}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v6, 0xde1

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/4 v11, 0x0

    const/16 v12, 0x1908

    const/16 v13, 0x1401

    const/4 v14, 0x0

    move/from16 v9, p2

    move/from16 v10, p3

    .line 263
    invoke-static/range {v6 .. v14}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/16 v4, 0x2800

    const v6, 0x46180400    # 9729.0f

    .line 265
    invoke-static {v5, v4, v6}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v4, 0x2801

    .line 267
    invoke-static {v5, v4, v6}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v4, 0x2802

    const v6, 0x47012f00    # 33071.0f

    .line 269
    invoke-static {v5, v4, v6}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v4, 0x2803

    .line 271
    invoke-static {v5, v4, v6}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    .line 273
    aget v4, v0, v2

    const v6, 0x8d40

    invoke-static {v6, v4}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    const v4, 0x8ce0

    .line 274
    aget v7, v1, v2

    invoke-static {v6, v4, v5, v7, v3}, Landroid/opengl/GLES30;->glFramebufferTexture2D(IIIII)V

    .line 276
    invoke-static {v5, v3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 277
    invoke-static {v6, v3}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "createFrameBuffer"

    .line 279
    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    return-void
.end method

.method public static createOESTexture()I
    .locals 1

    const v0, 0x8d65

    .line 517
    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->createTexture(I)I

    move-result v0

    return v0
.end method

.method public static createOESTextureObject()[I
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 648
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v0, v1, v2

    const v3, 0x8d65

    .line 649
    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2801

    const/high16 v4, 0x46180000    # 9728.0f

    .line 650
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    const v4, 0x46180400    # 9729.0f

    .line 652
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v4, 0x47012f00    # 33071.0f

    .line 654
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2803

    .line 656
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 658
    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-object v1
.end method

.method public static declared-synchronized createProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    const-class v0, Lcom/android/camera/GLUtils/OpenGLUtils;

    monitor-enter v0

    const v1, 0x8b31

    .line 123
    :try_start_0
    invoke-static {v1, p0}, Lcom/android/camera/GLUtils/OpenGLUtils;->loadShader(ILjava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 125
    monitor-exit v0

    return v1

    :cond_0
    const v2, 0x8b30

    .line 127
    :try_start_1
    invoke-static {v2, p1}, Lcom/android/camera/GLUtils/OpenGLUtils;->loadShader(ILjava/lang/String;)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_1

    .line 129
    monitor-exit v0

    return v1

    .line 132
    :cond_1
    :try_start_2
    invoke-static {}, Landroid/opengl/GLES30;->glCreateProgram()I

    move-result v2

    const-string v3, "glCreateProgram"

    .line 133
    invoke-static {v3}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    if-nez v2, :cond_2

    const-string v3, "MOTOCAM_OpenGLUtils"

    const-string v4, "Could not create program"

    .line 135
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    :cond_2
    invoke-static {v2, p0}, Landroid/opengl/GLES30;->glAttachShader(II)V

    const-string v3, "glAttachShader"

    .line 138
    invoke-static {v3}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    .line 139
    invoke-static {v2, p1}, Landroid/opengl/GLES30;->glAttachShader(II)V

    const-string v3, "glAttachShader"

    .line 140
    invoke-static {v3}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    .line 141
    invoke-static {v2}, Landroid/opengl/GLES30;->glLinkProgram(I)V

    const/4 v3, 0x1

    new-array v4, v3, [I

    const v5, 0x8b82

    .line 143
    invoke-static {v2, v5, v4, v1}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    aget v4, v4, v1

    if-eq v4, v3, :cond_3

    const-string v3, "MOTOCAM_OpenGLUtils"

    const-string v4, "Could not link program: "

    .line 145
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "MOTOCAM_OpenGLUtils"

    .line 146
    invoke-static {v2}, Landroid/opengl/GLES30;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-static {v2}, Landroid/opengl/GLES30;->glDeleteProgram(I)V

    goto :goto_0

    :cond_3
    move v1, v2

    :goto_0
    if-lez p0, :cond_4

    .line 151
    invoke-static {v1, p0}, Landroid/opengl/GLES30;->glDetachShader(II)V

    .line 152
    invoke-static {p0}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    :cond_4
    if-lez p1, :cond_5

    .line 155
    invoke-static {v1, p1}, Landroid/opengl/GLES30;->glDetachShader(II)V

    .line 156
    invoke-static {p1}, Landroid/opengl/GLES30;->glDeleteShader(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 158
    :cond_5
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static createShortBuffer(Ljava/util/ArrayList;)Ljava/nio/ShortBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Short;",
            ">;)",
            "Ljava/nio/ShortBuffer;"
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [S

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 245
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Short;

    invoke-virtual {v3}, Ljava/lang/Short;->shortValue()S

    move-result v3

    aput-short v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 247
    :cond_0
    invoke-static {v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->createShortBuffer([S)Ljava/nio/ShortBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static createShortBuffer([S)Ljava/nio/ShortBuffer;
    .locals 2

    .line 229
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 230
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 231
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    .line 232
    invoke-virtual {v0, p0}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    const/4 p0, 0x0

    .line 233
    invoke-virtual {v0, p0}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method

.method public static createTexture(I)I
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 289
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    const-string v0, "glGenTextures"

    .line 290
    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    aget v0, v1, v2

    .line 292
    invoke-static {p0, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "glBindTexture "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    const/16 v1, 0x2801

    const v2, 0x46180400    # 9729.0f

    .line 294
    invoke-static {p0, v1, v2}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v1, 0x2800

    .line 295
    invoke-static {p0, v1, v2}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v1, 0x2802

    const v2, 0x47012f00    # 33071.0f

    .line 296
    invoke-static {p0, v1, v2}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v1, 0x2803

    .line 297
    invoke-static {p0, v1, v2}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const-string p0, "glTexParameter"

    .line 298
    invoke-static {p0}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    return v0
.end method

.method public static createTexture(Landroid/graphics/Bitmap;)I
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    if-eqz p0, :cond_0

    .line 309
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 311
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    const-string v0, "glGenTexture"

    .line 312
    invoke-static {v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    aget v0, v1, v2

    const/16 v3, 0xde1

    .line 314
    invoke-static {v3, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v0, 0x2801

    const v4, 0x46180400    # 9729.0f

    .line 316
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    .line 319
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v4, 0x47012f00    # 33071.0f

    .line 322
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2803

    .line 325
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    .line 328
    invoke-static {v3, v2, p0, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    aget p0, v1, v2

    return p0

    :cond_0
    return v2
.end method

.method public static createTexture(Landroid/graphics/Bitmap;I)I
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    .line 343
    invoke-static {p0}, Lcom/android/camera/GLUtils/OpenGLUtils;->createTexture(Landroid/graphics/Bitmap;)I

    move-result p0

    aput p0, v0, v2

    goto :goto_0

    :cond_0
    aput p1, v0, v2

    if-eqz p0, :cond_1

    .line 346
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_1

    aget p1, v0, v2

    const/16 v1, 0xde1

    .line 347
    invoke-static {v1, p1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 348
    invoke-static {v1, v2, v2, v2, p0}, Landroid/opengl/GLUtils;->texSubImage2D(IIIILandroid/graphics/Bitmap;)V

    :cond_1
    :goto_0
    aget p0, v0, v2

    return p0
.end method

.method public static createTexture(Ljava/lang/String;)I
    .locals 6

    const/4 v0, -0x1

    .line 454
    filled-new-array {v0}, [I

    move-result-object v1

    .line 455
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 458
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    .line 459
    aget v0, v1, v2

    if-eqz v0, :cond_1

    .line 460
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 461
    aget v3, v1, v2

    const/16 v4, 0xde1

    invoke-static {v4, v3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v3, 0x2800

    const v5, 0x46180400    # 9729.0f

    .line 463
    invoke-static {v4, v3, v5}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v3, 0x2801

    .line 465
    invoke-static {v4, v3, v5}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v3, 0x2802

    const v5, 0x47012f00    # 33071.0f

    .line 467
    invoke-static {v4, v3, v5}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v3, 0x2803

    .line 469
    invoke-static {v4, v3, v5}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    .line 471
    invoke-static {v4, v2, v0, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 472
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 474
    :cond_1
    aget v0, v1, v2

    if-eqz v0, :cond_2

    .line 477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "filePath:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", texture = "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, v1, v2

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "createTextureFromAssets"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    aget p0, v1, v2

    return p0

    .line 475
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Error loading texture."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static createTexture(Ljava/nio/ByteBuffer;II)I
    .locals 13

    .line 388
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    mul-int v1, p1, p2

    mul-int/lit8 v1, v1, 0x4

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    new-array v10, v0, [I

    const/4 v11, 0x0

    .line 392
    invoke-static {v0, v10, v11}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    aget v0, v10, v11

    if-nez v0, :cond_0

    const-string v0, "MOTOCAM_OpenGLUtils"

    const-string v1, "Failed at glGenTextures"

    .line 394
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v11

    :cond_0
    const/16 v12, 0xde1

    .line 398
    invoke-static {v12, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v0, 0x2800

    const v1, 0x46180400    # 9729.0f

    .line 400
    invoke-static {v12, v0, v1}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2801

    .line 402
    invoke-static {v12, v0, v1}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v1, 0x47012f00    # 33071.0f

    .line 404
    invoke-static {v12, v0, v1}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2803

    .line 406
    invoke-static {v12, v0, v1}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/16 v3, 0x1908

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    move v4, p1

    move v5, p2

    move-object v9, p0

    .line 408
    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 414
    invoke-static {v12, v11}, Landroid/opengl/GLES30;->glBindTexture(II)V

    aget v0, v10, v11

    return v0

    .line 389
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Illegal byte array"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static createTexture(Ljava/nio/ByteBuffer;III)I
    .locals 10

    .line 428
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    mul-int v1, p1, p2

    mul-int/lit8 v1, v1, 0x4

    if-ne v0, v1, :cond_1

    const/4 v0, -0x1

    if-ne p3, v0, :cond_0

    .line 433
    invoke-static {p0, p1, p2}, Lcom/android/camera/GLUtils/OpenGLUtils;->createTexture(Ljava/nio/ByteBuffer;II)I

    move-result p0

    return p0

    :cond_0
    const/16 v0, 0xde1

    .line 435
    invoke-static {v0, p3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    move v5, p1

    move v6, p2

    move-object v9, p0

    .line 436
    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    return p3

    .line 429
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Illegal byte array"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static createTexture([BII)I
    .locals 1

    const/4 v0, -0x1

    .line 362
    invoke-static {p0, p1, p2, v0}, Lcom/android/camera/GLUtils/OpenGLUtils;->createTexture([BIII)I

    move-result p0

    return p0
.end method

.method public static createTexture([BIII)I
    .locals 2

    .line 374
    array-length v0, p0

    mul-int v1, p1, p2

    mul-int/lit8 v1, v1, 0x4

    if-ne v0, v1, :cond_0

    .line 377
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/android/camera/GLUtils/OpenGLUtils;->createTexture(Ljava/nio/ByteBuffer;III)I

    move-result p0

    return p0

    .line 375
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Illegal byte array"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static createTextureFromAssets(Landroid/content/Context;Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 490
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    aget v0, v1, v2

    if-eqz v0, :cond_0

    .line 492
    invoke-static {p0, p1}, Lcom/android/camera/GLUtils/BitmapUtils;->getImageFromAssetsFile(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    aget p1, v1, v2

    const/16 v0, 0xde1

    .line 493
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 p1, 0x2800

    const v3, 0x46180400    # 9729.0f

    .line 495
    invoke-static {v0, p1, v3}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 p1, 0x2801

    .line 497
    invoke-static {v0, p1, v3}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 p1, 0x2802

    const v3, 0x47012f00    # 33071.0f

    .line 499
    invoke-static {v0, p1, v3}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 p1, 0x2803

    .line 501
    invoke-static {v0, p1, v3}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    .line 503
    invoke-static {v0, v2, p0, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 504
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    aget p0, v1, v2

    if-eqz p0, :cond_1

    return p0

    .line 507
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Error loading texture."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static deleteTexture(I)V
    .locals 2

    .line 526
    filled-new-array {p0}, [I

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 527
    invoke-static {v0, p0, v1}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    return-void
.end method

.method public static getErrorString(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 595
    invoke-static {p0}, Lcom/android/camera/GLUtils/OpenGLUtils;->getHex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "EGL_CONTEXT_LOST"

    return-object p0

    :pswitch_1
    const-string p0, "EGL_BAD_SURFACE"

    return-object p0

    :pswitch_2
    const-string p0, "EGL_BAD_PARAMETER"

    return-object p0

    :pswitch_3
    const-string p0, "EGL_BAD_NATIVE_WINDOW"

    return-object p0

    :pswitch_4
    const-string p0, "EGL_BAD_NATIVE_PIXMAP"

    return-object p0

    :pswitch_5
    const-string p0, "EGL_BAD_MATCH"

    return-object p0

    :pswitch_6
    const-string p0, "EGL_BAD_DISPLAY"

    return-object p0

    :pswitch_7
    const-string p0, "EGL_BAD_CURRENT_SURFACE"

    return-object p0

    :pswitch_8
    const-string p0, "EGL_BAD_CONTEXT"

    return-object p0

    :pswitch_9
    const-string p0, "EGL_BAD_CONFIG"

    return-object p0

    :pswitch_a
    const-string p0, "EGL_BAD_ATTRIBUTE"

    return-object p0

    :pswitch_b
    const-string p0, "EGL_BAD_ALLOC"

    return-object p0

    :pswitch_c
    const-string p0, "EGL_BAD_ACCESS"

    return-object p0

    :pswitch_d
    const-string p0, "EGL_NOT_INITIALIZED"

    return-object p0

    :pswitch_e
    const-string p0, "EGL_SUCCESS"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x3000
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getHex(I)Ljava/lang/String;
    .locals 2

    .line 600
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getShaderFromAssets(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 85
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 87
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    .line 89
    :goto_0
    invoke-static {p0}, Lcom/android/camera/GLUtils/OpenGLUtils;->getShaderStringFromStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getShaderFromFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 60
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 63
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v1

    .line 69
    :cond_1
    :try_start_0
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 71
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 73
    :goto_0
    invoke-static {v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->getShaderStringFromStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getShaderStringFromStream(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 102
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 103
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 106
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 108
    :cond_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 109
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 111
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return-object v0
.end method

.method public static glGenTextures([I)V
    .locals 5

    .line 627
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    move v0, v1

    .line 630
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_0

    .line 631
    aget v2, p0, v0

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v2, 0x2800

    const/16 v4, 0x2600

    .line 634
    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2801

    .line 635
    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2802

    const/16 v4, 0x2901

    .line 638
    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2803

    .line 639
    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 641
    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static loadProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [I

    const v1, 0x8b31

    .line 680
    invoke-static {p0, v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->loadShader(Ljava/lang/String;I)I

    move-result p0

    const-string v1, "Load Program"

    const/4 v2, 0x0

    if-nez p0, :cond_0

    const-string p0, "Vertex Shader Failed"

    .line 682
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_0
    const v3, 0x8b30

    .line 685
    invoke-static {p1, v3}, Lcom/android/camera/GLUtils/OpenGLUtils;->loadShader(Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_1

    const-string p0, "Fragment Shader Failed"

    .line 687
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 691
    :cond_1
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v3

    .line 693
    invoke-static {v3, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 694
    invoke-static {v3, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 696
    invoke-static {v3}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    const v4, 0x8b82

    .line 698
    invoke-static {v3, v4, v0, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v0, v0, v2

    if-gtz v0, :cond_2

    const-string p0, "Linking Failed"

    .line 700
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 703
    :cond_2
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 704
    invoke-static {p1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    return v3
.end method

.method public static loadShader(ILjava/lang/String;)I
    .locals 3

    .line 168
    invoke-static {p0}, Landroid/opengl/GLES30;->glCreateShader(I)I

    move-result v0

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "glCreateShader type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/camera/GLUtils/OpenGLUtils;->checkGlError(Ljava/lang/String;)V

    .line 170
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glShaderSource(ILjava/lang/String;)V

    .line 171
    invoke-static {v0}, Landroid/opengl/GLES30;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const v1, 0x8b81

    const/4 v2, 0x0

    .line 173
    invoke-static {v0, v1, p1, v2}, Landroid/opengl/GLES30;->glGetShaderiv(II[II)V

    aget p1, p1, v2

    if-nez p1, :cond_0

    .line 175
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not compile shader "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MOTOCAM_OpenGLUtils"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/opengl/GLES30;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-static {v0}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    move v0, v2

    :cond_0
    return v0
.end method

.method public static loadShader(Ljava/lang/String;I)I
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 664
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p1

    .line 665
    invoke-static {p1, p0}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 666
    invoke-static {p1}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const p0, 0x8b81

    const/4 v1, 0x0

    .line 667
    invoke-static {p1, p0, v0, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget p0, v0, v1

    if-nez p0, :cond_0

    .line 669
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Compilation\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Load Shader Failed"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    return p1
.end method

.method public static loadTexture(Landroid/graphics/Bitmap;IZ)I
    .locals 4

    const/4 v0, -0x1

    .line 604
    filled-new-array {v0}, [I

    move-result-object v1

    const/16 v2, 0xde1

    const/4 v3, 0x0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    .line 606
    invoke-static {p1, v1, v3}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 607
    aget p1, v1, v3

    invoke-static {v2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 p1, 0x2800

    const v0, 0x46180400    # 9729.0f

    .line 608
    invoke-static {v2, p1, v0}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p1, 0x2801

    .line 609
    invoke-static {v2, p1, v0}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p1, 0x2802

    const v0, 0x46240400    # 10497.0f

    .line 611
    invoke-static {v2, p1, v0}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p1, 0x2803

    .line 612
    invoke-static {v2, p1, v0}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 614
    invoke-static {v2, v3, p0, v3}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    goto :goto_0

    .line 616
    :cond_0
    invoke-static {v2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 617
    invoke-static {v2, v3, v3, v3, p0}, Landroid/opengl/GLUtils;->texSubImage2D(IIIILandroid/graphics/Bitmap;)V

    .line 618
    aput p1, v1, v3

    :goto_0
    if-eqz p2, :cond_1

    .line 621
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 623
    :cond_1
    aget p0, v1, v3

    return p0
.end method
