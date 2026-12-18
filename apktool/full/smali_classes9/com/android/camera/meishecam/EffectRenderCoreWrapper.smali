.class public Lcom/android/camera/meishecam/EffectRenderCoreWrapper;
.super Ljava/lang/Object;
.source "EffectRenderCoreWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;
    }
.end annotation


# static fields
.field private static final POSITION_COORDINATE:Ljava/lang/String; = "position"

.field private static final TAG:Ljava/lang/String; = "EffectRenderCoreWrapper"

.field private static final TEXTURE_COORDINATE:Ljava/lang/String; = "inputTextureCoordinate"

.field private static final TEXTURE_UNIFORM:Ljava/lang/String; = "inputImageTexture"


# instance fields
.field private final mArraySyncObject:Ljava/lang/Object;

.field private mConvertProgramId:I

.field private mCurrentFilterEffectIndex:I

.field mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

.field private mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

.field private mDrawTextureBuffer:Ljava/nio/FloatBuffer;

.field private mDrawTextureProgramId:I

.field private mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

.field private mEffectRenderInit:Z

.field private mFrameBuffers:[I

.field private mGlCubeBuffer:Ljava/nio/FloatBuffer;

.field private mGlRenderTexture:I

.field mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

.field private mPreProcessTextures:I

.field private final mPreviewImageDataLock:Ljava/lang/Object;

.field private mTextureBuffer:Ljava/nio/FloatBuffer;

.field private mUseBufferMode:Z

.field private modifyTime:J

.field private start:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectRenderInit:Z

    const/4 v1, 0x0

    .line 33
    iput-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    const/4 v2, -0x1

    .line 34
    iput v2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    .line 37
    iput v2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    .line 38
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mArraySyncObject:Ljava/lang/Object;

    .line 40
    iput v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlRenderTexture:I

    .line 43
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreviewImageDataLock:Ljava/lang/Object;

    .line 45
    iput v2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    .line 49
    iput-boolean v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mUseBufferMode:Z

    .line 52
    iput-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    .line 53
    iput-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    .line 362
    iput-boolean v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->start:Z

    const-wide/16 v2, 0x0

    .line 363
    iput-wide v2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->modifyTime:J

    .line 74
    invoke-static {}, Lcom/android/camera/meishecam/engine/EffectEngine;->getInstance()Lcom/android/camera/meishecam/engine/EffectEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    .line 75
    new-instance v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    invoke-direct {v0}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;-><init>()V

    iput-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    .line 76
    new-instance v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    invoke-direct {v0}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;-><init>()V

    iput-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    .line 78
    iput-object v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    const-wide/16 v2, -0x1

    .line 79
    iput-wide v2, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    const-string v4, ""

    .line 80
    iput-object v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    .line 82
    iget-object p0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iput-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    .line 83
    iput-wide v2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    .line 84
    iput-object v4, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    return-void
.end method

.method private bufferToByte(Ljava/nio/ByteBuffer;)[B
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 153
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p0

    new-array p0, p0, [B

    const/4 v0, 0x0

    .line 154
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 155
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method private calcPreviewBufferPhysicalOrientation(IZI)I
    .locals 0

    const/16 p0, 0x2d

    if-le p3, p0, :cond_3

    const/16 p0, 0x13b

    if-lt p3, p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p0, 0x87

    if-ge p3, p0, :cond_1

    const/16 p0, 0x5a

    goto :goto_1

    :cond_1
    const/16 p0, 0xe1

    if-gt p3, p0, :cond_2

    const/16 p0, 0xb4

    goto :goto_1

    :cond_2
    const/16 p0, 0x10e

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x0

    :goto_1
    if-nez p2, :cond_4

    add-int/2addr p1, p0

    .line 174
    rem-int/lit16 p1, p1, 0x168

    goto :goto_2

    :cond_4
    sub-int/2addr p1, p0

    add-int/lit16 p1, p1, 0x168

    .line 176
    rem-int/lit16 p1, p1, 0x168

    :goto_2
    return p1
.end method

.method private createGlTexture(II)I
    .locals 13

    const v0, 0x84c0

    .line 270
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 271
    invoke-static {p1, p2}, Lcom/android/camera/meishecam/utils/GLUtils;->createGlTexture(II)I

    move-result v0

    const/16 v1, 0xde1

    .line 273
    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 274
    iget-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    new-array v3, v1, [I

    .line 275
    iput-object v3, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    .line 276
    invoke-static {v1, v3, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    :cond_0
    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    const/4 v9, 0x0

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/4 v12, 0x0

    move v7, p1

    move v8, p2

    .line 278
    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 279
    iget-object p0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    aget p0, p0, v2

    invoke-static {v0, p0, p1, p2}, Lcom/android/camera/meishecam/utils/EGLHelper;->bindFrameBuffer(IIII)V

    .line 280
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MEISHE_FILTER_PREVIEW createGlTexture size = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " x "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "   tex = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "EffectRenderCoreWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private preProcess(IIIIZ)I
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 292
    iget v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    const/4 v5, 0x4

    const/4 v6, 0x0

    if-gtz v4, :cond_0

    .line 293
    invoke-static {}, Lcom/android/camera/meishecam/utils/EGLHelper;->loadProgramForSurfaceTexture()I

    move-result v4

    iput v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    .line 295
    sget-object v4, Lcom/android/camera/meishecam/utils/EGLHelper;->CUBE:[F

    array-length v7, v4

    mul-int/2addr v7, v5

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 296
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 297
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v7

    iput-object v7, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlCubeBuffer:Ljava/nio/FloatBuffer;

    .line 298
    invoke-virtual {v7, v4}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 300
    sget-object v4, Lcom/android/camera/meishecam/utils/EGLHelper;->TEXTURE_NO_ROTATION:[F

    array-length v7, v4

    mul-int/2addr v7, v5

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 301
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 302
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v7

    iput-object v7, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mTextureBuffer:Ljava/nio/FloatBuffer;

    .line 303
    invoke-virtual {v7}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 304
    iget-object v7, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v7, v4}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 307
    :cond_0
    iget v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    const/4 v7, -0x1

    if-gez v4, :cond_1

    return v7

    :cond_1
    const/4 v4, 0x1

    move/from16 v8, p4

    move/from16 v9, p5

    .line 311
    invoke-static {v8, v4, v9}, Lcom/android/camera/meishecam/utils/EGLHelper;->getRotation(IZZ)[F

    move-result-object v4

    .line 312
    iget-object v8, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v8}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 313
    iget-object v8, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v8, v4}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const-string v4, "preProcess"

    .line 314
    invoke-static {v4}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 316
    iget v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    invoke-static {v4}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const-string v4, "glUseProgram"

    .line 317
    invoke-static {v4}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 319
    iget v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    if-gtz v4, :cond_2

    .line 320
    invoke-direct {v0, v2, v3}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->createGlTexture(II)I

    move-result v4

    iput v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    .line 323
    :cond_2
    iget v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    const/16 v8, 0xde1

    invoke-static {v8, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v4, 0x2800

    const v9, 0x46180400    # 9729.0f

    .line 324
    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v4, 0x2801

    .line 325
    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v4, 0x2802

    const v9, 0x47012f00    # 33071.0f

    .line 326
    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v4, 0x2803

    .line 327
    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 328
    iget-object v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    aget v4, v4, v6

    const v9, 0x8d40

    invoke-static {v9, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v4, 0x8ce0

    .line 329
    iget v10, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    invoke-static {v9, v4, v8, v10, v6}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 331
    iget-object v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlCubeBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v4, v6}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 332
    iget v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    const-string v8, "position"

    invoke-static {v4, v8}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v4

    const/4 v11, 0x2

    const/16 v12, 0x1406

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 333
    iget-object v15, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlCubeBuffer:Ljava/nio/FloatBuffer;

    move v10, v4

    invoke-static/range {v10 .. v15}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 334
    invoke-static {v4}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const-string v8, "glEnableVertexAttributeArray"

    .line 335
    invoke-static {v8}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 337
    iget-object v10, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v10}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 338
    iget v10, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    const-string v11, "inputTextureCoordinate"

    invoke-static {v10, v11}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v10

    const/4 v13, 0x2

    const/16 v14, 0x1406

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 339
    iget-object v11, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mTextureBuffer:Ljava/nio/FloatBuffer;

    move v12, v10

    move-object/from16 v17, v11

    invoke-static/range {v12 .. v17}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 340
    invoke-static {v10}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 341
    invoke-static {v8}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    const-string v8, "glBindTexture"

    const v11, 0x8d65

    const v12, 0x84c0

    if-eq v1, v7, :cond_3

    .line 344
    invoke-static {v11, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 345
    iget v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    const-string v7, "inputImageTexture"

    invoke-static {v1, v7}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    .line 346
    invoke-static {v12}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 347
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 348
    invoke-static {v8}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 350
    :cond_3
    invoke-static {v12}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 351
    invoke-static {v6, v6, v2, v3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/4 v1, 0x5

    .line 352
    invoke-static {v1, v6, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 353
    invoke-static {v4}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 354
    invoke-static {v10}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 355
    invoke-static {v11, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 356
    invoke-static {v8}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 357
    invoke-static {v9, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 358
    invoke-static {v6}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 359
    iget v0, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    return v0
.end method

.method private processGeneralFilter(Lcom/meicam/effect/sdk/NvsEffect;IIIIJ)Z
    .locals 8

    .line 366
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-wide v5, p6

    move v7, p5

    invoke-virtual/range {v0 .. v7}, Lcom/android/camera/meishecam/engine/EffectEngine;->renderEffect(Lcom/meicam/effect/sdk/NvsEffect;IIIJI)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public addNewRenderEffect(Lcom/meicam/effect/sdk/NvsEffect;Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_PREVIEW]_addNewRenderEffect = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EffectRenderCoreWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    if-eqz p0, :cond_1

    .line 94
    iget-object v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    iput-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    .line 95
    iget-wide v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    iput-wide v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    .line 96
    iget-object v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    .line 98
    iput-object p1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    const-wide/16 p0, -0x1

    .line 99
    iput-wide p0, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    .line 100
    iput-object p2, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public destroyGlResource()V
    .locals 4

    const-string v0, "EffectRenderCoreWrapper"

    const-string v1, "[MEISHE_FILTER_PREVIEW]_destroyGlResource"

    .line 244
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    iget v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlRenderTexture:I

    const/4 v1, -0x1

    if-lez v0, :cond_0

    .line 246
    invoke-static {v0}, Lcom/android/camera/meishecam/utils/GLUtils;->destroyGlTexture(I)V

    .line 247
    iput v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlRenderTexture:I

    .line 250
    :cond_0
    iget v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    if-lez v0, :cond_1

    .line 251
    invoke-static {v0}, Lcom/android/camera/meishecam/utils/GLUtils;->destroyGlTexture(I)V

    .line 252
    iput v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mPreProcessTextures:I

    .line 255
    :cond_1
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 256
    invoke-static {v2, v0, v3}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    const/4 v0, 0x0

    .line 257
    iput-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mFrameBuffers:[I

    .line 260
    :cond_2
    iget v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    if-lez v0, :cond_3

    .line 261
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 263
    :cond_3
    iput v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    .line 264
    iget v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    if-lez v0, :cond_4

    .line 265
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 267
    :cond_4
    iput v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mConvertProgramId:I

    return-void
.end method

.method public drawTexture(IIIII)V
    .locals 9

    .line 186
    iget v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-gez v0, :cond_0

    .line 187
    invoke-static {}, Lcom/android/camera/meishecam/utils/EGLHelper;->loadProgramForTexture()I

    move-result v0

    iput v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    .line 188
    sget-object v0, Lcom/android/camera/meishecam/utils/EGLHelper;->CUBE:[F

    array-length v3, v0

    mul-int/2addr v3, v1

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    iput-object v3, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    .line 189
    invoke-virtual {v3, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 191
    sget-object v0, Lcom/android/camera/meishecam/utils/EGLHelper;->TEXTURE_NO_ROTATION:[F

    array-length v3, v0

    mul-int/2addr v3, v1

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    iput-object v3, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureBuffer:Ljava/nio/FloatBuffer;

    .line 192
    invoke-virtual {v3}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 193
    iget-object v3, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v3, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    :cond_0
    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    int-to-float p3, p4

    int-to-float p4, p5

    div-float/2addr p3, p4

    cmpl-float p4, p2, p3

    const/high16 p5, 0x3f800000    # 1.0f

    if-lez p4, :cond_1

    div-float/2addr p2, p3

    move p3, p5

    move p5, p2

    goto :goto_0

    :cond_1
    div-float/2addr p3, p2

    .line 206
    :goto_0
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    neg-float p4, p5

    invoke-virtual {p2, v2, p4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 207
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x1

    invoke-virtual {p2, v0, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 208
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x2

    invoke-virtual {p2, v0, p5}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 209
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x3

    invoke-virtual {p2, v0, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 210
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, v1, p4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 211
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    neg-float p3, p3

    const/4 p4, 0x5

    invoke-virtual {p2, p4, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 212
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x6

    invoke-virtual {p2, v0, p5}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 213
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    const/4 p5, 0x7

    invoke-virtual {p2, p5, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 214
    iget-object p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 215
    iget p2, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const p2, 0x84c0

    .line 216
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 p3, 0xde1

    .line 217
    invoke-static {p3, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 219
    iget-object p1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p1, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 220
    iget p1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    const-string p5, "position"

    invoke-static {p1, p5}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 221
    iget-object v8, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawGlCubeBuffer:Ljava/nio/FloatBuffer;

    move v3, p1

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 222
    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 224
    iget-object p5, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p5, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 225
    iget p5, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    const-string v0, "inputTextureCoordinate"

    invoke-static {p5, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p5

    .line 226
    iget-object v8, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureBuffer:Ljava/nio/FloatBuffer;

    move v3, p5

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 227
    invoke-static {p5}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 229
    iget p0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    const-string v0, "inputImageTexture"

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p0

    .line 230
    invoke-static {p0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 232
    invoke-static {p4, v2, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 233
    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 234
    invoke-static {p5}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 235
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 236
    invoke-static {p3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 237
    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    return-void
.end method

.method public reSetTransformStart()V
    .locals 2

    const/4 v0, 0x0

    .line 370
    iput-boolean v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->start:Z

    const-wide/16 v0, 0x0

    .line 371
    iput-wide v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->modifyTime:J

    return-void
.end method

.method public renderVideoEffect(IZIIJIIZIZZ)I
    .locals 9

    move-object v6, p0

    move/from16 v0, p12

    .line 110
    invoke-virtual {p0, v0}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->setBufferMode(Z)V

    .line 112
    iget-boolean v0, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectRenderInit:Z

    if-nez v0, :cond_0

    .line 113
    iget-object v0, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v0}, Lcom/android/camera/meishecam/engine/EffectEngine;->initRenderCore()Z

    move-result v0

    iput-boolean v0, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectRenderInit:Z

    :cond_0
    if-eqz p2, :cond_1

    move-object v0, p0

    move v1, p1

    move v2, p3

    move v3, p4

    move/from16 v4, p7

    move/from16 v5, p9

    .line 118
    invoke-direct/range {v0 .. v5}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->preProcess(IIIIZ)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, p1

    :goto_0
    const-string v1, "preProcess"

    .line 120
    invoke-static {v1}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 123
    iget v1, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlRenderTexture:I

    if-gtz v1, :cond_2

    move v1, p3

    move v2, p4

    .line 124
    invoke-direct {p0, p3, p4}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->createGlTexture(II)I

    move-result v3

    iput v3, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlRenderTexture:I

    goto :goto_1

    :cond_2
    move v1, p3

    move v2, p4

    :goto_1
    const-string v3, "createGLTexture"

    .line 126
    invoke-static {v3}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 128
    iget v3, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mGlRenderTexture:I

    .line 130
    iget-object v4, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v4, v4, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    const-string v5, "EffectRenderCoreWrapper"

    if-nez v4, :cond_3

    const-string v0, "[MEISHE_FILTER_PREVIEW] renderVideoEffect mCurrentItem.effectPtr == null, return inputTex"

    .line 131
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 134
    :cond_3
    iget-object v4, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v4, v4, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    if-eqz v4, :cond_4

    .line 135
    iget-object v7, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v7, v4}, Lcom/android/camera/meishecam/engine/EffectEngine;->releaseTextureEffect(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 136
    iget-object v4, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    const/4 v7, 0x0

    iput-object v7, v4, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    const-wide/16 v7, -0x1

    .line 137
    iput-wide v7, v4, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    const-string v7, ""

    .line 138
    iput-object v7, v4, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    .line 141
    :cond_4
    iget-object v4, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v4, v4, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    const-wide/16 v7, 0x3e8

    mul-long/2addr v7, p5

    move-object p5, p0

    move-object p6, v4

    move/from16 p7, v0

    move/from16 p8, p3

    move/from16 p9, p4

    move/from16 p10, v3

    move-wide/from16 p11, v7

    invoke-direct/range {p5 .. p12}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->processGeneralFilter(Lcom/meicam/effect/sdk/NvsEffect;IIIIJ)Z

    move-result v0

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_PREVIEW] renderVideoEffect ret = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "  mCurrentFilterEffectIndex = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentFilterEffectIndex:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "  outRenderTex = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "  mCurrentItem.effectPtr =  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v6, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v0, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "ProcessSingleFilter"

    .line 144
    invoke-static {v0}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    return v3
.end method

.method public setBufferMode(Z)V
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mUseBufferMode:Z

    if-eq v0, p1, :cond_0

    .line 59
    iput-boolean p1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mUseBufferMode:Z

    const/4 p1, -0x1

    .line 60
    iput p1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mDrawTextureProgramId:I

    :cond_0
    return-void
.end method

.method public setCurrentPreviewEffectIndex(I)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentFilterEffectIndex:I

    return-void
.end method

.method public uninitPreview(I)V
    .locals 6

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_UNIT]_uninitPreview mLastItem.effectPtr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v1, v1, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EffectRenderCoreWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v0, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    const-string v1, ""

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    .line 376
    iget-object v5, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v5, v0}, Lcom/android/camera/meishecam/engine/EffectEngine;->releaseTextureEffect(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 377
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mCurrentItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iput-object v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    .line 378
    iput-wide v2, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    .line 379
    iput-object v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iget-object v0, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    if-eqz v0, :cond_1

    .line 382
    iget-object v5, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v5, v0}, Lcom/android/camera/meishecam/engine/EffectEngine;->releaseTextureEffect(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 383
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mLastItem:Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;

    iput-object v4, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

    .line 384
    iput-wide v2, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->startTimeStamp:J

    .line 385
    iput-object v1, v0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;->markTag:Ljava/lang/String;

    .line 387
    :cond_1
    iget-object v0, p0, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v0, p1}, Lcom/android/camera/meishecam/engine/EffectEngine;->uninitPreview(I)V

    .line 388
    invoke-virtual {p0}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->destroyGlResource()V

    return-void
.end method
