.class public Lcom/android/camera/deepportrait/CamGLRenderer;
.super Ljava/lang/Object;
.source "CamGLRenderer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# static fields
.field private static final TAG:Ljava/lang/String; = "<dp><app><CamGLRenderer>"


# instance fields
.field private final NUM_PROGRAMS:I

.field private final ROTATE_MASK:Z

.field private final SHOW_LOGS:Z

.field private final blurType:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

.field private currentTime:J

.field private final flipNone:[F

.field private final flipX:[F

.field private final flipXY:[F

.field private final flipY:[F

.field private mActive:Ljava/lang/Boolean;

.field private mBackGroundRGBHandle:I

.field private mBlurLevel:I

.field private mBlurProgramHandle:I

.field mBokehEffect:Ljava/lang/Boolean;

.field private mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

.field mContext:Landroid/content/Context;

.field private mConvertProgramHandle:I

.field private mFlipMtrxhandle:I

.field private mForegroundRGBHandle:I

.field mFrameHeight:I

.field private mFrameQueue:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/android/camera/deepportrait/DPImage;",
            ">;"
        }
    .end annotation
.end field

.field private mFrameRotation:I

.field mFrameWidth:I

.field private mInCHandle:I

.field private mInRGBHandle:[I

.field private mInYHandle:I

.field private mMVPMtrxhandle:[I

.field private mMaskHandle:I

.field private mMaskHeight:I

.field private mMaskWidth:I

.field private mMipLevelUniform:I

.field private mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

.field private mPositionConv:I

.field private mProgramHandle:I

.field private mRotMtrxhandle:I

.field private mRotationDegree:I

.field private mRotationMatrix:[F

.field mScreenHeight:F

.field mScreenROIHeight:I

.field mScreenROIWidth:I

.field mScreenROIX:I

.field mScreenROIY:I

.field mScreenWidth:F

.field public mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

.field public mSquareVertices:Ljava/nio/FloatBuffer;

.field private mSurfaceRotMtrxhandle:I

.field private mSurfaceRotationMatrix:[F

.field private mSurfaceView:Landroid/opengl/GLSurfaceView;

.field private mTexCoordLocHandle:[I

.field private mTexturesCreated:Z

.field private mVerticesHandle:[I

.field private mXPixelOffsetUniform:I

.field private mYPixelOffsetUniform:I

.field private minFrameDelta:J

.field private final mtrxProjection:[F

.field private final mtrxProjectionAndView:[F

.field private final mtrxView:[F

.field private prevTime:J

.field private final rot180:[F

.field private final rot270:[F

.field private final rot90:[F

.field private final rotNone:[F

.field private scratchRGB:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/android/camera/deepportrait/CamGLRenderObserver;Landroid/opengl/GLSurfaceView;)V
    .locals 9

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 55
    iput-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjection:[F

    new-array v1, v0, [F

    .line 56
    iput-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxView:[F

    new-array v0, v0, [F

    .line 57
    iput-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjectionAndView:[F

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/nio/FloatBuffer;

    .line 61
    iput-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->SHOW_LOGS:Z

    .line 71
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    .line 74
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBokehEffect:Ljava/lang/Boolean;

    const/4 v2, 0x0

    .line 77
    iput v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenWidth:F

    .line 78
    iput v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenHeight:F

    .line 81
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIX:I

    .line 82
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIY:I

    .line 83
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIWidth:I

    .line 84
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIHeight:I

    .line 87
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    .line 88
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    const/4 v2, 0x3

    .line 99
    iput v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->NUM_PROGRAMS:I

    new-array v3, v2, [I

    .line 100
    iput-object v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    new-array v3, v2, [I

    .line 101
    iput-object v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    new-array v3, v2, [I

    .line 102
    iput-object v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMVPMtrxhandle:[I

    const/16 v3, 0x8

    new-array v4, v3, [I

    .line 109
    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInRGBHandle:[I

    const/16 v4, 0x32

    .line 116
    iput v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurLevel:I

    const/16 v4, 0x5a

    .line 117
    iput v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationDegree:I

    .line 118
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskWidth:I

    .line 119
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHeight:I

    .line 120
    iput-boolean v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexturesCreated:Z

    const-wide/16 v4, 0x21

    .line 123
    iput-wide v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->minFrameDelta:J

    .line 124
    iput v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameRotation:I

    .line 126
    sget-object v4, Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;->BlurTypeGaussianDilated:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->blurType:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

    .line 128
    iput-boolean v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->ROTATE_MASK:Z

    new-array v4, v0, [F

    .line 130
    fill-array-data v4, :array_0

    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipNone:[F

    new-array v4, v0, [F

    .line 131
    fill-array-data v4, :array_1

    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipX:[F

    new-array v4, v0, [F

    .line 132
    fill-array-data v4, :array_2

    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipY:[F

    new-array v4, v0, [F

    .line 133
    fill-array-data v4, :array_3

    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipXY:[F

    const/16 v4, 0x9

    new-array v5, v4, [F

    .line 136
    fill-array-data v5, :array_4

    iput-object v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rotNone:[F

    new-array v5, v4, [F

    .line 138
    fill-array-data v5, :array_5

    iput-object v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rot90:[F

    new-array v5, v4, [F

    .line 140
    fill-array-data v5, :array_6

    iput-object v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rot180:[F

    new-array v5, v4, [F

    .line 142
    fill-array-data v5, :array_7

    iput-object v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rot270:[F

    new-array v5, v4, [F

    .line 144
    iput-object v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationMatrix:[F

    new-array v4, v4, [F

    .line 145
    iput-object v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSurfaceRotationMatrix:[F

    .line 261
    iput-object p4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

    .line 262
    iput-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mContext:Landroid/content/Context;

    .line 263
    new-instance p1, Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-direct {p1}, Lcom/android/camera/deepportrait/CamRenderTexture;-><init>()V

    iput-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    .line 264
    new-instance p1, Ljava/util/Vector;

    const/4 p4, 0x5

    invoke-direct {p1, p4}, Ljava/util/Vector;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    .line 265
    iput-object p5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSurfaceView:Landroid/opengl/GLSurfaceView;

    new-array p1, v3, [F

    .line 268
    fill-array-data p1, :array_8

    new-array p4, v3, [F

    .line 274
    fill-array-data p4, :array_9

    new-array p5, v3, [F

    .line 280
    fill-array-data p5, :array_a

    new-array v4, v3, [F

    .line 286
    fill-array-data v4, :array_b

    new-array v3, v3, [F

    .line 293
    fill-array-data v3, :array_c

    move v5, v1

    :goto_0
    const/16 v6, 0x20

    if-ge v5, v0, :cond_0

    .line 302
    iget-object v7, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 304
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    .line 303
    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 304
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v6

    aput-object v6, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 307
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    const/4 v0, 0x1

    aget-object p1, p1, v0

    invoke-virtual {p1, p4}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 308
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    const/4 p4, 0x2

    aget-object p1, p1, p4

    invoke-virtual {p1, p5}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 309
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    aget-object p1, p1, v2

    invoke-virtual {p1, v4}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 312
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 313
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p4

    .line 312
    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 313
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareVertices:Ljava/nio/FloatBuffer;

    .line 314
    invoke-virtual {p1, v3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 322
    iput p3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    .line 323
    iput p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    .line 325
    iput-boolean v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexturesCreated:Z

    .line 326
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->prevTime:J

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_8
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

    :array_9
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

    :array_a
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

    :array_b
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

    :array_c
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private native getShaderByName(Ljava/lang/String;)Ljava/lang/String;
.end method


# virtual methods
.method public close()V
    .locals 1

    const/4 v0, 0x0

    .line 345
    iput v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    .line 346
    iput v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    .line 347
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {v0}, Lcom/android/camera/deepportrait/CamRenderTexture;->deleteTextures()V

    const/4 v0, 0x0

    .line 348
    iput-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    return-void
.end method

.method public executeBlend(Ljava/nio/ByteBuffer;I)V
    .locals 12

    const/16 v0, 0x4000

    .line 590
    invoke-static {v0}, Landroid/opengl/GLES30;->glClear(I)V

    .line 591
    iget v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIX:I

    iget v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIY:I

    iget v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIWidth:I

    iget v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIHeight:I

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 593
    iget v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glUseProgram(I)V

    const v0, 0x84c0

    .line 596
    invoke-static {v0}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 597
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBTex(I)I

    move-result v0

    const/16 v2, 0xde1

    invoke-static {v2, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v3, 0xde1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 598
    iget v7, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    iget v8, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    const/16 v9, 0x1907

    const/16 v10, 0x1401

    const/4 v11, 0x0

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 600
    iget v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mForegroundRGBHandle:I

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glUniform1i(II)V

    const v0, 0x84c1

    .line 602
    invoke-static {v0}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 603
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {v0, p2}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBTex(I)I

    move-result p2

    invoke-static {v2, p2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 605
    iget v7, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    iget v8, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 607
    iget p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBackGroundRGBHandle:I

    const/4 v0, 0x1

    invoke-static {p2, v0}, Landroid/opengl/GLES30;->glUniform1i(II)V

    const p2, 0x84c2

    .line 609
    invoke-static {p2}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 610
    iget-object p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {p2}, Lcom/android/camera/deepportrait/CamRenderTexture;->getMaskTex()I

    move-result p2

    invoke-static {v2, p2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 611
    iget v7, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskWidth:I

    iget v8, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHeight:I

    const/16 v9, 0x1909

    move-object v11, p1

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 613
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHandle:I

    const/4 p2, 0x2

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 615
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v2, p1, v0

    const/4 v3, 0x2

    const/16 v4, 0x1406

    iget-object v7, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareVertices:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 616
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget p1, p1, v0

    invoke-static {p1}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 617
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v2, p1, v0

    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    aget-object v7, p1, v1

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 618
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget p1, p1, v0

    invoke-static {p1}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 619
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMVPMtrxhandle:[I

    aget p1, p1, v0

    iget-object p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjectionAndView:[F

    invoke-static {p1, v0, v1, p2, v1}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 620
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotMtrxhandle:I

    iget-object p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationMatrix:[F

    invoke-static {p1, v0, v1, p2, v1}, Landroid/opengl/GLES30;->glUniformMatrix3fv(IIZ[FI)V

    .line 621
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSurfaceRotMtrxhandle:I

    iget-object p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSurfaceRotationMatrix:[F

    invoke-static {p1, v0, v1, p2, v1}, Landroid/opengl/GLES30;->glUniformMatrix3fv(IIZ[FI)V

    .line 622
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFlipMtrxhandle:I

    iget-object p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipNone:[F

    invoke-static {p1, v0, v1, p2, v1}, Landroid/opengl/GLES30;->glUniformMatrix2fv(IIZ[FI)V

    const/4 p1, 0x5

    const/4 p2, 0x4

    .line 625
    invoke-static {p1, v1, p2}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 628
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget p1, p1, v0

    invoke-static {p1}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 629
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    return-void
.end method

.method public executeBlur(I)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 530
    sget-object v2, Lcom/android/camera/deepportrait/CamGLRenderer$1;->$SwitchMap$com$android$camera$deepportrait$CamRenderTexture$BlurType:[I

    iget-object v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->blurType:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    if-eq v2, v4, :cond_1

    if-eq v2, v3, :cond_0

    :goto_0
    move v2, v4

    goto :goto_1

    :cond_0
    const/high16 v5, 0x40800000    # 4.0f

    goto :goto_0

    :cond_1
    add-int/lit8 v4, v1, 0x1

    move v2, v1

    :goto_1
    const/16 v6, 0x4000

    .line 543
    invoke-static {v6}, Landroid/opengl/GLES30;->glClear(I)V

    .line 545
    iget v6, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    div-int/2addr v6, v4

    iget v7, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    div-int/2addr v7, v4

    const/4 v4, 0x0

    invoke-static {v4, v4, v6, v7}, Landroid/opengl/GLES30;->glViewport(IIII)V

    const v6, 0x84c0

    .line 549
    invoke-static {v6}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 551
    iget-object v6, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    add-int/lit8 v7, v1, -0x1

    invoke-virtual {v6, v7}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBTex(I)I

    move-result v6

    const/16 v8, 0xde1

    invoke-static {v8, v6}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v9, 0xde1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 552
    iget v6, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    div-int v13, v6, v2

    iget v6, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    div-int v14, v6, v2

    const/16 v15, 0x1907

    const/16 v16, 0x1401

    const/16 v17, 0x0

    invoke-static/range {v9 .. v17}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 556
    iget-object v2, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInRGBHandle:[I

    aget v2, v2, v7

    invoke-static {v2, v4}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 558
    iget-object v2, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {v2, v1}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBFBO(I)I

    move-result v2

    const v6, 0x8d40

    invoke-static {v6, v2}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 559
    iget-object v2, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    .line 560
    invoke-virtual {v2, v1}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBTex(I)I

    move-result v2

    const v7, 0x8ce0

    .line 559
    invoke-static {v6, v7, v8, v2, v4}, Landroid/opengl/GLES30;->glFramebufferTexture2D(IIIII)V

    .line 562
    iget v2, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    int-to-float v2, v2

    div-float v2, v5, v2

    .line 563
    iget v7, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    int-to-float v7, v7

    div-float/2addr v5, v7

    int-to-float v1, v1

    .line 565
    iget v7, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMipLevelUniform:I

    invoke-static {v7, v1}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 566
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mXPixelOffsetUniform:I

    invoke-static {v1, v2}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 567
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mYPixelOffsetUniform:I

    invoke-static {v1, v5}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 569
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    invoke-static {v1}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 571
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v9, v1, v3

    const/4 v10, 0x2

    const/16 v11, 0x1406

    const/4 v13, 0x0

    iget-object v14, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareVertices:Ljava/nio/FloatBuffer;

    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 572
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v1, v1, v3

    invoke-static {v1}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 573
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v9, v1, v3

    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    aget-object v14, v1, v4

    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 574
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v1, v1, v3

    invoke-static {v1}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/4 v1, 0x5

    const/4 v2, 0x4

    .line 577
    invoke-static {v1, v4, v2}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 580
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v1, v1, v3

    invoke-static {v1}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 581
    iget-object v0, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v0, v0, v3

    invoke-static {v0}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 584
    invoke-static {v6, v4}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 585
    invoke-static {v8, v4}, Landroid/opengl/GLES30;->glBindTexture(II)V

    return-void
.end method

.method public executeConverter(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Z)V
    .locals 14

    move-object v0, p0

    const/16 v1, 0x4000

    .line 466
    invoke-static {v1}, Landroid/opengl/GLES30;->glClear(I)V

    const/16 v1, 0xde1

    const v2, 0x8d40

    const/4 v3, 0x0

    if-eqz p3, :cond_0

    .line 469
    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    invoke-static {v3, v3, v4, v5}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 470
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {v4, v3}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBFBO(I)I

    move-result v4

    invoke-static {v2, v4}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 471
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    .line 472
    invoke-virtual {v4, v3}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInRGBTex(I)I

    move-result v4

    const v5, 0x8ce0

    .line 471
    invoke-static {v2, v5, v1, v4, v3}, Landroid/opengl/GLES30;->glFramebufferTexture2D(IIIII)V

    goto :goto_0

    .line 474
    :cond_0
    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenWidth:F

    float-to-int v4, v4

    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenHeight:F

    float-to-int v5, v5

    invoke-static {v3, v3, v4, v5}, Landroid/opengl/GLES30;->glViewport(IIII)V

    :goto_0
    const v4, 0x84c0

    .line 477
    invoke-static {v4}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 478
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {v4}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInYTex()I

    move-result v4

    invoke-static {v1, v4}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 479
    iget v9, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    iget v10, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    const/16 v11, 0x1909

    const/16 v12, 0x1401

    move-object v13, p1

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    const v4, 0x84c1

    .line 482
    invoke-static {v4}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 483
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    invoke-virtual {v4}, Lcom/android/camera/deepportrait/CamRenderTexture;->getInCTex()I

    move-result v4

    invoke-static {v1, v4}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 484
    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    div-int/lit8 v9, v4, 0x2

    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    div-int/lit8 v10, v4, 0x2

    const/16 v11, 0x190a

    move-object/from16 v13, p2

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 487
    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    invoke-static {v4}, Landroid/opengl/GLES30;->glUseProgram(I)V

    const/4 v4, 0x1

    if-eqz p3, :cond_1

    .line 489
    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mPositionConv:I

    invoke-static {v5, v3}, Landroid/opengl/GLES30;->glUniform1i(II)V

    goto :goto_1

    .line 491
    :cond_1
    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mPositionConv:I

    invoke-static {v5, v4}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 493
    :goto_1
    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInYHandle:I

    invoke-static {v5, v3}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 494
    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInCHandle:I

    invoke-static {v5, v4}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 495
    iget-object v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v6, v5, v3

    const/4 v7, 0x2

    const/16 v8, 0x1406

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget-object v11, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareVertices:Ljava/nio/FloatBuffer;

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 496
    iget-object v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v6, v5, v3

    iget-object v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSquareTextureCoordinates:[Ljava/nio/FloatBuffer;

    aget-object v11, v5, v3

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 497
    iget-object v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMVPMtrxhandle:[I

    aget v5, v5, v3

    iget-object v6, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjectionAndView:[F

    invoke-static {v5, v4, v3, v6, v3}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 498
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v4, v4, v3

    invoke-static {v4}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 499
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v4, v4, v3

    invoke-static {v4}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/4 v4, 0x5

    const/4 v5, 0x4

    .line 502
    invoke-static {v4, v3, v5}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    if-eqz p3, :cond_3

    .line 505
    invoke-static {v2}, Landroid/opengl/GLES30;->glCheckFramebufferStatus(I)I

    move-result v4

    const v5, 0x8cd5

    if-ne v4, v5, :cond_2

    goto :goto_2

    .line 512
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FBO status "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "error "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "<dp><app><CamGLRenderer>"

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    :cond_3
    :goto_2
    iget-object v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    aget v4, v4, v3

    invoke-static {v4}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 518
    iget-object v0, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    aget v0, v0, v3

    invoke-static {v0}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    .line 520
    invoke-static {v2, v3}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 521
    invoke-static {v1, v3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    return-void
.end method

.method public getFlipMatrix(I)[F
    .locals 1

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_0

    .line 255
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipNone:[F

    return-object p0

    .line 253
    :cond_0
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipXY:[F

    return-object p0

    .line 252
    :cond_1
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipY:[F

    return-object p0

    .line 251
    :cond_2
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->flipX:[F

    return-object p0
.end method

.method public getRotationMatrix(I)[F
    .locals 4

    const/4 p0, 0x4

    new-array p0, p0, [F

    int-to-double v0, p1

    .line 229
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p1, v2

    .line 230
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x0

    aput p1, p0, v1

    const/4 v1, 0x1

    neg-float v2, v0

    aput v2, p0, v1

    const/4 v1, 0x2

    aput v0, p0, v1

    const/4 v0, 0x3

    aput p1, p0, v0

    return-object p0
.end method

.method public getRotationMatrix3x3(I)[F
    .locals 1

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_0

    .line 245
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rotNone:[F

    return-object p0

    .line 243
    :cond_0
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rot270:[F

    return-object p0

    .line 242
    :cond_1
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rot180:[F

    return-object p0

    .line 241
    :cond_2
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->rot90:[F

    return-object p0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 10

    .line 635
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 639
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->currentTime:J

    .line 640
    iget-wide v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->prevTime:J

    sub-long/2addr v0, v2

    .line 641
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "frame delta time = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "<dp><app><CamGLRenderer>"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    :try_start_0
    iget-wide v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->minFrameDelta:J

    cmp-long p1, v3, v0

    if-lez p1, :cond_1

    sub-long/2addr v3, v0

    .line 644
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 647
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 649
    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->prevTime:J

    .line 651
    iget-boolean p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexturesCreated:Z

    const/4 v0, 0x1

    if-nez p1, :cond_2

    iget v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskWidth:I

    if-lez v1, :cond_2

    iget v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHeight:I

    if-lez v1, :cond_2

    .line 652
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDrawFrame createTextures "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->blurType:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    iget-object v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mCamTexture:Lcom/android/camera/deepportrait/CamRenderTexture;

    iget v4, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    iget v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    iget v6, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskWidth:I

    iget v7, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHeight:I

    const/16 v8, 0x8

    iget-object v9, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->blurType:Lcom/android/camera/deepportrait/CamRenderTexture$BlurType;

    invoke-virtual/range {v3 .. v9}, Lcom/android/camera/deepportrait/CamRenderTexture;->createTextures(IIIIILcom/android/camera/deepportrait/CamRenderTexture$BlurType;)V

    .line 656
    iput-boolean v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexturesCreated:Z

    goto :goto_1

    :cond_2
    if-nez p1, :cond_3

    return-void

    .line 662
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/deepportrait/DPImage;

    .line 663
    iget-object v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->removeElementAt(I)V

    .line 664
    iget-object v3, p1, Lcom/android/camera/deepportrait/DPImage;->mImage:Landroid/media/Image;

    invoke-virtual {v3}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    .line 665
    aget-object v4, v3, v1

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    const/4 v5, 0x2

    .line 666
    aget-object v3, v3, v5

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 668
    iget-object v5, p1, Lcom/android/camera/deepportrait/DPImage;->mMask:Ljava/nio/ByteBuffer;

    if-nez v5, :cond_4

    .line 669
    invoke-virtual {p0, v4, v3, v1}, Lcom/android/camera/deepportrait/CamGLRenderer;->executeConverter(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Z)V

    const-string v0, "onDrawFrame no processing"

    .line 670
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 672
    :cond_4
    iget v5, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurLevel:I

    int-to-float v5, v5

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    float-to-int v5, v5

    const/4 v6, 0x7

    if-lt v5, v6, :cond_5

    move v5, v6

    .line 675
    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[DP_BUF_DBG] onDrawFrame frame "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p1, Lcom/android/camera/deepportrait/DPImage;->mSeqNumber:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mipLevel "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    invoke-virtual {p0, v4, v3, v0}, Lcom/android/camera/deepportrait/CamGLRenderer;->executeConverter(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Z)V

    :goto_2
    if-gt v0, v5, :cond_6

    .line 680
    invoke-virtual {p0, v0}, Lcom/android/camera/deepportrait/CamGLRenderer;->executeBlur(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 684
    :cond_6
    iget v0, p1, Lcom/android/camera/deepportrait/DPImage;->mOrientation:I

    if-ltz v0, :cond_7

    .line 685
    invoke-virtual {p0, v0}, Lcom/android/camera/deepportrait/CamGLRenderer;->prepareRotationMatrix(I)V

    .line 687
    :cond_7
    iget-object v0, p1, Lcom/android/camera/deepportrait/DPImage;->mMask:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0, v5}, Lcom/android/camera/deepportrait/CamGLRenderer;->executeBlend(Ljava/nio/ByteBuffer;I)V

    .line 689
    :goto_3
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 690
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

    invoke-interface {p0, p1, v1}, Lcom/android/camera/deepportrait/CamGLRenderObserver;->onRenderComplete(Lcom/android/camera/deepportrait/DPImage;Z)V

    :cond_8
    :goto_4
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 331
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 336
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 15

    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    int-to-float v3, v1

    .line 431
    iput v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenWidth:F

    int-to-float v4, v2

    .line 432
    iput v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenHeight:F

    .line 433
    iget v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    int-to-float v5, v5

    iget v6, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    int-to-float v6, v6

    div-float v10, v5, v6

    div-float/2addr v3, v4

    .line 435
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSurfaceChanged aspectRatio="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " screenAspectRatio="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " w="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " h="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "<dp><app><CamGLRenderer>"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    cmpl-float v1, v3, v10

    if-lez v1, :cond_0

    .line 438
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenWidth:F

    mul-float v4, v1, v10

    div-float/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIWidth:I

    .line 439
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenHeight:F

    float-to-int v1, v1

    iput v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIHeight:I

    goto :goto_0

    .line 441
    :cond_0
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenWidth:F

    float-to-int v3, v1

    iput v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIWidth:I

    .line 442
    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenHeight:F

    mul-float/2addr v1, v10

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIHeight:I

    .line 444
    :goto_0
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenWidth:F

    float-to-int v1, v1

    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIWidth:I

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIX:I

    .line 445
    iget v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenHeight:F

    float-to-int v1, v1

    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIHeight:I

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIY:I

    const/4 v1, 0x0

    :goto_1
    const/16 v3, 0x10

    if-ge v1, v3, :cond_1

    .line 449
    iget-object v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjection:[F

    const/4 v4, 0x0

    aput v4, v3, v1

    .line 450
    iget-object v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjectionAndView:[F

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 453
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSurfaceChanged Frame_dim "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameWidth:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " x "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameHeight:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ROI ( "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIX:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIY:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIWidth:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mScreenROIHeight:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    iget-object v7, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjection:[F

    const/4 v8, 0x0

    neg-float v9, v10

    const/high16 v11, -0x40800000    # -1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    const/high16 v14, 0x42480000    # 50.0f

    invoke-static/range {v7 .. v14}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    .line 460
    iget-object v1, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjectionAndView:[F

    const/4 v2, 0x0

    iget-object v3, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxProjection:[F

    const/4 v4, 0x0

    iget-object v5, v0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxView:[F

    const/4 v6, 0x0

    move-object v0, v1

    move v1, v2

    move-object v2, v3

    move v3, v4

    move-object v4, v5

    move v5, v6

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 11

    .line 354
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setPriority(I)V

    const/4 p1, 0x0

    const/high16 p2, 0x3f800000    # 1.0f

    .line 356
    invoke-static {p1, p1, p1, p2}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    .line 359
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mtrxView:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-static/range {v0 .. v10}, Landroid/opengl/Matrix;->setLookAtM([FIFFFFFFFFF)V

    const-string p1, "convVertexShaderSource"

    .line 362
    invoke-direct {p0, p1}, Lcom/android/camera/deepportrait/CamGLRenderer;->getShaderByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const p2, 0x8b31

    .line 361
    invoke-static {p2, p1}, Lcom/android/camera/deepportrait/CamRenderShader;->compileShader(ILjava/lang/String;)I

    move-result p1

    const-string v0, "norVertexShaderSource"

    .line 364
    invoke-direct {p0, v0}, Lcom/android/camera/deepportrait/CamGLRenderer;->getShaderByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-static {p2, v0}, Lcom/android/camera/deepportrait/CamRenderShader;->compileShader(ILjava/lang/String;)I

    move-result v0

    const-string v1, "vertexShaderSource"

    .line 366
    invoke-direct {p0, v1}, Lcom/android/camera/deepportrait/CamGLRenderer;->getShaderByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 365
    invoke-static {p2, v1}, Lcom/android/camera/deepportrait/CamRenderShader;->compileShader(ILjava/lang/String;)I

    move-result p2

    const-string v1, "convertShaderSource"

    .line 368
    invoke-direct {p0, v1}, Lcom/android/camera/deepportrait/CamGLRenderer;->getShaderByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x8b30

    .line 367
    invoke-static {v2, v1}, Lcom/android/camera/deepportrait/CamRenderShader;->compileShader(ILjava/lang/String;)I

    move-result v1

    const-string v3, "blurShaderRGBSource"

    .line 370
    invoke-direct {p0, v3}, Lcom/android/camera/deepportrait/CamGLRenderer;->getShaderByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 369
    invoke-static {v2, v3}, Lcom/android/camera/deepportrait/CamRenderShader;->compileShader(ILjava/lang/String;)I

    move-result v3

    const-string v4, "blendFragShaderRGBSource"

    .line 372
    invoke-direct {p0, v4}, Lcom/android/camera/deepportrait/CamGLRenderer;->getShaderByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 371
    invoke-static {v2, v4}, Lcom/android/camera/deepportrait/CamRenderShader;->compileShader(ILjava/lang/String;)I

    move-result v2

    .line 375
    invoke-static {p1, v1}, Lcom/android/camera/deepportrait/CamRenderShader;->createAndLinkProgram(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    .line 376
    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    const-string v4, "vPosition"

    invoke-static {p1, v4}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    const/4 v5, 0x0

    aput p1, v1, v5

    .line 377
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    iget v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    const-string v6, "a_texCoord"

    invoke-static {v1, v6}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    aput v1, p1, v5

    .line 378
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMVPMtrxhandle:[I

    iget v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    const-string v7, "uMVPMatrix"

    invoke-static {v1, v7}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    aput v1, p1, v5

    .line 379
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    const-string v1, "positionConv"

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mPositionConv:I

    .line 380
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    const-string v1, "y_texture"

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInYHandle:I

    .line 381
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mConvertProgramHandle:I

    const-string v1, "uv_texture"

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInCHandle:I

    .line 398
    invoke-static {v0, v3}, Lcom/android/camera/deepportrait/CamRenderShader;->createAndLinkProgram(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    .line 399
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    invoke-static {p1, v4}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    const/4 v1, 0x2

    aput p1, v0, v1

    .line 400
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    iget v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    invoke-static {v0, v6}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    aput v0, p1, v1

    .line 401
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMVPMtrxhandle:[I

    iget v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    invoke-static {v0, v7}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    aput v0, p1, v1

    :goto_0
    const/16 p1, 0x8

    const-string v0, "rgb_texture"

    if-ge v5, p1, :cond_0

    .line 403
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mInRGBHandle:[I

    iget v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    aput v0, p1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 405
    :cond_0
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    const-string v1, "xPixelBaseOffset"

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mXPixelOffsetUniform:I

    .line 406
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    const-string v1, "yPixelBaseOffset"

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mYPixelOffsetUniform:I

    .line 407
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurProgramHandle:I

    const-string v1, "mipLevel"

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMipLevelUniform:I

    .line 411
    invoke-static {p2, v2}, Lcom/android/camera/deepportrait/CamRenderShader;->createAndLinkProgram(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    .line 412
    iget-object p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mVerticesHandle:[I

    invoke-static {p1, v4}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    aput p1, p2, v1

    .line 413
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mTexCoordLocHandle:[I

    iget p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    invoke-static {p2, v6}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p2

    aput p2, p1, v1

    .line 414
    iget-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMVPMtrxhandle:[I

    iget p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    invoke-static {p2, v7}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    aput p2, p1, v1

    .line 415
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    invoke-static {p1, v0}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mForegroundRGBHandle:I

    .line 416
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    const-string p2, "bg_rgb_texture"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBackGroundRGBHandle:I

    .line 417
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    const-string p2, "mask_texture"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHandle:I

    .line 418
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    const-string p2, "rotMat"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotMtrxhandle:I

    .line 419
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    const-string p2, "surfaceRotMat"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSurfaceRotMtrxhandle:I

    .line 420
    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mProgramHandle:I

    const-string p2, "flipMat"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFlipMtrxhandle:I

    .line 423
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    return-void
.end method

.method public open()V
    .locals 0

    .line 0
    return-void
.end method

.method public prepareRotationMatrix(I)V
    .locals 4

    .line 197
    iget v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameRotation:I

    iput v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationDegree:I

    .line 198
    invoke-virtual {p0, v0}, Lcom/android/camera/deepportrait/CamGLRenderer;->getRotationMatrix3x3(I)[F

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationMatrix:[F

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setRotationDegree per frame single cam "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " adjusted "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationDegree:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " frame "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameRotation:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "<dp><app><CamGLRenderer>"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendFrame(Lcom/android/camera/deepportrait/DPImage;)V
    .locals 4

    .line 150
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mActive:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    monitor-enter v0

    .line 152
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_1

    .line 153
    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/deepportrait/DPImage;

    .line 154
    iget-object v3, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->removeElementAt(I)V

    .line 155
    iget-object v2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mObserver:Lcom/android/camera/deepportrait/CamGLRenderObserver;

    const/4 v3, 0x1

    invoke-interface {v2, v1, v3}, Lcom/android/camera/deepportrait/CamGLRenderObserver;->onRenderComplete(Lcom/android/camera/deepportrait/DPImage;Z)V

    .line 157
    :cond_1
    iget-object p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameQueue:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 158
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setBlurLevel(I)V
    .locals 1

    .line 163
    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurLevel:I

    .line 164
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Blur Level "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mBlurLevel:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "<dp><app><CamGLRenderer>"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setMaskResolution(II)V
    .locals 1

    .line 221
    iput p1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskWidth:I

    .line 222
    iput p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mMaskHeight:I

    .line 223
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setMaskResolution width "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " height "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "<dp><app><CamGLRenderer>"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setRotationDegree(II)V
    .locals 8

    .line 169
    invoke-virtual {p0, p2}, Lcom/android/camera/deepportrait/CamGLRenderer;->getRotationMatrix3x3(I)[F

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mSurfaceRotationMatrix:[F

    const/4 v2, 0x0

    const/16 v3, 0x9

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 171
    iput p2, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mFrameRotation:I

    add-int v0, p1, p2

    .line 172
    rem-int/lit16 v0, v0, 0x168

    iput v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationDegree:I

    .line 173
    invoke-virtual {p0, v0}, Lcom/android/camera/deepportrait/CamGLRenderer;->getRotationMatrix3x3(I)[F

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationMatrix:[F

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x5a

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/high16 v6, -0x40800000    # -1.0f

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationMatrix:[F

    aget v7, v0, v2

    mul-float/2addr v7, v6

    aput v7, v0, v2

    .line 184
    aget v2, v0, v3

    mul-float/2addr v2, v6

    aput v2, v0, v3

    .line 185
    aget v2, v0, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_1

    move v1, v4

    :cond_1
    aput v1, v0, v5

    goto :goto_0

    .line 177
    :cond_2
    iget-object v0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationMatrix:[F

    aget v7, v0, v2

    mul-float/2addr v7, v6

    aput v7, v0, v2

    .line 178
    aget v2, v0, v3

    mul-float/2addr v2, v6

    aput v2, v0, v3

    .line 179
    aget v2, v0, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_3

    move v1, v4

    :cond_3
    aput v1, v0, v5

    .line 191
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setRotationDegree cam "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " adjusted "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/deepportrait/CamGLRenderer;->mRotationDegree:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " frame "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "<dp><app><CamGLRenderer>"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
