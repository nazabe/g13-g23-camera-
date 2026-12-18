.class public Lcom/android/camera/singleblur/STBlurPreview;
.super Ljava/lang/Object;
.source "STBlurPreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;
    }
.end annotation


# static fields
.field private static DEBUG:Z = false

.field public static final ST_BLUR_PARAM_TYPE_LEVEL:I = 0x1001

.field public static final ST_BLUR_PARAM_TYPE_MASK_EROSION_VALUE:I = 0x1005

.field public static final ST_BLUR_PARAM_TYPE_MASK_MIN_AREA_SIZE:I = 0x1004

.field public static final ST_BLUR_PARAM_TYPE_RECT_HEIGHT_SCALE:I = 0x1003

.field public static final ST_BLUR_PARAM_TYPE_RECT_WIDTH_SCALE:I = 0x1002

.field public static final ST_BUFFER_ERROR:I = -0x4

.field public static final ST_INTERNAL_ERROR:I = -0x6

.field public static final ST_OK:I = 0x0

.field public static final ST_PARAM_ERROR:I = -0x1

.field public static final ST_PROGRAM_ERROR:I = -0x3

.field public static final ST_SHADER_ERROR:I = -0x2

.field public static final ST_TEXTURE_ERROR:I = -0x5

.field private static final TAG:Ljava/lang/String; = "STBlurPreview"

.field private static mDetect:Lcom/sensetime/faceapi/FaceDetect;


# instance fields
.field private PROCESS_LIFE_CYCLE_TIME:J

.field private RESET_MASK_CYCLE_TIME:J

.field debugSegCount:J

.field debugSegSumTime:J

.field private mContext:Landroid/content/Context;

.field private mFrameNum:I

.field private mFrontCamera:Z

.field private mInitialized:Z

.field private mLastProcessTime:J

.field private mPreviewHeight:I

.field private mPreviewWidth:I

.field private mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

.field private mResetMask:Z

.field private mResetMaskTime:J

.field private mSegment:Lcom/sensetime/faceapi/FigureSegment;

.field private mSegmentBuffer:[B

.field private mSegmentBufferHeight:I

.field private mSegmentBufferWidth:I

.field private mSegmentModel:Ljava/lang/String;

.field private mSegmentOption:I

.field private mSegmentOutBuffer:Ljava/nio/ByteBuffer;

.field private mSegmentOutBufferInfo:[I

.field private mSetDefaultParam:Z

.field private final mSyncObject:Ljava/lang/Object;

.field private mTmpFaceRects:[Landroid/graphics/Rect;

.field private mTmpYaws:[F

.field private mTrack:Lcom/sensetime/faceapi/FaceTrack;

.field private mUseDetect:Z

.field private mUseSegment:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    .line 88
    invoke-direct {p0, p1, v0}, Lcom/android/camera/singleblur/STBlurPreview;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 6

    const/4 v3, 0x0

    .line 96
    sget-object v4, Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;->RESIZE_320W:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

    sget-object v5, Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;->TWO_THREAD:Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/singleblur/STBlurPreview;-><init>(Landroid/content/Context;ZLjava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLjava/lang/String;)V
    .locals 6

    .line 99
    sget-object v4, Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;->RESIZE_320W:Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;

    sget-object v5, Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;->TWO_THREAD:Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/singleblur/STBlurPreview;-><init>(Landroid/content/Context;ZLjava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLjava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V
    .locals 9

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseDetect:Z

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 52
    iput-object v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    const/16 v1, 0x1c

    .line 53
    iput v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOption:I

    const/4 v1, 0x1

    .line 58
    iput-boolean v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    .line 62
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    const-wide/16 v2, 0xbb8

    .line 70
    iput-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->PROCESS_LIFE_CYCLE_TIME:J

    .line 72
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mResetMask:Z

    const-wide/16 v2, 0x12c

    .line 74
    iput-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->RESET_MASK_CYCLE_TIME:J

    .line 78
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSetDefaultParam:Z

    const-wide/16 v2, 0x0

    .line 528
    iput-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    .line 529
    iput-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    .line 110
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mInitialized:Z

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/android/camera/singleblur/STBlurPreview;->destroy()I

    .line 113
    :cond_0
    iput-boolean p2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    .line 114
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lcom/android/camera/singleblur/STBlurPreview$1;

    move-object v2, v8

    move-object v3, p0

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/singleblur/STBlurPreview$1;-><init>(Lcom/android/camera/singleblur/STBlurPreview;ZLjava/lang/String;Lcom/sensetime/faceapi/model/FaceConfig$FaceImageResize;Lcom/sensetime/faceapi/model/FaceConfig$TrackThreadCount;)V

    invoke-direct {v0, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 127
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 129
    invoke-static {p1}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->start(Landroid/content/Context;)V

    .line 130
    iput-boolean v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mInitialized:Z

    .line 131
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/singleblur/STBlurPreview;Lcom/sensetime/faceapi/FigureSegment;)Lcom/sensetime/faceapi/FigureSegment;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    return-object p1
.end method

.method static synthetic access$102(Lcom/android/camera/singleblur/STBlurPreview;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentModel:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/singleblur/STBlurPreview;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseDetect:Z

    return p0
.end method

.method static synthetic access$302(Lcom/sensetime/faceapi/FaceDetect;)Lcom/sensetime/faceapi/FaceDetect;
    .locals 0

    .line 22
    sput-object p0, Lcom/android/camera/singleblur/STBlurPreview;->mDetect:Lcom/sensetime/faceapi/FaceDetect;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/singleblur/STBlurPreview;Lcom/sensetime/faceapi/FaceTrack;)Lcom/sensetime/faceapi/FaceTrack;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTrack:Lcom/sensetime/faceapi/FaceTrack;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/singleblur/STBlurPreview;[BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 0

    .line 22
    invoke-direct/range {p0 .. p5}, Lcom/android/camera/singleblur/STBlurPreview;->doOnPreviewCallback([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    return-void
.end method

.method private static copyRects([Lcom/sensetime/faceapi/model/FaceInfo;)[Landroid/graphics/Rect;
    .locals 5

    .line 631
    array-length v0, p0

    new-array v1, v0, [Landroid/graphics/Rect;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 633
    new-instance v3, Landroid/graphics/Rect;

    aget-object v4, p0, v2

    iget-object v4, v4, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    invoke-direct {v3, v4}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private doOnPreviewCallback([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 2

    .line 506
    sget-boolean v0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "doOnPreviewCallback data.length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "STBlurPreview"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    :cond_0
    invoke-direct {p0, p4}, Lcom/android/camera/singleblur/STBlurPreview;->setDefaultParamIfNeed(Z)V

    .line 510
    iput-boolean p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    .line 511
    iput p2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewWidth:I

    .line 512
    iput p3, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewHeight:I

    .line 513
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    if-eqz v0, :cond_2

    .line 514
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    if-eqz v0, :cond_3

    .line 515
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseDetect:Z

    if-eqz v0, :cond_1

    .line 516
    invoke-direct/range {p0 .. p5}, Lcom/android/camera/singleblur/STBlurPreview;->onSegmentV2([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    goto :goto_0

    .line 518
    :cond_1
    invoke-direct/range {p0 .. p5}, Lcom/android/camera/singleblur/STBlurPreview;->onSegment([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    goto :goto_0

    .line 522
    :cond_2
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTrack:Lcom/sensetime/faceapi/FaceTrack;

    if-eqz v0, :cond_3

    .line 523
    invoke-direct/range {p0 .. p5}, Lcom/android/camera/singleblur/STBlurPreview;->onTrack([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private getMaskTextureByFace(Z)I
    .locals 11

    .line 324
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    monitor-enter v0

    .line 325
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpFaceRects:[Landroid/graphics/Rect;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    array-length v3, v1

    if-lez v3, :cond_1

    .line 326
    array-length v1, v1

    .line 327
    new-array v3, v1, [Landroid/graphics/Rect;

    .line 328
    new-array v4, v1, [F

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_0

    .line 330
    iget-object v6, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpYaws:[F

    aget v6, v6, v5

    aput v6, v4, v5

    .line 331
    new-instance v6, Landroid/graphics/Rect;

    iget-object v7, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpFaceRects:[Landroid/graphics/Rect;

    aget-object v7, v7, v5

    invoke-direct {v6, v7}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    move-object v6, v4

    goto :goto_1

    :cond_1
    move-object v3, v2

    move-object v6, v3

    .line 334
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    move-object v4, v2

    goto :goto_2

    :cond_2
    move-object v4, v3

    :goto_2
    const/4 v5, 0x0

    .line 338
    iget v7, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewWidth:I

    iget v8, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewHeight:I

    invoke-static {}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->getDegree()I

    move-result p1

    add-int/lit16 p1, p1, 0x10e

    rem-int/lit16 v9, p1, 0x168

    iget-boolean v10, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    invoke-static/range {v4 .. v10}, Lcom/sensetime/blur/BlurFilterLibrary;->getMaskTextureByFace([Landroid/graphics/Rect;Z[FIIIZ)I

    move-result p0

    return p0

    :catchall_0
    move-exception p0

    .line 334
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private getMaskTextureBySegment(Z)I
    .locals 10

    .line 292
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    monitor-enter v0

    .line 293
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBuffer:[B

    .line 294
    iget v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferWidth:I

    .line 295
    iget v3, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferHeight:I

    .line 296
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mResetMask:Z

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    move v0, v4

    .line 299
    :goto_0
    array-length v6, v1

    if-ge v0, v6, :cond_0

    .line 300
    aput-byte v5, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 302
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/android/camera/singleblur/STBlurPreview;->mResetMaskTime:J

    sub-long/2addr v6, v8

    iget-wide v8, p0, Lcom/android/camera/singleblur/STBlurPreview;->RESET_MASK_CYCLE_TIME:J

    cmp-long v0, v6, v8

    if-lez v0, :cond_1

    .line 303
    iput-boolean v4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mResetMask:Z

    :cond_1
    if-nez p1, :cond_4

    if-eqz v1, :cond_4

    const/4 p0, 0x1

    new-array p1, p0, [I

    .line 309
    invoke-static {v1, v2, v3, p0, p1}, Lcom/sensetime/blur/BlurFilterLibrary;->processMaskBuffer([BIIZ[I)I

    move-result p0

    if-eqz p0, :cond_2

    const-string v0, "STBlurPreview"

    .line 311
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "processMask error result code = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :cond_2
    sget-boolean p0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p0, :cond_3

    const-string p0, "STBlurPreview"

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMaskTextureBySegment out after process outTexture : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, p1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    aget v5, p1, v4

    :cond_4
    return v5

    :catchall_0
    move-exception p0

    .line 296
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 1

    .line 703
    invoke-static {}, Lcom/sensetime/blur/BlurFilterLibrary;->getVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private onSegment([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 15

    move-object v0, p0

    move/from16 v6, p2

    move/from16 v5, p3

    move-object/from16 v10, p5

    .line 531
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    aget v2, v1, v12

    mul-int/2addr v2, v5

    aget v1, v1, v11

    mul-int/2addr v1, v6

    if-eq v2, v1, :cond_1

    .line 532
    :cond_0
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    const/16 v2, 0xf0

    iget-object v3, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    invoke-virtual {v1, v6, v5, v2, v3}, Lcom/sensetime/faceapi/FigureSegment;->createOutputBuffer(III[I)I

    .line 533
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    aget v2, v1, v12

    aget v1, v1, v11

    mul-int/2addr v2, v1

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    .line 535
    :cond_1
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 536
    invoke-static/range {p4 .. p4}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->getFaceOrientation(Z)Lcom/sensetime/faceapi/model/FaceOrientation;

    move-result-object v7

    .line 537
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 538
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    sget-object v3, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

    iget-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    iget v9, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOption:I

    move-object/from16 v2, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p2

    invoke-virtual/range {v1 .. v9}, Lcom/sensetime/faceapi/FigureSegment;->segment([BLcom/sensetime/faceapi/model/CvPixelFormat;IIILcom/sensetime/faceapi/model/FaceOrientation;[BI)I

    .line 539
    iget-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v13

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    .line 540
    iget-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    .line 541
    sget-boolean v1, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v1, :cond_2

    const-string v1, "STBlurPreview"

    .line 542
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "segment time = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    iget-wide v5, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    :cond_2
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    monitor-enter v1

    .line 546
    :try_start_0
    iget-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    iput-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBuffer:[B

    .line 547
    iget-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    aget v3, v2, v12

    iput v3, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferWidth:I

    .line 548
    aget v2, v2, v11

    iput v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferHeight:I

    .line 549
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v10, :cond_3

    .line 552
    iget-boolean v0, v0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    const/4 v1, 0x0

    invoke-interface {v10, v0, v1, v1}, Lcom/android/camera/singleblur/STBlurPreviewCallback;->onResult(Z[B[Lcom/sensetime/faceapi/model/FaceInfo;)V

    :cond_3
    return-void

    :catchall_0
    move-exception v0

    .line 549
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private onSegmentV2([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v15, p5

    .line 557
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    const/16 v16, 0x1

    const/16 v17, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    aget v2, v1, v17

    mul-int/2addr v2, v9

    aget v1, v1, v16

    mul-int/2addr v1, v8

    if-eq v2, v1, :cond_1

    .line 558
    :cond_0
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    const/16 v2, 0xf0

    iget-object v3, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    invoke-virtual {v1, v8, v9, v2, v3}, Lcom/sensetime/faceapi/FigureSegment;->createOutputBuffer(III[I)I

    .line 559
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    aget v2, v1, v17

    aget v1, v1, v16

    mul-int/2addr v2, v1

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    .line 561
    :cond_1
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 562
    invoke-static/range {p4 .. p4}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->getFaceOrientation(Z)Lcom/sensetime/faceapi/model/FaceOrientation;

    move-result-object v10

    .line 563
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 568
    sget-object v1, Lcom/android/camera/singleblur/STBlurPreview;->mDetect:Lcom/sensetime/faceapi/FaceDetect;

    sget-object v3, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

    move-object/from16 v2, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p2

    move-object v7, v10

    invoke-virtual/range {v1 .. v7}, Lcom/sensetime/faceapi/FaceDetect;->detect([BLcom/sensetime/faceapi/model/CvPixelFormat;IIILcom/sensetime/faceapi/model/FaceOrientation;)[Lcom/sensetime/faceapi/model/FaceInfo;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 570
    array-length v2, v1

    if-gtz v2, :cond_2

    goto/16 :goto_1

    .line 574
    :cond_2
    array-length v11, v1

    .line 576
    invoke-static {v1}, Lcom/android/camera/singleblur/STBlurPreview;->copyRects([Lcom/sensetime/faceapi/model/FaceInfo;)[Landroid/graphics/Rect;

    move-result-object v2

    .line 579
    new-array v12, v11, [I

    .line 580
    new-array v13, v11, [I

    .line 581
    new-array v14, v11, [I

    .line 582
    new-array v7, v11, [I

    .line 583
    new-array v6, v11, [F

    move/from16 v3, v17

    :goto_0
    if-ge v3, v11, :cond_4

    .line 585
    aget-object v4, v2, v3

    iget v5, v4, Landroid/graphics/Rect;->left:I

    move-object/from16 p4, v6

    int-to-double v5, v5

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-double v8, v4

    aget-object v4, v1, v3

    iget v4, v4, Lcom/sensetime/faceapi/model/FaceInfo;->yaw:F

    const/high16 v20, 0x43340000    # 180.0f

    div-float v4, v4, v20

    move-object/from16 v20, v10

    move/from16 v21, v11

    float-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v5, v8

    double-to-int v4, v5

    aput v4, v12, v3

    .line 586
    aget-object v4, v2, v3

    iget v5, v4, Landroid/graphics/Rect;->top:I

    aput v5, v13, v3

    .line 587
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    aput v4, v14, v3

    .line 588
    aget-object v4, v2, v3

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    aput v4, v7, v3

    .line 589
    sget-boolean v4, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v4, :cond_3

    const-string v4, "STBlurPreview"

    .line 590
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "faceRects: i="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v12, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", y="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v13, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", w="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v14, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", h="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v7, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const-string v4, "STBlurPreview"

    .line 592
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "faceRects: i="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v12, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", y="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v13, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", w="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v14, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", h="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v7, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, 0x1

    move/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v6, p4

    move-object/from16 v10, v20

    move/from16 v11, v21

    goto/16 :goto_0

    :cond_4
    move-object/from16 p4, v6

    move-object/from16 v20, v10

    move/from16 v21, v11

    .line 596
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    sget-object v3, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

    iget-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    .line 598
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v22

    iget v11, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOption:I

    move-object/from16 v2, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v23, p4

    move/from16 v6, p2

    move-object/from16 v24, v7

    move-object/from16 v7, v20

    move/from16 v8, v21

    move-object v9, v12

    move-object v10, v13

    move/from16 v20, v11

    move-object v11, v14

    move-object/from16 v12, v24

    move-object/from16 v13, v23

    move-object/from16 v14, v22

    move/from16 v15, v20

    .line 596
    invoke-virtual/range {v1 .. v15}, Lcom/sensetime/faceapi/FigureSegment;->segment([BLcom/sensetime/faceapi/model/CvPixelFormat;IIILcom/sensetime/faceapi/model/FaceOrientation;I[I[I[I[I[F[BI)I

    .line 599
    iget-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v3, v18

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    .line 600
    iget-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    .line 601
    sget-boolean v1, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v1, :cond_5

    const-string v1, "STBlurPreview"

    .line 602
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "segment time = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    iget-wide v5, v0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    :cond_5
    iget-object v1, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    monitor-enter v1

    .line 606
    :try_start_0
    iget-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    iput-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBuffer:[B

    .line 607
    iget-object v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOutBufferInfo:[I

    aget v3, v2, v17

    iput v3, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferWidth:I

    .line 608
    aget v2, v2, v16

    iput v2, v0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferHeight:I

    .line 609
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v1, p5

    if-eqz v1, :cond_6

    .line 612
    iget-boolean v0, v0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2, v2}, Lcom/android/camera/singleblur/STBlurPreviewCallback;->onResult(Z[B[Lcom/sensetime/faceapi/model/FaceInfo;)V

    :cond_6
    return-void

    :catchall_0
    move-exception v0

    .line 609
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_7
    :goto_1
    const-string v0, "STBlurPreview"

    const-string v1, "doProcessBlur: face = null !"

    .line 571
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onTrack([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 7

    .line 617
    invoke-static {p4}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->getFaceOrientation(Z)Lcom/sensetime/faceapi/model/FaceOrientation;

    move-result-object v6

    .line 618
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTrack:Lcom/sensetime/faceapi/FaceTrack;

    sget-object v2, Lcom/sensetime/faceapi/model/CvPixelFormat;->NV21:Lcom/sensetime/faceapi/model/CvPixelFormat;

    move-object v1, p1

    move v3, p2

    move v4, p3

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lcom/sensetime/faceapi/FaceTrack;->track([BLcom/sensetime/faceapi/model/CvPixelFormat;IILcom/sensetime/faceapi/model/FaceOrientation;)[Lcom/sensetime/faceapi/model/FaceInfo;

    move-result-object p1

    .line 619
    sget-boolean v0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v0, :cond_1

    .line 620
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTrack dir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sensetime/faceapi/model/FaceOrientation;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", face="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    const-string v1, "null"

    goto :goto_0

    :cond_0
    array-length v1, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "STBlurPreview"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/camera/singleblur/STBlurPreview;->onFaceUpdate([Lcom/sensetime/faceapi/model/FaceInfo;IIZ)V

    if-eqz p5, :cond_2

    const/16 v0, 0x5a

    .line 624
    invoke-static {p1, p2, p3, p4, v0}, Lcom/sensetime/faceapi/utils/FaceRotationUtil;->rotateFaceInfos([Lcom/sensetime/faceapi/model/FaceInfo;IIZI)V

    .line 626
    iget-boolean p0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    const/4 p1, 0x0

    invoke-interface {p5, p0, p1, p1}, Lcom/android/camera/singleblur/STBlurPreviewCallback;->onResult(Z[B[Lcom/sensetime/faceapi/model/FaceInfo;)V

    :cond_2
    return-void
.end method

.method public static setDebug(Z)I
    .locals 0

    .line 686
    sput-boolean p0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    .line 687
    invoke-static {p0}, Lcom/sensetime/blur/BlurFilterLibrary;->setDebug(Z)I

    move-result p0

    return p0
.end method

.method private setDefaultParamIfNeed(Z)V
    .locals 2

    .line 489
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSetDefaultParam:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    if-eq v0, p1, :cond_3

    .line 490
    :cond_0
    sget-boolean v0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v0, :cond_1

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDefaultParamIfNeed mFrontCamera="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", frontCamera="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "STBlurPreview"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/16 v0, 0x1004

    const/16 v1, 0x1005

    if-eqz p1, :cond_2

    const p1, 0x3e99999a    # 0.3f

    .line 494
    invoke-virtual {p0, v1, p1}, Lcom/android/camera/singleblur/STBlurPreview;->setParam(IF)I

    const p1, 0x3e19999a    # 0.15f

    .line 495
    invoke-virtual {p0, v0, p1}, Lcom/android/camera/singleblur/STBlurPreview;->setParam(IF)I

    const/16 p1, 0x1c

    .line 496
    iput p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOption:I

    goto :goto_0

    :cond_2
    const p1, 0x3ec7ae14    # 0.39f

    .line 498
    invoke-virtual {p0, v1, p1}, Lcom/android/camera/singleblur/STBlurPreview;->setParam(IF)I

    const p1, 0x3de147ae    # 0.11f

    .line 499
    invoke-virtual {p0, v0, p1}, Lcom/android/camera/singleblur/STBlurPreview;->setParam(IF)I

    const/16 p1, 0x18

    .line 500
    iput p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOption:I

    :goto_0
    const/4 p1, 0x1

    .line 502
    iput-boolean p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSetDefaultParam:Z

    :cond_3
    return-void
.end method


# virtual methods
.method public destroy()I
    .locals 3

    .line 138
    invoke-static {}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->stop()V

    .line 139
    sget-boolean v0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    const-string v1, "STBlurPreview"

    if-eqz v0, :cond_0

    const-string v0, "destroy"

    .line 140
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 143
    invoke-virtual {v0}, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->release()V

    .line 145
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 149
    :goto_0
    sget-boolean v0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "destroy process thread join"

    .line 150
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    :cond_1
    iput-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    .line 154
    :cond_2
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTrack:Lcom/sensetime/faceapi/FaceTrack;

    if-eqz v0, :cond_3

    .line 155
    invoke-virtual {v0}, Lcom/sensetime/faceapi/FaceHandleBase;->release()V

    .line 156
    iput-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTrack:Lcom/sensetime/faceapi/FaceTrack;

    .line 158
    :cond_3
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    if-eqz v0, :cond_4

    .line 159
    invoke-virtual {v0}, Lcom/sensetime/faceapi/FaceHandleBase;->release()V

    .line 160
    iput-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegment:Lcom/sensetime/faceapi/FigureSegment;

    .line 162
    :cond_4
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseDetect:Z

    if-eqz v0, :cond_5

    sget-object v0, Lcom/android/camera/singleblur/STBlurPreview;->mDetect:Lcom/sensetime/faceapi/FaceDetect;

    if-eqz v0, :cond_5

    .line 163
    invoke-virtual {v0}, Lcom/sensetime/faceapi/FaceHandleBase;->release()V

    .line 164
    sput-object v2, Lcom/android/camera/singleblur/STBlurPreview;->mDetect:Lcom/sensetime/faceapi/FaceDetect;

    :cond_5
    const/4 v0, 0x0

    .line 167
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mInitialized:Z

    .line 169
    invoke-virtual {p0}, Lcom/android/camera/singleblur/STBlurPreview;->destroyRender()I

    move-result p0

    return p0
.end method

.method public destroyRender()I
    .locals 0

    .line 189
    invoke-static {}, Lcom/sensetime/blur/BlurFilterLibrary;->destroy()I

    move-result p0

    return p0
.end method

.method public getTimeLog()Ljava/lang/String;
    .locals 5

    .line 706
    iget-wide v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 709
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "segment time = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegSumTime:J

    iget-wide v3, p0, Lcom/android/camera/singleblur/STBlurPreview;->debugSegCount:J

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " ms"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public initRender(II)I
    .locals 1

    const/4 v0, 0x0

    .line 179
    iput v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrameNum:I

    .line 180
    invoke-static {p1, p2}, Lcom/sensetime/blur/BlurFilterLibrary;->init(II)I

    move-result p0

    return p0
.end method

.method public onFaceUpdate([Lcom/sensetime/faceapi/model/FaceInfo;IIZ)V
    .locals 3

    const/4 v0, 0x0

    .line 450
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    .line 451
    iput-boolean p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    .line 452
    iput p2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewWidth:I

    .line 453
    iput p3, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewHeight:I

    .line 454
    iget-object p2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    monitor-enter p2

    if-eqz p1, :cond_0

    .line 455
    :try_start_0
    array-length p3, p1

    if-lez p3, :cond_0

    .line 456
    array-length p3, p1

    .line 457
    new-array p4, p3, [Landroid/graphics/Rect;

    iput-object p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpFaceRects:[Landroid/graphics/Rect;

    .line 458
    new-array p4, p3, [F

    iput-object p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpYaws:[F

    :goto_0
    if-ge v0, p3, :cond_1

    .line 460
    iget-object p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpYaws:[F

    aget-object v1, p1, v0

    iget v1, v1, Lcom/sensetime/faceapi/model/FaceInfo;->yaw:F

    aput v1, p4, v0

    .line 461
    iget-object p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpFaceRects:[Landroid/graphics/Rect;

    new-instance v1, Landroid/graphics/Rect;

    aget-object v2, p1, v0

    iget-object v2, v2, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    aput-object v1, p4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 464
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpFaceRects:[Landroid/graphics/Rect;

    .line 465
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mTmpYaws:[F

    .line 467
    :cond_1
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    return-void

    :catchall_0
    move-exception p0

    .line 467
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onPreviewCallback([BIIZ)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 348
    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/singleblur/STBlurPreview;->onPreviewCallback([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    return-void
.end method

.method public onPreviewCallback([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 8

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v7, p5

    .line 359
    invoke-virtual/range {v0 .. v7}, Lcom/android/camera/singleblur/STBlurPreview;->onPreviewCallback([BIIZZILcom/android/camera/singleblur/STBlurPreviewCallback;)V

    return-void
.end method

.method public onPreviewCallback([BIIZZILcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 6

    const/4 v0, 0x1

    const-string v1, "STBlurPreview"

    if-le p6, v0, :cond_1

    .line 372
    iget v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrameNum:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrameNum:I

    rem-int/2addr v0, p6

    if-eqz v0, :cond_1

    .line 373
    sget-boolean p0, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "onPreviewCallback drop this frame"

    .line 374
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    .line 378
    :cond_1
    sget-boolean p6, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p6, :cond_2

    const-string p6, "onPreviewCallback do"

    .line 379
    invoke-static {v1, p6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    if-eqz p5, :cond_4

    .line 382
    iget-object p5, p0, Lcom/android/camera/singleblur/STBlurPreview;->mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    if-nez p5, :cond_3

    .line 383
    new-instance p5, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    invoke-direct {p5, p0}, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;-><init>(Lcom/android/camera/singleblur/STBlurPreview;)V

    iput-object p5, p0, Lcom/android/camera/singleblur/STBlurPreview;->mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    .line 384
    invoke-virtual {p5}, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->start()V

    .line 386
    :cond_3
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mProcessThread:Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p7

    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->updateBuffer([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    goto :goto_0

    :cond_4
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p7

    .line 388
    invoke-direct/range {v0 .. v5}, Lcom/android/camera/singleblur/STBlurPreview;->doOnPreviewCallback([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V

    .line 391
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    return-void
.end method

.method public onSegmentUpdate([BIIII)V
    .locals 1

    const/4 v0, 0x1

    .line 477
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    .line 478
    iget-object v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSyncObject:Ljava/lang/Object;

    monitor-enter v0

    .line 479
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBuffer:[B

    .line 480
    iput p2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferWidth:I

    .line 481
    iput p3, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentBufferHeight:I

    .line 482
    iput p4, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewWidth:I

    .line 483
    iput p5, p0, Lcom/android/camera/singleblur/STBlurPreview;->mPreviewHeight:I

    .line 484
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 485
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    return-void

    :catchall_0
    move-exception p0

    .line 484
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public processOESTexture(I[IZ)I
    .locals 4

    .line 225
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->PROCESS_LIFE_CYCLE_TIME:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 226
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    if-eqz v0, :cond_0

    .line 227
    invoke-direct {p0, p3}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureBySegment(Z)I

    move-result p3

    goto :goto_0

    .line 229
    :cond_0
    invoke-direct {p0, p3}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureByFace(Z)I

    move-result p3

    goto :goto_0

    .line 232
    :cond_1
    sget-boolean p3, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p3, :cond_2

    const-string p3, "STBlurPreview"

    const-string v0, "processOESTexture mask beyond the life cycle!"

    .line 233
    invoke-static {p3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p3, -0x1

    .line 236
    :goto_0
    iget-boolean p0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    invoke-static {p1, p3, p0, p2}, Lcom/sensetime/blur/BlurFilterLibrary;->processOESTextureByMask(IIZ[I)I

    move-result p0

    return p0
.end method

.method public processOESTextureGradual(I[F[IZ)I
    .locals 6

    .line 272
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->PROCESS_LIFE_CYCLE_TIME:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 273
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    if-eqz v0, :cond_0

    .line 274
    invoke-direct {p0, p4}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureBySegment(Z)I

    move-result p4

    goto :goto_0

    .line 276
    :cond_0
    invoke-direct {p0, p4}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureByFace(Z)I

    move-result p4

    goto :goto_0

    .line 279
    :cond_1
    sget-boolean p4, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p4, :cond_2

    const-string p4, "STBlurPreview"

    const-string v0, "processOESTexture mask beyond the life cycle!"

    .line 280
    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p4, -0x1

    :goto_0
    move v1, p4

    .line 283
    iget-boolean v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    invoke-static {}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->getDegree()I

    move-result v3

    move v0, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/sensetime/blur/BlurFilterLibrary;->processOESTexureByMaskGradual(IIZI[F[I)I

    move-result p0

    return p0
.end method

.method public processTexture(I[IZ)I
    .locals 4

    .line 202
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->PROCESS_LIFE_CYCLE_TIME:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 203
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    if-eqz v0, :cond_0

    .line 204
    invoke-direct {p0, p3}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureBySegment(Z)I

    move-result p3

    goto :goto_0

    .line 206
    :cond_0
    invoke-direct {p0, p3}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureByFace(Z)I

    move-result p3

    goto :goto_0

    .line 209
    :cond_1
    sget-boolean p3, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p3, :cond_2

    const-string p3, "STBlurPreview"

    const-string v0, "processTexture mask beyond the life cycle!"

    .line 210
    invoke-static {p3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p3, -0x1

    .line 213
    :goto_0
    iget-boolean p0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    invoke-static {p1, p3, p0, p2}, Lcom/sensetime/blur/BlurFilterLibrary;->processTextureByMask(IIZ[I)I

    move-result p0

    return p0
.end method

.method public processTextureGradual(I[F[IZ)I
    .locals 6

    .line 248
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mLastProcessTime:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->PROCESS_LIFE_CYCLE_TIME:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 249
    iget-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mUseSegment:Z

    if-eqz v0, :cond_0

    .line 250
    invoke-direct {p0, p4}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureBySegment(Z)I

    move-result p4

    goto :goto_0

    .line 252
    :cond_0
    invoke-direct {p0, p4}, Lcom/android/camera/singleblur/STBlurPreview;->getMaskTextureByFace(Z)I

    move-result p4

    goto :goto_0

    .line 255
    :cond_1
    sget-boolean p4, Lcom/android/camera/singleblur/STBlurPreview;->DEBUG:Z

    if-eqz p4, :cond_2

    const-string p4, "STBlurPreview"

    const-string v0, "processOESTexture mask beyond the life cycle!"

    .line 256
    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p4, -0x1

    :goto_0
    move v1, p4

    .line 259
    iget-boolean v2, p0, Lcom/android/camera/singleblur/STBlurPreview;->mFrontCamera:Z

    invoke-static {}, Lcom/sensetime/faceapi/utils/AccelerometerManager;->getDegree()I

    move-result v3

    move v0, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/sensetime/blur/BlurFilterLibrary;->processTexureByMaskGradual(IIZI[F[I)I

    move-result p0

    return p0
.end method

.method public resetMask()V
    .locals 2

    const/4 v0, 0x1

    .line 639
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mResetMask:Z

    .line 640
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/singleblur/STBlurPreview;->mResetMaskTime:J

    return-void
.end method

.method public rotateGrdualTexture(IZZ)I
    .locals 0

    .line 660
    invoke-static {p1, p2, p3}, Lcom/sensetime/blur/BlurFilterLibrary;->rotateGradualTexture(IZZ)I

    move-result p0

    return p0
.end method

.method public rotateMaskTexture(IZZ)I
    .locals 0

    .line 650
    invoke-static {p1, p2, p3}, Lcom/sensetime/blur/BlurFilterLibrary;->rotateMaskTexture(IZZ)I

    move-result p0

    return p0
.end method

.method public setDebugMask(Z)I
    .locals 0

    .line 696
    invoke-static {p1}, Lcom/sensetime/blur/BlurFilterLibrary;->setDebugMask(Z)I

    move-result p0

    return p0
.end method

.method public setParam(IF)I
    .locals 0

    .line 669
    invoke-static {p1, p2}, Lcom/sensetime/blur/BlurFilterLibrary;->setParam(IF)I

    move-result p0

    return p0
.end method

.method public setSegmentOption(I)V
    .locals 0

    .line 677
    iput p1, p0, Lcom/android/camera/singleblur/STBlurPreview;->mSegmentOption:I

    return-void
.end method
