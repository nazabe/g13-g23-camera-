.class public Lcom/android/camera/APSService;
.super Landroid/app/Service;
.source "APSService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/APSService$LocalBinder;,
        Lcom/android/camera/APSService$APSProcessRunnable;,
        Lcom/android/camera/APSService$BitmapOutputStream;,
        Lcom/android/camera/APSService$ImageRefinerMode;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "apsservice"


# instance fields
.field private ProcessorItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/APSProcessorItem;",
            ">;"
        }
    .end annotation
.end field

.field private final SR_NOTIFICATION_CHANNEL:Ljava/lang/String;

.field private final START_NOTIFICATION_ID:I

.field exifOut:Ljava/io/ByteArrayOutputStream;

.field private isAPPBinded:Z

.field private isAlgorInited:Z

.field private isDoingProcess:Z

.field private isThreadInited:Z

.field jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

.field private mAPSProcessRunnable:Lcom/android/camera/APSService$APSProcessRunnable;

.field public mAlgorithmload:Landroid/os/ConditionVariable;

.field private final mBinder:Landroid/os/IBinder;

.field private mCaptureModule:Lcom/android/camera/CaptureModule;

.field public mEffectRenderInit:Z

.field private mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

.field private mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

.field private mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

.field private mThreadAPSProcess:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 128
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    .line 135
    new-instance v0, Lcom/android/camera/APSService$LocalBinder;

    invoke-direct {v0, p0}, Lcom/android/camera/APSService$LocalBinder;-><init>(Lcom/android/camera/APSService;)V

    iput-object v0, p0, Lcom/android/camera/APSService;->mBinder:Landroid/os/IBinder;

    const/4 v0, 0x1

    .line 136
    iput v0, p0, Lcom/android/camera/APSService;->START_NOTIFICATION_ID:I

    const-string v0, "camera_notification_channel"

    .line 137
    iput-object v0, p0, Lcom/android/camera/APSService;->SR_NOTIFICATION_CHANNEL:Ljava/lang/String;

    .line 138
    new-instance v0, Lcom/android/camera/APSService$APSProcessRunnable;

    invoke-direct {v0, p0}, Lcom/android/camera/APSService$APSProcessRunnable;-><init>(Lcom/android/camera/APSService;)V

    iput-object v0, p0, Lcom/android/camera/APSService;->mAPSProcessRunnable:Lcom/android/camera/APSService$APSProcessRunnable;

    const/4 v0, 0x0

    .line 139
    iput-object v0, p0, Lcom/android/camera/APSService;->mThreadAPSProcess:Ljava/lang/Thread;

    const/4 v0, 0x0

    .line 140
    iput-boolean v0, p0, Lcom/android/camera/APSService;->isDoingProcess:Z

    .line 141
    iput-boolean v0, p0, Lcom/android/camera/APSService;->isAPPBinded:Z

    .line 142
    iput-boolean v0, p0, Lcom/android/camera/APSService;->isThreadInited:Z

    .line 143
    iput-boolean v0, p0, Lcom/android/camera/APSService;->isAlgorInited:Z

    .line 144
    iput-boolean v0, p0, Lcom/android/camera/APSService;->mEffectRenderInit:Z

    .line 145
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v0, p0, Lcom/android/camera/APSService;->mAlgorithmload:Landroid/os/ConditionVariable;

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/APSService;Lcom/android/camera/aps/ImageRefinerUtil;)Lcom/android/camera/aps/ImageRefinerUtil;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/android/camera/APSService;->mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

    return-object p1
.end method

.method static synthetic access$102(Lcom/android/camera/APSService;Lcom/android/camera/aps/SingleFrameUtil;)Lcom/android/camera/aps/SingleFrameUtil;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/android/camera/APSService;->mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

    return-object p1
.end method

.method static synthetic access$202(Lcom/android/camera/APSService;Lcom/android/camera/aps/MorphoHDSRUtil;)Lcom/android/camera/aps/MorphoHDSRUtil;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/android/camera/APSService;->mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

    return-object p1
.end method

.method static synthetic access$302(Lcom/android/camera/APSService;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/android/camera/APSService;->isAlgorInited:Z

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/camera/APSService;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic access$500(Lcom/android/camera/APSService;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/android/camera/APSService;->isDoingProcess:Z

    return p0
.end method

.method static synthetic access$502(Lcom/android/camera/APSService;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/android/camera/APSService;->isDoingProcess:Z

    return p1
.end method

.method static synthetic access$600(Lcom/android/camera/APSService;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/android/camera/APSService;->isAPPBinded:Z

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/APSService;)Lcom/android/camera/CaptureModule;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/android/camera/APSService;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-object p0
.end method

.method private initAPSSetting(ILcom/android/camera/APSService$ImageRefinerMode;IIZZII)V
    .locals 6

    .line 241
    iget-boolean p5, p0, Lcom/android/camera/APSService;->isAlgorInited:Z

    if-nez p5, :cond_0

    .line 242
    iget-object p5, p0, Lcom/android/camera/APSService;->mAlgorithmload:Landroid/os/ConditionVariable;

    invoke-virtual {p5}, Landroid/os/ConditionVariable;->block()V

    const-string p5, "apsservice"

    const-string p6, "initAPSSetting: Algor inited"

    .line 243
    invoke-static {p5, p6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    :cond_0
    sget-object p5, Lcom/android/camera/APSService$ImageRefinerMode;->HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

    if-ne p2, p5, :cond_1

    .line 247
    iget-object p2, p0, Lcom/android/camera/APSService;->mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

    invoke-virtual {p2}, Lcom/android/camera/aps/MorphoHDSRUtil;->nativeMorphoHDSRInit()I

    goto :goto_0

    .line 248
    :cond_1
    sget-object p5, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    if-eq p2, p5, :cond_2

    .line 249
    iget-object p2, p0, Lcom/android/camera/APSService;->mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

    invoke-virtual {p2}, Lcom/android/camera/aps/ImageRefinerUtil;->nativeImageRefinerInit()I

    .line 251
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/camera/APSService;->mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

    move v1, p1

    move v2, p3

    move v3, p4

    move v4, p7

    move v5, p8

    invoke-virtual/range {v0 .. v5}, Lcom/android/camera/aps/SingleFrameUtil;->nativeSingleFrameInit(IIIII)I

    return-void
.end method

.method private proceseMeisheFilter([BIIILandroid/hardware/camera2/TotalCaptureResult;Lcom/android/camera/APSProcessorItem;)[B
    .locals 25

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    move/from16 v12, p3

    move-object/from16 v13, p6

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_CAPTURE]_mNvsCaptureEffectRenderCore = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v13, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\t  mCurrentFilterEffect = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v13, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "  size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v14, "apsservice"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    iget-object v0, v13, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    if-eqz v0, :cond_0

    .line 531
    iget-boolean v1, v9, Lcom/android/camera/APSService;->mEffectRenderInit:Z

    if-nez v1, :cond_0

    const/4 v1, 0x6

    .line 532
    invoke-virtual {v0, v1}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->initialize(I)Z

    :cond_0
    const/16 v8, 0x64

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p2

    move/from16 v6, p3

    move-object/from16 v7, p5

    .line 535
    invoke-virtual/range {v0 .. v8}, Lcom/android/camera/APSService;->nv21ToUpscaleJpeg([BIIIIILandroid/hardware/camera2/TotalCaptureResult;I)[B

    move-result-object v0

    mul-int v1, v11, v12

    mul-int/lit8 v1, v1, 0x3

    const/4 v2, 0x2

    .line 536
    div-int/2addr v1, v2

    if-eqz v10, :cond_2

    .line 537
    array-length v3, v10

    if-ne v3, v1, :cond_2

    .line 538
    invoke-virtual/range {p0 .. p3}, Lcom/android/camera/APSService;->nv21ToRGB([BII)[B

    move-result-object v17

    .line 540
    new-instance v1, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;

    invoke-direct {v1}, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;-><init>()V

    .line 541
    iput v11, v1, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;->frameWidth:I

    .line 542
    iput v12, v1, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;->frameHeight:I

    .line 543
    iput v2, v1, Lcom/meicam/effect/sdk/NvsVideoFrameInfo;->pixelFormat:I

    .line 544
    iget-object v2, v13, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    if-eqz v2, :cond_2

    .line 545
    iget-object v15, v13, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    const/16 v19, 0x5a

    const/16 v20, 0x2

    const/16 v21, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    const/16 v24, 0x0

    move-object/from16 v16, v2

    move-object/from16 v18, v1

    invoke-virtual/range {v15 .. v24}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->renderEffect(Lcom/meicam/effect/sdk/NvsEffect;[BLcom/meicam/effect/sdk/NvsVideoFrameInfo;IIZJI)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 546
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[MEISHE_FILTER_CAPTURE]_proceseMeisheFilter  byteBuffer = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_1

    .line 548
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v12, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 549
    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    move/from16 v2, p4

    move-object/from16 v3, p5

    .line 550
    invoke-virtual {v9, v0, v2, v3}, Lcom/android/camera/APSService;->bitmapToJpeg(Landroid/graphics/Bitmap;ILandroid/hardware/camera2/TotalCaptureResult;)[B

    move-result-object v2

    .line 551
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[MEISHE_FILTER_CAPTURE]_proceseMeisheFilter  dstBytes = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 552
    iget-object v3, v13, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    iget-object v4, v13, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v3, v4}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearEffectResources(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 553
    iget-object v3, v13, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v3}, Lcom/meicam/effect/sdk/NvsEffect;->release()V

    .line 554
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 555
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const-string v0, "[MEISHE_FILTER_CAPTURE]_clear buffer"

    .line 556
    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 559
    :cond_1
    iget-object v1, v13, Lcom/android/camera/APSProcessorItem;->mNvsCaptureEffectRenderCore:Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    iget-object v2, v13, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v1, v2}, Lcom/meicam/effect/sdk/NvsEffectRenderCore;->clearEffectResources(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 560
    iget-object v1, v13, Lcom/android/camera/APSProcessorItem;->mCurrentFilterEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v1}, Lcom/meicam/effect/sdk/NvsEffect;->release()V

    :cond_2
    return-object v0
.end method


# virtual methods
.method public addExifTags([BILandroid/hardware/camera2/TotalCaptureResult;)[B
    .locals 6

    .line 788
    new-instance v0, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v0}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    .line 789
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifInterface;->addMakeAndModelTag()Z

    .line 790
    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addOrientationTag(I)Z

    .line 791
    sget p2, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 792
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v3

    .line 791
    invoke-virtual {v0, p2, v1, v2, v3}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    if-eqz p3, :cond_6

    .line 794
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 795
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addFlashTag(Z)V

    .line 797
    :cond_1
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    const-wide/16 v1, 0x64

    const/high16 v3, 0x42c80000    # 100.0f

    if-eqz p2, :cond_2

    .line 798
    new-instance p2, Lcom/android/camera/exif/Rational;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    mul-float/2addr v4, v3

    float-to-int v4, v4

    int-to-long v4, v4

    invoke-direct {p2, v4, v5, v1, v2}, Lcom/android/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addFocalLength(Lcom/android/camera/exif/Rational;)V

    .line 800
    :cond_2
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 801
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addWhiteBalanceMode(I)V

    .line 803
    :cond_3
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 804
    new-instance p2, Lcom/android/camera/exif/Rational;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    mul-float/2addr v4, v3

    float-to-int v3, v4

    int-to-long v3, v3

    invoke-direct {p2, v3, v4, v1, v2}, Lcom/android/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addAperture(Lcom/android/camera/exif/Rational;)V

    .line 806
    :cond_4
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 807
    new-instance p2, Lcom/android/camera/exif/Rational;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    invoke-direct {p2, v1, v2, v3, v4}, Lcom/android/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addExposureTime(Lcom/android/camera/exif/Rational;)V

    .line 809
    :cond_5
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 810
    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/android/camera/exif/ExifInterface;->addISO(I)V

    .line 813
    :cond_6
    iget-object p2, p0, Lcom/android/camera/APSService;->exifOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 816
    :try_start_0
    iget-object p2, p0, Lcom/android/camera/APSService;->exifOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/exif/ExifInterface;->writeExif([BLjava/io/OutputStream;)V

    .line 817
    iget-object p1, p0, Lcom/android/camera/APSService;->exifOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string p2, "apsservice"

    const-string p3, "Could not write EXIF"

    .line 819
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 821
    :try_start_1
    iget-object p0, p0, Lcom/android/camera/APSService;->exifOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 823
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method public addWaterMark([BIIILandroid/hardware/camera2/TotalCaptureResult;IZZI)[B
    .locals 11

    move v0, p2

    move v3, p3

    move/from16 v1, p9

    .line 605
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v4, "pref_camera2_signature_watermark_key"

    invoke-virtual {v2, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 607
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/camera/CameraHolder;->getCameraCharacteristics(I)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v2

    .line 608
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x10e

    const/16 v6, 0xb4

    const/16 v8, 0x5a

    const-string v9, "apsservice"

    const/16 v10, 0x168

    if-nez v4, :cond_4

    .line 610
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int v2, v2, p6

    add-int/2addr v2, v10

    rem-int/2addr v2, v10

    rsub-int v2, v2, 0x168

    if-eq v2, v8, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v5, :cond_1

    if-eq v2, v10, :cond_0

    goto/16 :goto_0

    .line 615
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cameraID = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p3, p2}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 617
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 620
    :try_start_0
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v10, v1, v2}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v1

    .line 621
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->rotateYUVDegree90([BII)[B

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 623
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 622
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 625
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 626
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_0

    .line 653
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p2, p3}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 652
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 654
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v2

    .line 655
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v2, v4, v5}, Lcom/android/camera/ImageUtils;->rotateYUVDegree180([BII)[B

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 657
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 656
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V

    goto/16 :goto_0

    .line 633
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p3, p2}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 632
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 634
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v2

    .line 635
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v2, v4, v5}, Lcom/android/camera/ImageUtils;->rotateYUVDegree270([BII)[B

    move-result-object v6

    .line 636
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int v4, v0, v2

    const/4 v5, 0x0

    .line 637
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 636
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V

    goto/16 :goto_0

    .line 643
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p2, p3}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 642
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 644
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v6

    const/4 v4, 0x0

    .line 646
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int v5, v3, v2

    .line 647
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 646
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V

    goto/16 :goto_0

    .line 663
    :cond_4
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int v1, v1, p6

    rem-int/2addr v1, v10

    .line 664
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rotation1 = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_8

    if-eq v1, v8, :cond_7

    if-eq v1, v6, :cond_6

    if-eq v1, v5, :cond_5

    goto/16 :goto_0

    .line 695
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p2, p3}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 694
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 696
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v2

    .line 697
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v2, v4, v5}, Lcom/android/camera/ImageUtils;->rotateYUVDegree180([BII)[B

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 699
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 698
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V

    goto/16 :goto_0

    .line 685
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p3, p2}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 684
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 686
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v2

    .line 687
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v2, v4, v5}, Lcom/android/camera/ImageUtils;->rotateYUVDegree270([BII)[B

    move-result-object v6

    .line 688
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int v4, v0, v2

    const/4 v5, 0x0

    .line 689
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 688
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V

    goto/16 :goto_0

    .line 705
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p2, p3}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 704
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 706
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v6

    const/4 v4, 0x0

    .line 708
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int v5, v3, v2

    .line 709
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 708
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V

    goto :goto_0

    .line 670
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, p3, p2}, Landroid/util/Size;-><init>(II)V

    move/from16 v5, p7

    move/from16 v6, p8

    .line 669
    invoke-static/range {v5 .. v10}, Lcom/android/camera/WatermarkGenerator;->createWatermarkBitmap(ZZLjava/lang/String;JLandroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 672
    :try_start_1
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v10, v1, v2}, Lcom/android/camera/ImageUtils;->bitmapToNv21(Landroid/graphics/Bitmap;II)[B

    move-result-object v1

    .line 673
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/android/camera/ImageUtils;->rotateYUVDegree90([BII)[B

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 675
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v9, 0x1

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 674
    invoke-static/range {v1 .. v9}, Lcom/android/camera/ImageUtils;->addWaterMarkNV21([BIIII[BIIZ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 677
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 678
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    :goto_0
    return-object p1
.end method

.method public bitmapToJpeg(Landroid/graphics/Bitmap;ILandroid/hardware/camera2/TotalCaptureResult;)[B
    .locals 3

    .line 745
    iget-object v0, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 746
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x55

    iget-object v2, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 747
    iget-object p1, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    invoke-virtual {p1}, Lcom/android/camera/APSService$BitmapOutputStream;->getArray()[B

    move-result-object p1

    .line 748
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/APSService;->addExifTags([BILandroid/hardware/camera2/TotalCaptureResult;)[B

    move-result-object p0

    return-object p0
.end method

.method public cropYuvImage([B[BIIILandroid/graphics/Rect;)[B
    .locals 6

    .line 720
    iget p0, p6, Landroid/graphics/Rect;->left:I

    const-string v0, "apsservice"

    if-gt p0, p4, :cond_3

    iget v1, p6, Landroid/graphics/Rect;->top:I

    if-gt v1, p5, :cond_3

    .line 722
    invoke-virtual {p6}, Landroid/graphics/Rect;->width()I

    move-result v1

    add-int/2addr p0, v1

    if-gt p0, p4, :cond_3

    iget p0, p6, Landroid/graphics/Rect;->top:I

    .line 723
    invoke-virtual {p6}, Landroid/graphics/Rect;->height()I

    move-result p4

    add-int/2addr p0, p4

    if-le p0, p5, :cond_0

    goto :goto_1

    .line 727
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "cropYuvImage,cropRect:"

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    iget p0, p6, Landroid/graphics/Rect;->left:I

    .line 729
    iget p4, p6, Landroid/graphics/Rect;->top:I

    .line 730
    invoke-virtual {p6}, Landroid/graphics/Rect;->width()I

    move-result p5

    .line 731
    invoke-virtual {p6}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 732
    invoke-virtual {p6}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p6}, Landroid/graphics/Rect;->height()I

    move-result p6

    mul-int/2addr v1, p6

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    mul-int p6, p5, v0

    .line 734
    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    add-int v3, v2, p4

    mul-int v4, v3, p3

    add-int/2addr v4, p0

    mul-int v5, v2, p5

    .line 736
    invoke-static {p1, v4, v1, v5, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 737
    rem-int/lit8 v4, v2, 0x2

    if-nez v4, :cond_1

    .line 738
    div-int/lit8 v3, v3, 0x2

    mul-int/2addr v3, p3

    add-int/2addr v3, p0

    div-int/lit8 v4, v2, 0x2

    mul-int/2addr v4, p5

    add-int/2addr v4, p6

    invoke-static {p2, v3, v1, v4, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1

    .line 724
    :cond_3
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "can crop this image with the roi "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public doAPSItemProcess(Lcom/android/camera/APSProcessorItem;)V
    .locals 27

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    .line 357
    iget v2, v11, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    iget-object v3, v11, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    iget v4, v11, Lcom/android/camera/APSProcessorItem;->mEnableFaceBeauty:I

    iget v5, v11, Lcom/android/camera/APSProcessorItem;->mEnableSelfMirror:I

    iget-boolean v6, v11, Lcom/android/camera/APSProcessorItem;->mEnableLogoMask:Z

    iget-boolean v7, v11, Lcom/android/camera/APSProcessorItem;->mEnableTimeMask:Z

    iget v8, v11, Lcom/android/camera/APSProcessorItem;->mEnableSingleBlur:I

    iget v9, v11, Lcom/android/camera/APSProcessorItem;->mJpegRotation:I

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v9}, Lcom/android/camera/APSService;->initAPSSetting(ILcom/android/camera/APSService$ImageRefinerMode;IIZZII)V

    .line 360
    iget-object v0, v11, Lcom/android/camera/APSProcessorItem;->mMetaDatas:Ljava/util/ArrayList;

    .line 361
    iget v1, v11, Lcom/android/camera/APSProcessorItem;->mStride:I

    .line 362
    iget v2, v11, Lcom/android/camera/APSProcessorItem;->mOutWidth:I

    if-le v2, v1, :cond_0

    move v6, v2

    goto :goto_0

    :cond_0
    move v6, v1

    .line 365
    :goto_0
    iget v1, v11, Lcom/android/camera/APSProcessorItem;->mOutHeight:I

    mul-int/2addr v1, v6

    .line 366
    div-int/lit8 v2, v1, 0x2

    .line 367
    new-array v3, v1, [B

    .line 368
    new-array v4, v2, [B

    const/4 v7, 0x0

    .line 370
    :goto_1
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/android/camera/APSProcessorItem;->getImagesNum()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 371
    iget-object v8, v11, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v9, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    if-ne v8, v9, :cond_1

    goto :goto_2

    .line 373
    :cond_1
    sget-object v12, Lcom/android/camera/APSService$ImageRefinerMode;->HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

    if-ne v8, v12, :cond_2

    iget-object v8, v11, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    if-eqz v8, :cond_2

    iget-object v12, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    if-eqz v12, :cond_2

    .line 374
    iget-object v13, v10, Lcom/android/camera/APSService;->mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, [B

    iget-object v8, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, [B

    iget v8, v11, Lcom/android/camera/APSProcessorItem;->mWidth:I

    iget v12, v11, Lcom/android/camera/APSProcessorItem;->mHeight:I

    iget v5, v11, Lcom/android/camera/APSProcessorItem;->mStride:I

    move/from16 v16, v8

    move/from16 v17, v12

    move/from16 v18, v5

    invoke-virtual/range {v13 .. v18}, Lcom/android/camera/aps/MorphoHDSRUtil;->nativeMorphoHDSRAddImage([B[BIII)I

    goto :goto_2

    .line 377
    :cond_2
    iget-object v5, v11, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    if-eqz v5, :cond_3

    iget-object v8, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    if-eqz v8, :cond_3

    .line 378
    iget-object v12, v10, Lcom/android/camera/APSService;->mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, [B

    iget-object v5, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v14, v5

    check-cast v14, [B

    iget v15, v11, Lcom/android/camera/APSProcessorItem;->mWidth:I

    iget v5, v11, Lcom/android/camera/APSProcessorItem;->mHeight:I

    iget v8, v11, Lcom/android/camera/APSProcessorItem;->mStride:I

    move/from16 v16, v5

    move/from16 v17, v8

    invoke-virtual/range {v12 .. v17}, Lcom/android/camera/aps/ImageRefinerUtil;->nativeImageRefinerAddImage([B[BIII)I

    .line 382
    :cond_3
    :goto_2
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;

    .line 383
    iget-object v8, v11, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v12, Lcom/android/camera/APSService$ImageRefinerMode;->HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

    if-ne v8, v12, :cond_4

    .line 384
    iget-object v8, v10, Lcom/android/camera/APSService;->mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

    iget v9, v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->iso:I

    iget-wide v12, v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->exp:J

    invoke-virtual {v8, v9, v12, v13}, Lcom/android/camera/aps/MorphoHDSRUtil;->nativeMorphoHDSRAddMetaData(IJ)I

    goto :goto_3

    :cond_4
    if-eq v8, v9, :cond_5

    .line 386
    iget-object v8, v10, Lcom/android/camera/APSService;->mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

    iget v9, v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->iso:I

    iget v12, v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->ev:I

    iget-wide v13, v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->exp:J

    invoke-virtual {v8, v9, v12, v13, v14}, Lcom/android/camera/aps/ImageRefinerUtil;->nativeImageRefinerAddMetaData(IIJ)I

    :cond_5
    :goto_3
    if-nez v7, :cond_6

    .line 389
    iget-object v8, v10, Lcom/android/camera/APSService;->mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

    iget v9, v11, Lcom/android/camera/APSProcessorItem;->mBeautyLevel:I

    iget v12, v11, Lcom/android/camera/APSProcessorItem;->mEyeEnlarge:I

    iget v13, v11, Lcom/android/camera/APSProcessorItem;->mFaceSlender:I

    invoke-virtual {v8, v9, v12, v13}, Lcom/android/camera/aps/SingleFrameUtil;->nativeSingleFrameAddBeautyParams(III)I

    .line 390
    iget-object v8, v10, Lcom/android/camera/APSService;->mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

    iget v9, v11, Lcom/android/camera/APSProcessorItem;->mSingleBlurLevel:I

    invoke-virtual {v8, v9}, Lcom/android/camera/aps/SingleFrameUtil;->nativeSingleFrameAddSingleBlurParams(I)I

    .line 391
    iget-object v8, v10, Lcom/android/camera/APSService;->mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

    iget v5, v5, Lcom/android/camera/APSProcessorItem$MetaDataInfo;->iso:I

    invoke-virtual {v8, v5}, Lcom/android/camera/aps/SingleFrameUtil;->nativeSingleFrameAddMetaData(I)I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 395
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 399
    :cond_7
    iget-object v0, v11, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    sget-object v9, Lcom/android/camera/APSService$ImageRefinerMode;->HDSR:Lcom/android/camera/APSService$ImageRefinerMode;

    const-string v5, "doAPSItemProcess: arraycopy error:"

    const-string v7, "apsservice"

    if-ne v0, v9, :cond_8

    .line 400
    iget-object v12, v10, Lcom/android/camera/APSService;->mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

    iget v15, v11, Lcom/android/camera/APSProcessorItem;->mOutWidth:I

    iget v0, v11, Lcom/android/camera/APSProcessorItem;->mOutHeight:I

    iget v8, v11, Lcom/android/camera/APSProcessorItem;->mZoomRatio:F

    iget v14, v11, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    iget-object v13, v11, Lcom/android/camera/APSProcessorItem;->mFaceRects:[I

    move-object/from16 v25, v9

    iget v9, v11, Lcom/android/camera/APSProcessorItem;->mFaceNum:I

    move-object/from16 v26, v5

    iget v5, v11, Lcom/android/camera/APSProcessorItem;->mJpegRotation:I

    move-object/from16 v20, v13

    move-object v13, v3

    move/from16 v19, v14

    move-object v14, v4

    move/from16 v16, v0

    move/from16 v17, v6

    move/from16 v18, v8

    move/from16 v21, v9

    move/from16 v22, v5

    invoke-virtual/range {v12 .. v22}, Lcom/android/camera/aps/MorphoHDSRUtil;->nativeMorphoHDSRProcess([B[BIIIFI[III)I

    move-result v0

    goto/16 :goto_5

    :cond_8
    move-object/from16 v26, v5

    move-object/from16 v25, v9

    .line 403
    sget-object v5, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    if-eq v0, v5, :cond_c

    .line 405
    sget-object v5, Lcom/android/camera/APSService$2;->$SwitchMap$com$android$camera$APSService$ImageRefinerMode:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v5, v0

    const/4 v5, 0x1

    if-eq v0, v5, :cond_9

    const/4 v8, 0x2

    if-eq v0, v8, :cond_b

    const/4 v5, 0x3

    if-eq v0, v5, :cond_a

    :cond_9
    const/16 v18, 0x0

    goto :goto_4

    :cond_a
    move/from16 v18, v8

    goto :goto_4

    :cond_b
    move/from16 v18, v5

    .line 416
    :goto_4
    iget-object v12, v10, Lcom/android/camera/APSService;->mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

    iget v15, v11, Lcom/android/camera/APSProcessorItem;->mOutWidth:I

    iget v0, v11, Lcom/android/camera/APSProcessorItem;->mOutHeight:I

    iget v5, v11, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    iget-object v8, v11, Lcom/android/camera/APSProcessorItem;->mFaceRects:[I

    iget v9, v11, Lcom/android/camera/APSProcessorItem;->mFaceNum:I

    iget v14, v11, Lcom/android/camera/APSProcessorItem;->mJpegRotation:I

    iget v13, v11, Lcom/android/camera/APSProcessorItem;->mHDRType:I

    iget v10, v11, Lcom/android/camera/APSProcessorItem;->mHighConfig:I

    move/from16 v23, v13

    move-object v13, v3

    move/from16 v22, v14

    move-object v14, v4

    move/from16 v16, v0

    move/from16 v17, v6

    move/from16 v19, v5

    move-object/from16 v20, v8

    move/from16 v21, v9

    move/from16 v24, v10

    invoke-virtual/range {v12 .. v24}, Lcom/android/camera/aps/ImageRefinerUtil;->nativeImageRefinerProcess([B[BIIIII[IIIII)I

    move-result v0

    goto :goto_5

    .line 422
    :cond_c
    :try_start_1
    iget-object v0, v11, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    if-eqz v0, :cond_d

    iget-object v5, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    if-eqz v5, :cond_d

    const/4 v5, 0x0

    .line 423
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v5, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 424
    iget-object v0, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v5, v4, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_2

    :cond_d
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_e

    .line 437
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "doAPSItemProcess: processRet = "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    :try_start_2
    iget-object v0, v11, Lcom/android/camera/APSProcessorItem;->mYBytes:Ljava/util/ArrayList;

    if-eqz v0, :cond_e

    iget-object v5, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    if-eqz v5, :cond_e

    const/4 v5, 0x0

    .line 440
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v5, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 441
    iget-object v0, v11, Lcom/android/camera/APSProcessorItem;->mUVBytes:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v5, v4, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v1, v26

    .line 444
    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 445
    invoke-virtual/range {p1 .. p1}, Lcom/android/camera/APSProcessorItem;->releaseAPSSetting()V

    .line 448
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void

    :cond_e
    :goto_6
    move-object/from16 v10, p0

    .line 452
    iget-object v12, v10, Lcom/android/camera/APSService;->mSingleFrameUtil:Lcom/android/camera/aps/SingleFrameUtil;

    iget v15, v11, Lcom/android/camera/APSProcessorItem;->mOutWidth:I

    iget v0, v11, Lcom/android/camera/APSProcessorItem;->mOutHeight:I

    iget-object v1, v11, Lcom/android/camera/APSProcessorItem;->mFaceRects:[I

    iget v2, v11, Lcom/android/camera/APSProcessorItem;->mFaceNum:I

    move-object v13, v3

    move-object v14, v4

    move/from16 v16, v0

    move/from16 v17, v6

    move-object/from16 v18, v1

    move/from16 v19, v2

    invoke-virtual/range {v12 .. v19}, Lcom/android/camera/aps/SingleFrameUtil;->nativeSingleFrameProcess([B[BIII[II)I

    .line 454
    invoke-virtual/range {p1 .. p1}, Lcom/android/camera/APSProcessorItem;->releaseAPSSetting()V

    .line 455
    iget v0, v11, Lcom/android/camera/APSProcessorItem;->mOutWidth:I

    iget v5, v11, Lcom/android/camera/APSProcessorItem;->mOutHeight:I

    iget-object v7, v11, Lcom/android/camera/APSProcessorItem;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    iget v8, v11, Lcom/android/camera/APSProcessorItem;->mJpegRotation:I

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v4

    move v4, v0

    move-object/from16 v0, v25

    move-object/from16 v9, p1

    invoke-virtual/range {v1 .. v9}, Lcom/android/camera/APSService;->generateImage([B[BIIILandroid/hardware/camera2/TotalCaptureResult;ILcom/android/camera/APSProcessorItem;)[B

    move-result-object v1

    .line 457
    iget-object v2, v10, Lcom/android/camera/APSService;->mCaptureModule:Lcom/android/camera/CaptureModule;

    iget-object v3, v11, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    invoke-virtual/range {p1 .. p1}, Lcom/android/camera/APSProcessorItem;->getJpegName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/camera/CaptureModule;->APSAddImage([BLcom/android/camera/APSService$ImageRefinerMode;Ljava/lang/String;)V

    .line 459
    iget-object v1, v11, Lcom/android/camera/APSProcessorItem;->mImageRefinerMode:Lcom/android/camera/APSService$ImageRefinerMode;

    if-ne v1, v0, :cond_f

    .line 460
    iget-object v0, v10, Lcom/android/camera/APSService;->mMorphoHDSRUtil:Lcom/android/camera/aps/MorphoHDSRUtil;

    invoke-virtual {v0}, Lcom/android/camera/aps/MorphoHDSRUtil;->nativeMorphoHDSRUninit()I

    goto :goto_7

    .line 461
    :cond_f
    sget-object v0, Lcom/android/camera/APSService$ImageRefinerMode;->OFF:Lcom/android/camera/APSService$ImageRefinerMode;

    if-eq v1, v0, :cond_10

    .line 462
    iget-object v0, v10, Lcom/android/camera/APSService;->mImageRefinerUtil:Lcom/android/camera/aps/ImageRefinerUtil;

    invoke-virtual {v0}, Lcom/android/camera/aps/ImageRefinerUtil;->nativeImageRefinerUninit()I

    .line 468
    :cond_10
    :goto_7
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void

    :catch_2
    move-exception v0

    move-object/from16 v1, v26

    .line 427
    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 428
    invoke-virtual/range {p1 .. p1}, Lcom/android/camera/APSProcessorItem;->releaseAPSSetting()V

    .line 431
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method public doAPSProcess(Lcom/android/camera/APSProcessorItem;)V
    .locals 4

    .line 324
    iget-object v0, p0, Lcom/android/camera/APSService;->mThreadAPSProcess:Ljava/lang/Thread;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 325
    :cond_0
    iget-object v0, p0, Lcom/android/camera/APSService;->mAPSProcessRunnable:Lcom/android/camera/APSService$APSProcessRunnable;

    invoke-virtual {v0, v1}, Lcom/android/camera/APSService$APSProcessRunnable;->destroy(Z)V

    .line 326
    iget-object v0, p0, Lcom/android/camera/APSService;->mAPSProcessRunnable:Lcom/android/camera/APSService$APSProcessRunnable;

    invoke-virtual {v0}, Lcom/android/camera/APSService$APSProcessRunnable;->ready()V

    const-string v0, "apsservice"

    const-string v2, "doAPSProcess new ThreadAPSProcess"

    .line 327
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    new-instance v0, Ljava/lang/Thread;

    iget-object v2, p0, Lcom/android/camera/APSService;->mAPSProcessRunnable:Lcom/android/camera/APSService$APSProcessRunnable;

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/android/camera/APSService;->mThreadAPSProcess:Ljava/lang/Thread;

    .line 329
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 331
    :cond_1
    iget-object v0, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    if-nez v0, :cond_2

    .line 332
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    .line 334
    :cond_2
    iget-object v0, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    monitor-enter v0

    .line 335
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "apsservice"

    .line 336
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doAPSProcess add size = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-object p1, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 338
    iget-object p1, p0, Lcom/android/camera/APSService;->ProcessorItems:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x3

    if-lt p1, v2, :cond_3

    .line 339
    iget-object p0, p0, Lcom/android/camera/APSService;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureModule;->onAPSstateChange(Z)V

    .line 341
    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public generateImage([B[BIIILandroid/hardware/camera2/TotalCaptureResult;ILcom/android/camera/APSProcessorItem;)[B
    .locals 24

    move-object/from16 v6, p8

    .line 495
    new-instance v13, Landroid/graphics/Rect;

    const/4 v0, 0x0

    move/from16 v5, p3

    move/from16 v4, p4

    invoke-direct {v13, v0, v0, v5, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cropYuvImage, rect:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "apsservice"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget v0, v13, Landroid/graphics/Rect;->left:I

    and-int/lit8 v2, v0, 0x1

    const/4 v15, 0x1

    if-ne v2, v15, :cond_0

    sub-int/2addr v0, v15

    .line 498
    iput v0, v13, Landroid/graphics/Rect;->left:I

    .line 500
    :cond_0
    iget v0, v13, Landroid/graphics/Rect;->right:I

    and-int/lit8 v2, v0, 0x1

    if-ne v2, v15, :cond_1

    sub-int/2addr v0, v15

    .line 501
    iput v0, v13, Landroid/graphics/Rect;->right:I

    .line 503
    :cond_1
    iget v0, v13, Landroid/graphics/Rect;->top:I

    and-int/lit8 v2, v0, 0x1

    if-ne v2, v15, :cond_2

    sub-int/2addr v0, v15

    .line 504
    iput v0, v13, Landroid/graphics/Rect;->top:I

    .line 506
    :cond_2
    iget v0, v13, Landroid/graphics/Rect;->bottom:I

    and-int/lit8 v2, v0, 0x1

    if-ne v2, v15, :cond_3

    sub-int/2addr v0, v15

    .line 507
    iput v0, v13, Landroid/graphics/Rect;->bottom:I

    :cond_3
    const/16 v0, 0x64

    .line 510
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p5

    move/from16 v11, p3

    move/from16 v12, p4

    .line 511
    invoke-virtual/range {v7 .. v13}, Lcom/android/camera/APSService;->cropYuvImage([B[BIIILandroid/graphics/Rect;)[B

    move-result-object v1

    const-string v2, "cropYuvImage done"

    .line 512
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    iget-boolean v2, v6, Lcom/android/camera/APSProcessorItem;->mEnableLogoMask:Z

    if-nez v2, :cond_5

    iget-boolean v7, v6, Lcom/android/camera/APSProcessorItem;->mEnableTimeMask:Z

    if-eqz v7, :cond_4

    goto :goto_0

    :cond_4
    move-object v2, v1

    move v9, v15

    goto :goto_1

    .line 514
    :cond_5
    :goto_0
    iget-boolean v7, v6, Lcom/android/camera/APSProcessorItem;->mEnableTimeMask:Z

    iget v8, v6, Lcom/android/camera/APSProcessorItem;->mCameraId:I

    move-object/from16 v14, p0

    move v9, v15

    move-object v15, v1

    move/from16 v16, p3

    move/from16 v17, p4

    move/from16 v18, p5

    move-object/from16 v19, p6

    move/from16 v20, p7

    move/from16 v21, v2

    move/from16 v22, v7

    move/from16 v23, v8

    invoke-virtual/range {v14 .. v23}, Lcom/android/camera/APSService;->addWaterMark([BIIILandroid/hardware/camera2/TotalCaptureResult;IZZI)[B

    move-result-object v1

    move-object v2, v1

    .line 517
    :goto_1
    iget v1, v6, Lcom/android/camera/APSProcessorItem;->mEnableLiveFilter:I

    if-ne v1, v9, :cond_6

    move-object/from16 v0, p0

    move-object v1, v2

    move/from16 v2, p3

    move-object v10, v3

    move/from16 v3, p4

    move/from16 v4, p7

    move-object/from16 v5, p6

    move-object/from16 v6, p8

    .line 518
    invoke-direct/range {v0 .. v6}, Lcom/android/camera/APSService;->proceseMeisheFilter([BIIILandroid/hardware/camera2/TotalCaptureResult;Lcom/android/camera/APSProcessorItem;)[B

    move-result-object v0

    goto :goto_2

    :cond_6
    move-object v10, v3

    move-object/from16 v1, p0

    move/from16 v3, p7

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v8, p6

    move v9, v0

    .line 520
    invoke-virtual/range {v1 .. v9}, Lcom/android/camera/APSService;->nv21ToUpscaleJpeg([BIIIIILandroid/hardware/camera2/TotalCaptureResult;I)[B

    move-result-object v0

    :goto_2
    const-string v1, "generateImage done"

    .line 523
    invoke-static {v10, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public initAlgor()V
    .locals 2

    .line 176
    iget-boolean v0, p0, Lcom/android/camera/APSService;->isAlgorInited:Z

    if-eqz v0, :cond_0

    return-void

    .line 177
    :cond_0
    new-instance v0, Lcom/android/camera/APSService$1;

    invoke-direct {v0, p0}, Lcom/android/camera/APSService$1;-><init>(Lcom/android/camera/APSService;)V

    .line 187
    new-instance p0, Ljava/lang/Thread;

    const-string v1, "APSLoadThread"

    invoke-direct {p0, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public isDoingProcess()Z
    .locals 0

    .line 345
    iget-boolean p0, p0, Lcom/android/camera/APSService;->isDoingProcess:Z

    return p0
.end method

.method public nv21ToRGB([BII)[B
    .locals 5

    .line 573
    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object p0

    .line 574
    invoke-static {p0}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/renderscript/ScriptIntrinsicYuvToRGB;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicYuvToRGB;

    move-result-object v0

    .line 577
    new-instance v1, Landroid/renderscript/Type$Builder;

    invoke-static {p0}, Landroid/renderscript/Element;->U8(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroid/renderscript/Type$Builder;-><init>(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)V

    array-length v2, p1

    invoke-virtual {v1, v2}, Landroid/renderscript/Type$Builder;->setX(I)Landroid/renderscript/Type$Builder;

    move-result-object v1

    .line 578
    invoke-virtual {v1}, Landroid/renderscript/Type$Builder;->create()Landroid/renderscript/Type;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;I)Landroid/renderscript/Allocation;

    move-result-object v1

    .line 580
    new-instance v3, Landroid/renderscript/Type$Builder;

    invoke-static {p0}, Landroid/renderscript/Element;->RGBA_8888(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Landroid/renderscript/Type$Builder;-><init>(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)V

    invoke-virtual {v3, p2}, Landroid/renderscript/Type$Builder;->setX(I)Landroid/renderscript/Type$Builder;

    move-result-object v3

    invoke-virtual {v3, p3}, Landroid/renderscript/Type$Builder;->setY(I)Landroid/renderscript/Type$Builder;

    move-result-object v3

    .line 581
    invoke-virtual {v3}, Landroid/renderscript/Type$Builder;->create()Landroid/renderscript/Type;

    move-result-object v3

    invoke-static {p0, v3, v2}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;I)Landroid/renderscript/Allocation;

    move-result-object p0

    .line 583
    invoke-virtual {v1, p1}, Landroid/renderscript/Allocation;->copyFrom([B)V

    .line 585
    invoke-virtual {v0, v1}, Landroid/renderscript/ScriptIntrinsicYuvToRGB;->setInput(Landroid/renderscript/Allocation;)V

    .line 586
    invoke-virtual {v0, p0}, Landroid/renderscript/ScriptIntrinsicYuvToRGB;->forEach(Landroid/renderscript/Allocation;)V

    .line 588
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 589
    invoke-virtual {p0, p1}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V

    .line 590
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p0

    .line 591
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 592
    invoke-virtual {p1, p0}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 593
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    .line 594
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 595
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    const-string p0, "apsservice"

    const-string p1, "[MEISHE_FILTER_CAPTURE]nv21ToRgb clear"

    .line 596
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2
.end method

.method public nv21ToUpscaleJpeg([BIIIIILandroid/hardware/camera2/TotalCaptureResult;I)[B
    .locals 6

    .line 758
    iget-object p5, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    invoke-virtual {p5}, Ljava/io/ByteArrayOutputStream;->reset()V

    if-lez p3, :cond_0

    if-lez p4, :cond_0

    .line 760
    new-instance p5, Landroid/graphics/YuvImage;

    const/16 v2, 0x11

    filled-new-array {p3, p3}, [I

    move-result-object v5

    move-object v0, p5

    move-object v1, p1

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    .line 762
    new-instance p1, Landroid/graphics/Rect;

    const/4 p6, 0x0

    invoke-direct {p1, p6, p6, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 763
    iget-object p3, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    invoke-virtual {p5, p1, p8, p3}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    .line 765
    :cond_0
    iget-object p1, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    invoke-virtual {p1}, Lcom/android/camera/APSService$BitmapOutputStream;->getArray()[B

    move-result-object p1

    .line 766
    invoke-virtual {p0, p1, p2, p7}, Lcom/android/camera/APSService;->addExifTags([BILandroid/hardware/camera2/TotalCaptureResult;)[B

    move-result-object p0

    return-object p0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "apsservice"

    const-string v0, "onBind"

    .line 165
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object p0, p0, Lcom/android/camera/APSService;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method public onCreate()V
    .locals 2

    .line 235
    new-instance v0, Lcom/android/camera/APSService$BitmapOutputStream;

    const/16 v1, 0x400

    invoke-direct {v0, p0, v1}, Lcom/android/camera/APSService$BitmapOutputStream;-><init>(Lcom/android/camera/APSService;I)V

    iput-object v0, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    .line 236
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/android/camera/APSService;->exifOut:Ljava/io/ByteArrayOutputStream;

    return-void
.end method

.method public onDestroy()V
    .locals 4

    const-string v0, "service onDestory"

    const-string v1, "apsservice"

    .line 214
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, p0, Lcom/android/camera/APSService;->mAPSProcessRunnable:Lcom/android/camera/APSService$APSProcessRunnable;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 217
    invoke-virtual {v0, v2}, Lcom/android/camera/APSService$APSProcessRunnable;->destroy(Z)V

    .line 221
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/APSService;->jpegOut:Lcom/android/camera/APSService$BitmapOutputStream;

    if-eqz v0, :cond_1

    .line 222
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 224
    :cond_1
    iget-object v0, p0, Lcom/android/camera/APSService;->exifOut:Ljava/io/ByteArrayOutputStream;

    if-eqz v0, :cond_2

    .line 225
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v3, "Could not write EXIF"

    .line 228
    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 230
    :cond_2
    :goto_0
    invoke-virtual {p0, v2}, Landroid/app/Service;->stopForeground(Z)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 5

    const-string p1, "onStartCommand"

    const-string p2, "apsservice"

    .line 192
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "notification"

    .line 194
    invoke-virtual {p0, p1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 195
    new-instance p3, Landroid/app/NotificationChannel;

    const-string v0, "camera_notification_channel"

    const-string v1, "Camera"

    const/4 v2, 0x2

    invoke-direct {p3, v0, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v1, 0x0

    .line 199
    invoke-virtual {p3, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 200
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1, p3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 202
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const-wide/16 v3, 0x0

    .line 203
    iput-wide v3, p1, Landroid/app/Notification;->when:J

    .line 204
    iget p3, p1, Landroid/app/Notification;->flags:I

    or-int/2addr p3, v2

    iput p3, p1, Landroid/app/Notification;->flags:I

    const-string p3, "<showNotificatoin> startForeground"

    .line 205
    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x1

    const/high16 p3, 0x40000000    # 2.0f

    .line 207
    invoke-virtual {p0, p2, p1, p3}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    return v1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 0

    const-string p0, "apsservice"

    const-string p1, "onUnBind"

    .line 171
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setAPPBinded(Z)V
    .locals 0

    .line 353
    iput-boolean p1, p0, Lcom/android/camera/APSService;->isAPPBinded:Z

    return-void
.end method

.method public setDoingProcess(Z)V
    .locals 0

    .line 349
    iput-boolean p1, p0, Lcom/android/camera/APSService;->isDoingProcess:Z

    return-void
.end method

.method public setModule(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 489
    iput-object p1, p0, Lcom/android/camera/APSService;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-void
.end method
