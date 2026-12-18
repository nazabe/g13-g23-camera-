.class public Lcom/android/camera/singleblur/SingleBlurRender;
.super Ljava/lang/Object;
.source "SingleBlurRender.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_CameraRender"


# instance fields
.field private final WAIT_INTERVAL_MS:J

.field private final WAIT_TIMEOUT_MS:J

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mBlurEnable:Z

.field private mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

.field private mCameraId:I

.field private mContext:Landroid/content/Context;

.field private mFrontCamera:Z

.field private mGradualBlurWeight:[F

.field private mOverlap:Landroid/view/SurfaceView;

.field private mPreviewCallback:Lcom/android/camera/singleblur/FrameDataCallback;

.field private mPreviewChange:Z

.field private mPreviewHeight:I

.field private mPreviewWidth:I

.field private mProcessInterval:I

.field private mRenderOnceFlg:Z

.field private mSegmentModel:Ljava/lang/String;

.field private mShowOriginal:Z

.field private mSingleBlurSurfaceListener:Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mSwitchingCamera:Z

.field private final mSyncObject:Ljava/lang/Object;

.field private mTakePictureHeight:I

.field private mTakePictureWidth:I

.field private mTextureId:I

.field private mTmpPreviewHeight:I

.field private mTmpPreviewWidth:I

.field private mUseFace:Z

.field private mUseGradualBlur:Z

.field private sync:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 6

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTextureId:I

    const/16 v0, 0x5a0

    .line 26
    iput v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewWidth:I

    const/16 v1, 0x438

    .line 27
    iput v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewHeight:I

    .line 32
    iput v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTakePictureWidth:I

    .line 33
    iput v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTakePictureHeight:I

    const/4 v0, 0x1

    .line 35
    iput v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mCameraId:I

    .line 36
    iput-boolean v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mFrontCamera:Z

    const/4 v1, 0x0

    .line 37
    iput-boolean v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSwitchingCamera:Z

    .line 39
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSyncObject:Ljava/lang/Object;

    .line 40
    iput-boolean v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mShowOriginal:Z

    .line 41
    iput-boolean v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewChange:Z

    const/4 v2, 0x4

    new-array v2, v2, [F

    .line 43
    fill-array-data v2, :array_0

    iput-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mGradualBlurWeight:[F

    .line 53
    iput-boolean v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mRenderOnceFlg:Z

    const/4 v2, 0x0

    .line 54
    iput-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBitmap:Landroid/graphics/Bitmap;

    .line 55
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->sync:Ljava/lang/Object;

    const-wide/16 v3, 0xbb8

    .line 56
    iput-wide v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->WAIT_TIMEOUT_MS:J

    const-wide/16 v3, 0x14

    .line 57
    iput-wide v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->WAIT_INTERVAL_MS:J

    .line 169
    new-instance v3, Lcom/android/camera/singleblur/SingleBlurRender$1;

    invoke-direct {v3, p0}, Lcom/android/camera/singleblur/SingleBlurRender$1;-><init>(Lcom/android/camera/singleblur/SingleBlurRender;)V

    iput-object v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewCallback:Lcom/android/camera/singleblur/FrameDataCallback;

    .line 60
    iput-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mContext:Landroid/content/Context;

    .line 61
    iput p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewWidth:I

    .line 62
    iput p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewHeight:I

    .line 64
    iput-boolean v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mUseFace:Z

    .line 65
    iput-boolean v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurEnable:Z

    .line 66
    iput v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mProcessInterval:I

    .line 67
    iput-boolean v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mUseGradualBlur:Z

    .line 68
    sget-object p2, Lcom/android/camera/singleblur/SingleBlurUtils;->BLUR_PREVIEW_SEGMENT_MODEL:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    .line 70
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "SingleBlurRender: mUseFace = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mUseFace:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, " mBlurEnable = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurEnable:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, " mProcessInterval = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mProcessInterval:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " mUseGradualBlur = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mUseGradualBlur:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, " mSegmentModel = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_CameraRender"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    if-eqz p2, :cond_1

    if-eqz p2, :cond_0

    const-string v3, "Default"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    goto :goto_1

    .line 77
    :cond_1
    :goto_0
    iput-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    .line 81
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 82
    new-instance p2, Lcom/android/camera/singleblur/STBlurPreview;

    iget-boolean v4, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mUseFace:Z

    xor-int/2addr v0, v4

    iget-object v4, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSegmentModel:Ljava/lang/String;

    invoke-direct {p2, p1, v0, v4}, Lcom/android/camera/singleblur/STBlurPreview;-><init>(Landroid/content/Context;ZLjava/lang/String;)V

    iput-object p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    .line 83
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "new STBlurPreview time="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    invoke-virtual {p1, v1}, Lcom/android/camera/singleblur/STBlurPreview;->setDebugMask(Z)I

    .line 85
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    const/16 p1, 0x1001

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/singleblur/STBlurPreview;->setParam(IF)I

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3f000000    # 0.5f
        0x3e99999a    # 0.3f
    .end array-data
.end method

.method static synthetic access$000(Lcom/android/camera/singleblur/SingleBlurRender;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewWidth:I

    return p0
.end method

.method static synthetic access$002(Lcom/android/camera/singleblur/SingleBlurRender;I)I
    .locals 0

    .line 19
    iput p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewWidth:I

    return p1
.end method

.method static synthetic access$100(Lcom/android/camera/singleblur/SingleBlurRender;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewHeight:I

    return p0
.end method

.method static synthetic access$102(Lcom/android/camera/singleblur/SingleBlurRender;I)I
    .locals 0

    .line 19
    iput p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewHeight:I

    return p1
.end method

.method static synthetic access$200(Lcom/android/camera/singleblur/SingleBlurRender;)Ljava/lang/Object;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSyncObject:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/singleblur/SingleBlurRender;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTmpPreviewWidth:I

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/singleblur/SingleBlurRender;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTmpPreviewHeight:I

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/singleblur/SingleBlurRender;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewChange:Z

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/singleblur/SingleBlurRender;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mFrontCamera:Z

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/singleblur/SingleBlurRender;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mProcessInterval:I

    return p0
.end method

.method static synthetic access$800(Lcom/android/camera/singleblur/SingleBlurRender;)Lcom/android/camera/singleblur/STBlurPreview;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    return-object p0
.end method

.method private initializePreviewBitmap()V
    .locals 12

    const/4 v0, 0x0

    .line 196
    iget v7, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTakePictureWidth:I

    .line 197
    iget v8, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTakePictureHeight:I

    add-int/lit8 v3, v8, 0x0

    mul-int v1, v7, v3

    .line 198
    new-array v9, v1, [I

    mul-int v1, v7, v8

    .line 199
    new-array v10, v1, [I

    .line 200
    invoke-static {v9}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object v6

    const/4 v11, 0x0

    .line 201
    invoke-virtual {v6, v11}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x0

    const/16 v4, 0x1908

    const/16 v5, 0x1401

    move v2, v7

    .line 202
    invoke-static/range {v0 .. v6}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    move v0, v11

    move v1, v0

    :goto_0
    if-ge v0, v8, :cond_1

    move v2, v11

    :goto_1
    if-ge v2, v7, :cond_0

    mul-int v3, v0, v7

    add-int/2addr v3, v2

    .line 208
    aget v3, v9, v3

    shr-int/lit8 v4, v3, 0x10

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v5, v3, 0x10

    const/high16 v6, 0xff0000

    and-int/2addr v5, v6

    const v6, -0xff0100

    and-int/2addr v3, v6

    or-int/2addr v3, v5

    or-int/2addr v3, v4

    sub-int v4, v8, v1

    add-int/lit8 v4, v4, -0x1

    mul-int/2addr v4, v7

    add-int/2addr v4, v2

    .line 212
    aput v3, v10, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 215
    :cond_1
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 216
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    .line 217
    iput-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBitmap:Landroid/graphics/Bitmap;

    .line 219
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v7, v8, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public destory()V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewCallback:Lcom/android/camera/singleblur/FrameDataCallback;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewCallback:Lcom/android/camera/singleblur/FrameDataCallback;

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 157
    :cond_1
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    invoke-virtual {p0}, Lcom/android/camera/singleblur/STBlurPreview;->destroy()I

    move-result p0

    if-eqz p0, :cond_2

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "destory error result code = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_CameraRender"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 7

    const/4 v0, 0x1

    .line 226
    iput-boolean v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mRenderOnceFlg:Z

    .line 228
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 229
    iget-object v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->sync:Ljava/lang/Object;

    monitor-enter v2

    .line 230
    :catch_0
    :cond_0
    :try_start_0
    iget-boolean v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mRenderOnceFlg:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 232
    :try_start_1
    iget-object v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->sync:Ljava/lang/Object;

    const-wide/16 v4, 0x14

    invoke-virtual {v3, v4, v5}, Ljava/lang/Object;->wait(J)V

    .line 234
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    const-wide/16 v5, 0xbb8

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    const-string v3, "CAM_CameraRender"

    const-string v4, "Timeout waiting"

    .line 235
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    :cond_1
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 243
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBitmap:Landroid/graphics/Bitmap;

    return-object p0

    :catchall_0
    move-exception p0

    .line 241
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 6

    .line 114
    iget-boolean p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSwitchingCamera:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/16 p1, 0x4100

    .line 117
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 118
    invoke-static {v0, v0, v0, p1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 120
    iget-boolean p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewChange:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 121
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSyncObject:Ljava/lang/Object;

    monitor-enter p1

    .line 122
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    iget v2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewWidth:I

    iget v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewHeight:I

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/singleblur/STBlurPreview;->initRender(II)I

    move-result v1

    if-eqz v1, :cond_1

    const-string v2, "CAM_CameraRender"

    .line 124
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init error result code = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    :cond_1
    iput-boolean v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewChange:Z

    .line 127
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 131
    :cond_2
    :goto_0
    iget-boolean p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mUseGradualBlur:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    .line 132
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    iget v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTextureId:I

    iget-object v4, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mGradualBlurWeight:[F

    iget-boolean v5, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mShowOriginal:Z

    if-nez v5, :cond_4

    iget-boolean v5, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurEnable:Z

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    move v1, v0

    :cond_4
    :goto_1
    invoke-virtual {p1, v3, v4, v2, v1}, Lcom/android/camera/singleblur/STBlurPreview;->processOESTextureGradual(I[F[IZ)I

    move-result p1

    goto :goto_3

    .line 134
    :cond_5
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurPreview:Lcom/android/camera/singleblur/STBlurPreview;

    iget v3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTextureId:I

    iget-boolean v4, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mShowOriginal:Z

    if-nez v4, :cond_7

    iget-boolean v4, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mBlurEnable:Z

    if-nez v4, :cond_6

    goto :goto_2

    :cond_6
    move v1, v0

    :cond_7
    :goto_2
    invoke-virtual {p1, v3, v2, v1}, Lcom/android/camera/singleblur/STBlurPreview;->processOESTexture(I[IZ)I

    move-result p1

    :goto_3
    if-eqz p1, :cond_8

    const-string v1, "CAM_CameraRender"

    .line 137
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "process error result code = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    :cond_8
    iget-boolean p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mRenderOnceFlg:Z

    if-eqz p1, :cond_9

    .line 141
    invoke-direct {p0}, Lcom/android/camera/singleblur/SingleBlurRender;->initializePreviewBitmap()V

    .line 142
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->sync:Ljava/lang/Object;

    monitor-enter p1

    .line 143
    :try_start_1
    iput-boolean v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mRenderOnceFlg:Z

    .line 144
    iget-object v0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->sync:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 145
    monitor-exit p1

    goto :goto_4

    :catchall_1
    move-exception p0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    .line 147
    :cond_9
    :goto_4
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz p1, :cond_a

    .line 148
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 149
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSingleBlurSurfaceListener:Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;

    if-eqz p1, :cond_a

    .line 150
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-interface {p1, p0}, Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;->onSurfaceUpdated(Landroid/graphics/SurfaceTexture;)V

    :cond_a
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 1

    .line 99
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onSurfaceChanged: width = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " height = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_CameraRender"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iput p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTakePictureWidth:I

    .line 101
    iput p3, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTakePictureHeight:I

    .line 102
    iget-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSingleBlurSurfaceListener:Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;

    if-eqz p1, :cond_0

    .line 103
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-interface {p1, p0}, Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;->onSurfaceChanged(Landroid/graphics/SurfaceTexture;)V

    :cond_0
    const/4 p0, 0x0

    .line 104
    invoke-static {p0, p0, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    const-string p1, "CAM_CameraRender"

    const-string p2, "onSurfaceCreated: "

    .line 90
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-static {}, Lcom/android/camera/singleblur/OpenGLUtils;->genOESTexture()I

    move-result p1

    iput p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTextureId:I

    .line 92
    new-instance p1, Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTextureId:I

    invoke-direct {p1, p2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 93
    iget-object p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSingleBlurSurfaceListener:Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;

    if-eqz p2, :cond_0

    .line 94
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewCallback:Lcom/android/camera/singleblur/FrameDataCallback;

    invoke-interface {p2, p1, p0}, Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;->onSurfaceCreated(Landroid/graphics/SurfaceTexture;Lcom/android/camera/singleblur/FrameDataCallback;)V

    :cond_0
    return-void
.end method

.method public setFrameDataCallback([B)V
    .locals 0

    .line 164
    iget-object p0, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mPreviewCallback:Lcom/android/camera/singleblur/FrameDataCallback;

    if-eqz p0, :cond_0

    .line 165
    invoke-interface {p0, p1}, Lcom/android/camera/singleblur/FrameDataCallback;->onPreviewFrame([B)V

    :cond_0
    return-void
.end method

.method public setPreviewSize(II)V
    .locals 0

    .line 108
    iput p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTmpPreviewWidth:I

    .line 109
    iput p2, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mTmpPreviewHeight:I

    return-void
.end method

.method public setSingleBlurSurfaceListener(Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/android/camera/singleblur/SingleBlurRender;->mSingleBlurSurfaceListener:Lcom/android/camera/singleblur/SingleBlurRender$OnSingleBlurSurfaceListener;

    return-void
.end method
