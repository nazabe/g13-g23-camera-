.class public Lcom/android/camera/meishecam/GLRenderer;
.super Ljava/lang/Object;
.source "GLRenderer.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GLRenderer"


# instance fields
.field private enableUnint:Z

.field private enableUnintSkipCount:I

.field private mCameraId:I

.field private mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

.field private mCameraPreviewTextures:[I

.field private mContext:Landroid/content/Context;

.field private mCurrentVideoResolution:Lcom/meicam/effect/sdk/NvsVideoResolution;

.field private mDen:I

.field private mDeviceOrientation:I

.field private mDisplayHeight:I

.field private mDisplayOrientation:I

.field private mDisplayWidth:I

.field private mDrawListBuffer:Ljava/nio/ShortBuffer;

.field private mEglContext:Landroid/opengl/EGLContext;

.field private mFlipHorizontal:Z

.field private mFrameAvailable:Z

.field private mGlView:Landroid/opengl/GLSurfaceView;

.field private mMeisheGlSurfaceListener:Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;

.field private mNum:I

.field private mOnSizeChanged:Z

.field private mOrientation:I

.field private mPositionHandle:I

.field private mPreviewBlurInvisible:Z

.field private mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

.field private mRenderEffectRun:Z

.field private mSensorOrientation:I

.field private mShaderProgram:I

.field private mSurfaceAvailableHandler:Landroid/os/Handler;

.field private mSurfaceAvailableThread:Landroid/os/HandlerThread;

.field private mTextureBuffer:Ljava/nio/FloatBuffer;

.field private mTextureCoordinateHandle:I

.field private mTextureCoords:[F

.field private mTextureParamHandle:I

.field private mTextureTransformHandle:I

.field private mTimeStamp:J

.field private mVertexBuffer:Ljava/nio/FloatBuffer;

.field private mVideoTextureTransform:[F

.field private sDrawOrder:[S

.field private sSquareCoords:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/opengl/GLSurfaceView;)V
    .locals 3

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [F

    .line 82
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->sSquareCoords:[F

    const/4 v0, 0x6

    new-array v0, v0, [S

    .line 87
    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->sDrawOrder:[S

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 91
    fill-array-data v1, :array_2

    iput-object v1, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoords:[F

    const/4 v1, 0x1

    new-array v2, v1, [I

    .line 96
    iput-object v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    const/4 v2, 0x0

    .line 103
    iput v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mDeviceOrientation:I

    .line 105
    iput-boolean v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mFrameAvailable:Z

    .line 106
    iput-boolean v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mFlipHorizontal:Z

    new-array v0, v0, [F

    .line 108
    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mVideoTextureTransform:[F

    .line 109
    iput v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraId:I

    .line 114
    iput-boolean v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mPreviewBlurInvisible:Z

    .line 115
    iput-boolean v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mRenderEffectRun:Z

    .line 116
    iput-boolean v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mOnSizeChanged:Z

    .line 117
    iput v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mNum:I

    .line 118
    iput v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mDen:I

    .line 119
    iput-boolean v1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    .line 120
    iput v2, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnintSkipCount:I

    .line 122
    iput-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mContext:Landroid/content/Context;

    .line 123
    iput-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mGlView:Landroid/opengl/GLSurfaceView;

    const/4 p1, 0x2

    .line 124
    invoke-virtual {p2, p1}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    .line 125
    iget-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mGlView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {p1, p0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 126
    iget-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mGlView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {p1, v2}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 127
    new-instance p1, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    invoke-direct {p1}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;-><init>()V

    iput-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    return-void

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
        0x2s
        0x3s
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$000(Lcom/android/camera/meishecam/GLRenderer;)Lcom/android/camera/meishecam/EffectRenderCoreWrapper;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    return-object p0
.end method

.method private createEglContext()V
    .locals 8

    const-string v0, "[MEISHE_FILTER_PREVIEW]_createEglContext"

    const-string v1, "GLRenderer"

    .line 191
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 192
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v2

    .line 193
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v2, v3, :cond_0

    const-string p0, "[MEISHE_FILTER_PREVIEW]_eglGetDisplay failed"

    .line 194
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v3, 0x2

    new-array v4, v3, [I

    const/4 v5, 0x1

    .line 202
    invoke-static {v2, v4, v0, v4, v5}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v4

    if-nez v4, :cond_1

    const-string p0, "[MEISHE_FILTER_PREVIEW]_eglInitialize failed"

    .line 204
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 211
    :cond_1
    invoke-direct {p0, v0, v5, v2}, Lcom/android/camera/meishecam/GLRenderer;->getConfig(ZZLandroid/opengl/EGLDisplay;)Landroid/opengl/EGLConfig;

    move-result-object v4

    if-nez v4, :cond_2

    const-string p0, "[MEISHE_FILTER_PREVIEW]_chooseConfig failed"

    .line 213
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 221
    :cond_2
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v5

    const/16 v6, 0x3098

    const/16 v7, 0x3038

    .line 222
    filled-new-array {v6, v3, v7}, [I

    move-result-object v3

    .line 226
    invoke-static {v2, v4, v5, v3, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mEglContext:Landroid/opengl/EGLContext;

    .line 227
    sget-object p0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v0, p0, :cond_3

    const-string p0, "[MEISHE_FILTER_PREVIEW]_eglCreateContext"

    .line 228
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method private drawTextureOES(III)V
    .locals 11

    .line 403
    iget v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mShaderProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    .line 406
    iget p3, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayWidth:I

    int-to-float p3, p3

    iget v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayHeight:I

    int-to-float v0, v0

    div-float/2addr p3, v0

    cmpl-float v0, p2, p3

    const/high16 v1, 0x3f800000    # 1.0f

    if-lez v0, :cond_0

    div-float/2addr p2, p3

    move p3, v1

    move v1, p2

    goto :goto_0

    :cond_0
    div-float/2addr p3, p2

    .line 417
    :goto_0
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    neg-float v0, v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 418
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v3, 0x1

    invoke-virtual {p2, v3, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 419
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v4, 0x2

    invoke-virtual {p2, v4, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 420
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    neg-float v0, p3

    const/4 v4, 0x3

    invoke-virtual {p2, v4, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 421
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v4, 0x4

    invoke-virtual {p2, v4, v1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 422
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v4, 0x5

    invoke-virtual {p2, v4, v0}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 423
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x6

    invoke-virtual {p2, v0, v1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 424
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x7

    invoke-virtual {p2, v0, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 425
    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 429
    iget p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mPositionHandle:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 430
    iget v5, p0, Lcom/android/camera/meishecam/GLRenderer;->mPositionHandle:I

    const/4 v6, 0x2

    const/16 v7, 0x1406

    const/4 v8, 0x0

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v5 .. v10}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const-string p2, "glEnableVertexAttribArray"

    .line 432
    invoke-static {p2}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    const p2, 0x8d65

    .line 433
    invoke-static {p2, p1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const p1, 0x84c0

    .line 435
    invoke-static {p1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 436
    iget p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureParamHandle:I

    invoke-static {p1, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 438
    iget p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoordinateHandle:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 439
    iget v5, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoordinateHandle:I

    const/4 v6, 0x4

    iget-object v10, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v5 .. v10}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 440
    iget p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureTransformHandle:I

    iget-object p3, p0, Lcom/android/camera/meishecam/GLRenderer;->mVideoTextureTransform:[F

    invoke-static {p1, v3, v2, p3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 442
    iget-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->sDrawOrder:[S

    array-length p1, p1

    const/16 p3, 0x1403

    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mDrawListBuffer:Ljava/nio/ShortBuffer;

    invoke-static {v4, p1, p3, v0}, Landroid/opengl/GLES20;->glDrawElements(IIILjava/nio/Buffer;)V

    .line 443
    iget p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mPositionHandle:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 444
    iget p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoordinateHandle:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 445
    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 446
    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    return-void
.end method

.method private getConfig(ZZLandroid/opengl/EGLDisplay;)Landroid/opengl/EGLConfig;
    .locals 8

    const/16 p0, 0x11

    new-array v1, p0, [I

    .line 235
    fill-array-data v1, :array_0

    const/16 p0, 0x10

    const/16 v0, 0xa

    if-eqz p1, :cond_0

    const/16 p1, 0x3025

    aput p1, v1, v0

    const/16 p1, 0xb

    aput p0, v1, p1

    const/16 v0, 0xc

    :cond_0
    const/4 p1, 0x1

    if-eqz p2, :cond_1

    add-int/lit8 p2, v0, 0x1

    const/16 v2, 0x3142

    .line 261
    aput v2, v1, v0

    add-int/lit8 v0, p2, 0x1

    .line 262
    aput p1, v1, p2

    :cond_1
    :goto_0
    if-lt p0, v0, :cond_2

    const/16 p2, 0x3038

    .line 265
    aput p2, v1, p0

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_2
    new-array p0, p1, [Landroid/opengl/EGLConfig;

    new-array v6, p1, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x1

    move-object v0, p3

    move-object v3, p0

    .line 269
    invoke-static/range {v0 .. v7}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p0, "GLRenderer"

    const-string p1, "unable to find RGBA8888 /  EGLConfig"

    .line 271
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_3
    const/4 p1, 0x0

    aget-object p0, p0, p1

    return-object p0

    :array_0
    .array-data 4
        0x3040
        0x4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3038
        0x3038
        0x3038
        0x3038
        0x3038
        0x3038
        0x3038
    .end array-data
.end method

.method private setupGraphics()V
    .locals 7

    .line 278
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mContext:Landroid/content/Context;

    const v1, 0x7f110015

    invoke-static {v0, v1}, Lcom/android/camera/meishecam/utils/FileUtils;->readTextFileFromRawResource(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 279
    iget-object v1, p0, Lcom/android/camera/meishecam/GLRenderer;->mContext:Landroid/content/Context;

    const v2, 0x7f110010

    invoke-static {v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->readTextFileFromRawResource(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x8b31

    .line 281
    invoke-static {v2, v0}, Lcom/android/camera/meishecam/utils/ShaderHelper;->compileShader(ILjava/lang/String;)I

    move-result v0

    const v2, 0x8b30

    .line 282
    invoke-static {v2, v1}, Lcom/android/camera/meishecam/utils/ShaderHelper;->compileShader(ILjava/lang/String;)I

    move-result v1

    const-string v2, "texture"

    const-string v3, "vPosition"

    const-string v4, "vTexCoordinate"

    const-string v5, "textureTransform"

    .line 283
    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v1, v6}, Lcom/android/camera/meishecam/utils/ShaderHelper;->createAndLinkProgram(II[Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mShaderProgram:I

    .line 286
    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 287
    iget v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mShaderProgram:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureParamHandle:I

    .line 288
    iget v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mShaderProgram:I

    invoke-static {v0, v4}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoordinateHandle:I

    .line 289
    iget v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mShaderProgram:I

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mPositionHandle:I

    .line 290
    iget v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mShaderProgram:I

    invoke-static {v0, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureTransformHandle:I

    const-string p0, "GLRenderer"

    const-string v0, "[MEISHE_FILTER_PREVIEW]_setupGraphics()-"

    .line 291
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setupTexture()V
    .locals 4

    const-string v0, "[MEISHE_FILTER_PREVIEW]_setupTexture() +"

    const-string v1, "GLRenderer"

    .line 313
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoords:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 315
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 317
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    .line 318
    iget-object v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureCoords:[F

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 319
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mTextureBuffer:Ljava/nio/FloatBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const v0, 0x84c0

    .line 322
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/4 v0, 0x1

    .line 323
    iget-object v3, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    invoke-static {v0, v3, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const-string v0, "Texture generate"

    .line 324
    invoke-static {v0}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 326
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mSurfaceAvailableThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_0

    .line 327
    new-instance v0, Landroid/os/HandlerThread;

    const-string v3, "ProcessImageThread"

    invoke-direct {v0, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mSurfaceAvailableThread:Landroid/os/HandlerThread;

    .line 328
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 329
    new-instance v0, Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/camera/meishecam/GLRenderer;->mSurfaceAvailableThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mSurfaceAvailableHandler:Landroid/os/Handler;

    .line 332
    :cond_0
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    aget v0, v0, v2

    const v3, 0x8d65

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 334
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v3, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    aget v2, v3, v2

    invoke-direct {v0, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    .line 336
    iget-object v2, p0, Lcom/android/camera/meishecam/GLRenderer;->mSurfaceAvailableHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 340
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    const-string p0, "[MEISHE_FILTER_PREVIEW]_setupTexture-"

    .line 341
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setupVertexBuffer()V
    .locals 3

    .line 296
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->sDrawOrder:[S

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 297
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 298
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mDrawListBuffer:Ljava/nio/ShortBuffer;

    .line 299
    iget-object v1, p0, Lcom/android/camera/meishecam/GLRenderer;->sDrawOrder:[S

    invoke-virtual {v0, v1}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    .line 300
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mDrawListBuffer:Ljava/nio/ShortBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    .line 303
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->sSquareCoords:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 304
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 306
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    .line 307
    iget-object v2, p0, Lcom/android/camera/meishecam/GLRenderer;->sSquareCoords:[F

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 308
    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mVertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const-string p0, "GLRenderer"

    const-string v0, "[MEISHE_FILTER_PREVIEW]_setupVertexBuffer()-"

    .line 309
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public destroyGlResource()V
    .locals 2

    const-string v0, "GLRenderer"

    const-string v1, "lpp destroyPreProcessGlResourc"

    .line 517
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mGlView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/android/camera/meishecam/GLRenderer$2;

    invoke-direct {v1, p0}, Lcom/android/camera/meishecam/GLRenderer$2;-><init>(Lcom/android/camera/meishecam/GLRenderer;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public drawFrameToGlView()V
    .locals 20

    move-object/from16 v1, p0

    .line 345
    monitor-enter p0

    .line 346
    :try_start_0
    iget-boolean v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mFrameAvailable:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 347
    iget-object v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 348
    iget-object v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    iget-object v3, v1, Lcom/android/camera/meishecam/GLRenderer;->mVideoTextureTransform:[F

    invoke-virtual {v0, v3}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 349
    iput-boolean v2, v1, Lcom/android/camera/meishecam/GLRenderer;->mFrameAvailable:Z

    .line 351
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 354
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/android/camera/meishecam/GLRenderer;->mTimeStamp:J

    sub-long v12, v3, v5

    .line 358
    iget-object v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    aget v0, v0, v2

    .line 359
    iget-object v3, v1, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    .line 360
    iget-object v3, v1, Lcom/android/camera/meishecam/GLRenderer;->mCurrentVideoResolution:Lcom/meicam/effect/sdk/NvsVideoResolution;

    iget v5, v3, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageWidth:I

    .line 361
    iget v3, v3, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageHeight:I

    .line 362
    iget v6, v1, Lcom/android/camera/meishecam/GLRenderer;->mCameraId:I

    if-ne v6, v4, :cond_1

    .line 363
    iput-boolean v4, v1, Lcom/android/camera/meishecam/GLRenderer;->mFlipHorizontal:Z

    goto :goto_0

    .line 365
    :cond_1
    iput-boolean v2, v1, Lcom/android/camera/meishecam/GLRenderer;->mFlipHorizontal:Z

    :goto_0
    new-array v6, v4, [I

    const v7, 0x8ca6

    .line 370
    invoke-static {v7, v6, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    aget v6, v6, v2

    const v15, 0x8d40

    .line 371
    invoke-static {v15, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const-string v6, "glGetIntegerv"

    .line 372
    invoke-static {v6}, Lcom/android/camera/meishecam/utils/EGLHelper;->checkGlError(Ljava/lang/String;)V

    .line 373
    iget-boolean v6, v1, Lcom/android/camera/meishecam/GLRenderer;->mRenderEffectRun:Z

    if-eqz v6, :cond_2

    .line 374
    iget-object v7, v1, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    iget-object v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    aget v8, v0, v2

    const/4 v9, 0x1

    iget v14, v1, Lcom/android/camera/meishecam/GLRenderer;->mSensorOrientation:I

    iget v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mDisplayOrientation:I

    iget-boolean v6, v1, Lcom/android/camera/meishecam/GLRenderer;->mFlipHorizontal:Z

    iget v11, v1, Lcom/android/camera/meishecam/GLRenderer;->mDeviceOrientation:I

    const/16 v18, 0x0

    const/16 v19, 0x0

    move v10, v5

    move/from16 v17, v11

    move v11, v3

    move v4, v15

    move v15, v0

    move/from16 v16, v6

    invoke-virtual/range {v7 .. v19}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->renderVideoEffect(IZIIJIIZIZZ)I

    move-result v0

    goto :goto_1

    :cond_2
    move v4, v15

    .line 377
    :goto_1
    invoke-static {v4, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    move v7, v0

    move v9, v3

    move v8, v5

    goto :goto_2

    :cond_3
    move v7, v0

    move v8, v2

    move v9, v8

    .line 380
    :goto_2
    iget v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mDisplayWidth:I

    iget v3, v1, Lcom/android/camera/meishecam/GLRenderer;->mDisplayHeight:I

    invoke-static {v2, v2, v0, v3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 381
    iget-object v6, v1, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    if-eqz v6, :cond_5

    .line 382
    iget-object v0, v1, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTextures:[I

    aget v0, v0, v2

    if-ne v7, v0, :cond_4

    .line 383
    invoke-direct {v1, v0, v8, v9}, Lcom/android/camera/meishecam/GLRenderer;->drawTextureOES(III)V

    goto :goto_3

    :cond_4
    if-eqz v6, :cond_5

    .line 386
    iget v10, v1, Lcom/android/camera/meishecam/GLRenderer;->mDisplayWidth:I

    iget v11, v1, Lcom/android/camera/meishecam/GLRenderer;->mDisplayHeight:I

    invoke-virtual/range {v6 .. v11}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->drawTexture(IIIII)V

    .line 391
    :cond_5
    :goto_3
    iget-boolean v0, v1, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    if-nez v0, :cond_7

    .line 392
    iget v0, v1, Lcom/android/camera/meishecam/GLRenderer;->enableUnintSkipCount:I

    const/16 v2, 0x1e

    if-ge v0, v2, :cond_6

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 393
    iput v0, v1, Lcom/android/camera/meishecam/GLRenderer;->enableUnintSkipCount:I

    goto :goto_4

    :cond_6
    const/4 v2, 0x1

    .line 395
    iput-boolean v2, v1, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    const-string v0, "GLRenderer"

    const-string v1, "Skip DrawFrame enable Uninit"

    .line 396
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_4
    return-void

    :catchall_0
    move-exception v0

    .line 351
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getGLSurfaceTexture()Landroid/graphics/SurfaceTexture;
    .locals 2

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_PREVIEW]_getGLSurfaceTexture() mCameraPreviewTexture = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLRenderer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public isEnableUninit()Z
    .locals 2

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_UNINIT]_isEnableUninit = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLRenderer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    iget-boolean p0, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    return p0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/android/camera/meishecam/GLRenderer;->drawFrameToGlView()V

    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 132
    monitor-enter p0

    const/4 p1, 0x1

    .line 133
    :try_start_0
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mFrameAvailable:Z

    .line 134
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    iget-boolean v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mPreviewBlurInvisible:Z

    if-nez v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mMeisheGlSurfaceListener:Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;

    invoke-interface {v0}, Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;->onFrameAvailable()V

    .line 137
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mPreviewBlurInvisible:Z

    .line 139
    :cond_0
    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mGlView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    return-void

    :catchall_0
    move-exception p1

    .line 134
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 2

    .line 154
    iput p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayWidth:I

    .line 155
    iput p3, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayHeight:I

    .line 156
    iget-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mOnSizeChanged:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 157
    iget-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mMeisheGlSurfaceListener:Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;

    iget-object v1, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    invoke-interface {p1, v1}, Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;->onSurfaceChanged(Landroid/graphics/SurfaceTexture;)V

    .line 158
    iput-boolean v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mOnSizeChanged:Z

    .line 160
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_PREVIEW]_onSurfaceChanged width = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "   height = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GLRenderer"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayWidth:I

    iget p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayHeight:I

    invoke-static {v0, v0, p1, p0}, Landroid/opengl/GLES20;->glViewport(IIII)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 145
    invoke-direct {p0}, Lcom/android/camera/meishecam/GLRenderer;->createEglContext()V

    .line 146
    invoke-direct {p0}, Lcom/android/camera/meishecam/GLRenderer;->setupGraphics()V

    .line 147
    invoke-direct {p0}, Lcom/android/camera/meishecam/GLRenderer;->setupVertexBuffer()V

    .line 148
    invoke-direct {p0}, Lcom/android/camera/meishecam/GLRenderer;->setupTexture()V

    .line 149
    iget-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mMeisheGlSurfaceListener:Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;

    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraPreviewTexture:Landroid/graphics/SurfaceTexture;

    invoke-interface {p1, p0}, Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;->onSurfaceCreated(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public setCameraId(I)V
    .locals 0

    .line 489
    iput p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mCameraId:I

    return-void
.end method

.method public setCurrentEffectSelected(I)V
    .locals 0

    .line 463
    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    if-eqz p0, :cond_0

    .line 464
    invoke-virtual {p0, p1}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->setCurrentPreviewEffectIndex(I)V

    :cond_0
    return-void
.end method

.method public setEffectModelSelected(Ljava/lang/String;Lcom/meicam/effect/sdk/NvsEffect;I)V
    .locals 1

    .line 451
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[MEISHE_FILTER_PREVIEW]_setEffectModelSelected: uuid="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  effectPtr = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "GLRenderer"

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    return-void

    .line 456
    :cond_0
    iget-object p3, p0, Lcom/android/camera/meishecam/GLRenderer;->mRenderCoreWrapper:Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    if-eqz p3, :cond_1

    .line 457
    invoke-virtual {p3, p2, p1}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->addNewRenderEffect(Lcom/meicam/effect/sdk/NvsEffect;Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    .line 459
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    .line 460
    iput p1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnintSkipCount:I

    return-void
.end method

.method public setEnableUninit(Z)V
    .locals 2

    .line 473
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_UNINIT]_setEnableUninit = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLRenderer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    return-void
.end method

.method public setIsPreviewCoverVisible(Z)V
    .locals 0

    .line 495
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mPreviewBlurInvisible:Z

    return-void
.end method

.method public setIsSizeChanged(Z)V
    .locals 0

    .line 492
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mOnSizeChanged:Z

    return-void
.end method

.method public setMeisheGlSurfaceListener(Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mMeisheGlSurfaceListener:Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;

    return-void
.end method

.method public setOrientation(II)V
    .locals 0

    .line 508
    iput p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mSensorOrientation:I

    .line 509
    iput p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mDisplayOrientation:I

    return-void
.end method

.method public setRenderEffectRun(Z)V
    .locals 0

    .line 512
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->mRenderEffectRun:Z

    const/4 p1, 0x0

    .line 513
    iput-boolean p1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnint:Z

    .line 514
    iput p1, p0, Lcom/android/camera/meishecam/GLRenderer;->enableUnintSkipCount:I

    return-void
.end method

.method public setTexSize(II)V
    .locals 1

    .line 483
    new-instance v0, Lcom/meicam/effect/sdk/NvsVideoResolution;

    invoke-direct {v0}, Lcom/meicam/effect/sdk/NvsVideoResolution;-><init>()V

    iput-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCurrentVideoResolution:Lcom/meicam/effect/sdk/NvsVideoResolution;

    .line 484
    iput p2, v0, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageWidth:I

    .line 485
    iput p1, v0, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageHeight:I

    .line 486
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "[MEISHE_FILTER_PREVIEW]_setTexSize  size = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/camera/meishecam/GLRenderer;->mCurrentVideoResolution:Lcom/meicam/effect/sdk/NvsVideoResolution;

    iget p2, p2, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " x "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer;->mCurrentVideoResolution:Lcom/meicam/effect/sdk/NvsVideoResolution;

    iget p0, p0, Lcom/meicam/effect/sdk/NvsVideoResolution;->imageHeight:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GLRenderer"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public uninitGLPreview(I)V
    .locals 2

    const-string v0, "GLRenderer"

    const-string v1, "[MEISHE_FILTER_UNINIT]_uninitGLPreview()"

    .line 499
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    iget-object v0, p0, Lcom/android/camera/meishecam/GLRenderer;->mGlView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/android/camera/meishecam/GLRenderer$1;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/meishecam/GLRenderer$1;-><init>(Lcom/android/camera/meishecam/GLRenderer;I)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method
