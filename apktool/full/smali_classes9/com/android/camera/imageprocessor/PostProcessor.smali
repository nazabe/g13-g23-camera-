.class public Lcom/android/camera/imageprocessor/PostProcessor;
.super Ljava/lang/Object;
.source "PostProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;,
        Lcom/android/camera/imageprocessor/PostProcessor$STATUS;,
        Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;,
        Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;,
        Lcom/android/camera/imageprocessor/PostProcessor$BitmapOutputStream;,
        Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;
    }
.end annotation


# static fields
.field private static DEBUG_DUMP_FILTER_IMG:Z = false

.field private static DEBUG_ZSL:Z = false

.field public static final FILTER_BESTPICTURE:I = 0x5

.field public static final FILTER_BLURBUSTER:I = 0x7

.field public static final FILTER_CHROMAFLASH:I = 0x6

.field public static final FILTER_DEEPZOOM:I = 0x8

.field public static final FILTER_MAX:I = 0x9

.field public static final FILTER_NONE:I = 0x0

.field public static final FILTER_OPTIZOOM:I = 0x1

.field public static final FILTER_SHARPSHOOTER:I = 0x2

.field public static final FILTER_STILLMORE:I = 0x4

.field public static final FILTER_UBIFOCUS:I = 0x3

.field private static final MAX_REQUIRED_IMAGE_NUM:I = 0xb

.field private static final TAG:Ljava/lang/String; = "CAM_PostProcessor"


# instance fields
.field private lock:Ljava/lang/Object;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mCameraDevice:Landroid/hardware/camera2/CameraDevice;

.field mCaptureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

.field private mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field private mController:Lcom/android/camera/CaptureModule;

.field private mCurrentNumImage:I

.field private mDefaultResultImage:Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;

.field private mFallOffImages:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;",
            ">;"
        }
    .end annotation
.end field

.field private mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

.field private mFilterIndex:I

.field private mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mHeight:I

.field private mImageHandlerTask:Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;

.field private mImageReader:Landroid/media/ImageReader;

.field private mImageWriter:Landroid/media/ImageWriter;

.field private mImages:[Landroid/media/Image;

.field private mIsDeepPortrait:Z

.field private mIsZSLFallOff:Z

.field private mLatestResultForLongShot:Landroid/hardware/camera2/TotalCaptureResult;

.field public mMaxRequiredImageNum:I

.field private mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

.field private mOrientation:I

.field private mPendingContinuousRequestCount:I

.field private mSaveRaw:Z

.field private mSavingHander:Landroid/os/Handler;

.field private mSavingHandlerThread:Landroid/os/HandlerThread;

.field private mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

.field private mStride:I

.field private mTotalCaptureResultList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/hardware/camera2/TotalCaptureResult;",
            ">;"
        }
    .end annotation
.end field

.field private mUseZSL:Z

.field private mWatchdog:Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

.field private mWidth:I

.field private mZSLFallOffResult:Landroid/hardware/camera2/TotalCaptureResult;

.field private mZSLHandler:Landroid/os/Handler;

.field private mZSLHandlerThread:Landroid/os/HandlerThread;

.field private mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

.field private mZSLReprocessImageReader:Landroid/media/ImageReader;

.field processedImageAvailableListener:Landroid/media/ImageReader$OnImageAvailableListener;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 126
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Debug()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 127
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Debug()I

    move-result v0

    const/16 v2, 0x64

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    sput-boolean v0, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_DUMP_FILTER_IMG:Z

    .line 128
    sput-boolean v1, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    :try_start_0
    const-string v0, "jni_vision_cam_imageutil"

    .line 1217
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CaptureModule;)V
    .locals 2

    .line 645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 108
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCurrentNumImage:I

    .line 117
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    .line 122
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mOrientation:I

    const/4 v1, 0x1

    .line 135
    iput-boolean v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    .line 136
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSaveRaw:Z

    .line 142
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    const/4 v1, 0x0

    .line 143
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLFallOffResult:Landroid/hardware/camera2/TotalCaptureResult;

    .line 144
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mIsZSLFallOff:Z

    .line 145
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mLatestResultForLongShot:Landroid/hardware/camera2/TotalCaptureResult;

    .line 146
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    .line 147
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    const/4 v1, 0x2

    .line 148
    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mMaxRequiredImageNum:I

    .line 149
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mIsDeepPortrait:Z

    .line 391
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$1;

    invoke-direct {v0, p0}, Lcom/android/camera/imageprocessor/PostProcessor$1;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCaptureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 643
    sget-object v0, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->DEINIT:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    .line 1132
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$8;

    invoke-direct {v0, p0}, Lcom/android/camera/imageprocessor/PostProcessor$8;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->processedImageAvailableListener:Landroid/media/ImageReader$OnImageAvailableListener;

    .line 646
    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    .line 647
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mActivity:Lcom/android/camera/CameraActivity;

    .line 648
    new-instance p1, Lcom/android/camera/CaptureModule$NamedImages;

    invoke-direct {p1}, Lcom/android/camera/CaptureModule$NamedImages;-><init>()V

    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/imageprocessor/PostProcessor;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/imageprocessor/PostProcessor;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->clearFallOffImage()V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/os/Handler;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->onImageToProcess(Landroid/media/Image;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/ZSLQueue;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/android/camera/imageprocessor/PostProcessor;)Ljava/util/LinkedList;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/filter/ImageFilter;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/android/camera/imageprocessor/PostProcessor;)Ljava/lang/Object;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/android/camera/imageprocessor/PostProcessor;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWidth:I

    return p0
.end method

.method static synthetic access$1800(Lcom/android/camera/imageprocessor/PostProcessor;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHeight:I

    return p0
.end method

.method static synthetic access$1900(Lcom/android/camera/imageprocessor/PostProcessor;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStride:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/imageprocessor/PostProcessor;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    return p0
.end method

.method static synthetic access$2000(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/PostProcessor$STATUS;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$STATUS;)Lcom/android/camera/imageprocessor/PostProcessor$STATUS;
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mDefaultResultImage:Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;

    return-object p0
.end method

.method static synthetic access$2102(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;)Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mDefaultResultImage:Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/android/camera/imageprocessor/PostProcessor;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mOrientation:I

    return p0
.end method

.method static synthetic access$2300(Lcom/android/camera/imageprocessor/PostProcessor;[BIIIZ)I
    .locals 0

    .line 90
    invoke-direct/range {p0 .. p5}, Lcom/android/camera/imageprocessor/PostProcessor;->nativeFlipNV21([BIIIZ)I

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Lcom/android/camera/imageprocessor/PostProcessor;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->clear()V

    return-void
.end method

.method static synthetic access$2500(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWatchdog:Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$2700()Z
    .locals 1

    .line 90
    sget-boolean v0, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    return v0
.end method

.method static synthetic access$2800(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule$NamedImages;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/os/Handler;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHander:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/imageprocessor/PostProcessor;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSaveRaw:Z

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/imageprocessor/PostProcessor;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mIsZSLFallOff:Z

    return p0
.end method

.method static synthetic access$402(Lcom/android/camera/imageprocessor/PostProcessor;Z)Z
    .locals 0

    .line 90
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mIsZSLFallOff:Z

    return p1
.end method

.method static synthetic access$500(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/hardware/camera2/TotalCaptureResult;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLFallOffResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-object p0
.end method

.method static synthetic access$502(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLFallOffResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-object p1
.end method

.method static synthetic access$600(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->addFallOffImage(Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/camera/imageprocessor/PostProcessor;J)Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/android/camera/imageprocessor/PostProcessor;->findFallOffImage(J)Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/android/camera/imageprocessor/PostProcessor;->reprocessImage(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->onRawImageToProcess(Landroid/media/Image;)V

    return-void
.end method

.method public static addExifTags([BILandroid/hardware/camera2/TotalCaptureResult;)[B
    .locals 6

    .line 997
    new-instance v0, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v0}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    .line 998
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifInterface;->addMakeAndModelTag()Z

    .line 999
    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addOrientationTag(I)Z

    .line 1000
    sget p1, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1001
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v3

    .line 1000
    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    if-eqz p2, :cond_6

    .line 1003
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1004
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addFlashTag(Z)V

    .line 1006
    :cond_1
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    const-wide/16 v1, 0x64

    const/high16 v3, 0x42c80000    # 100.0f

    if-eqz p1, :cond_2

    .line 1007
    new-instance p1, Lcom/android/camera/exif/Rational;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    mul-float/2addr v4, v3

    float-to-int v4, v4

    int-to-long v4, v4

    invoke-direct {p1, v4, v5, v1, v2}, Lcom/android/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addFocalLength(Lcom/android/camera/exif/Rational;)V

    .line 1009
    :cond_2
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1010
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addWhiteBalanceMode(I)V

    .line 1012
    :cond_3
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1013
    new-instance p1, Lcom/android/camera/exif/Rational;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    mul-float/2addr v4, v3

    float-to-int v3, v4

    int-to-long v3, v3

    invoke-direct {p1, v3, v4, v1, v2}, Lcom/android/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addAperture(Lcom/android/camera/exif/Rational;)V

    .line 1015
    :cond_4
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1016
    new-instance p1, Lcom/android/camera/exif/Rational;

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/android/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addExposureTime(Lcom/android/camera/exif/Rational;)V

    .line 1018
    :cond_5
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1019
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->addISO(I)V

    .line 1022
    :cond_6
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1024
    :try_start_0
    invoke-virtual {v0, p0, p1}, Lcom/android/camera/exif/ExifInterface;->writeExif([BLjava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p2, "CAM_PostProcessor"

    const-string v0, "Could not write EXIF"

    .line 1026
    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1028
    :goto_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private addFallOffImage(Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;)V
    .locals 2

    .line 232
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 233
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_1

    .line 234
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    .line 236
    :try_start_0
    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 237
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 239
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 243
    :catch_0
    :cond_0
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method private addImage(Landroid/media/Image;)V
    .locals 3

    .line 922
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    if-eqz v0, :cond_4

    iget-boolean v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->isRunning:Z

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 927
    :cond_0
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWidth:I

    .line 928
    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHeight:I

    .line 929
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addImage mWidth:mHeight = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_PostProcessor"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v1

    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStride:I

    .line 931
    sget-object v1, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->INIT:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    .line 932
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    new-instance v2, Lcom/android/camera/imageprocessor/PostProcessor$5;

    invoke-direct {v2, p0, v0}, Lcom/android/camera/imageprocessor/PostProcessor$5;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 948
    sget-object v1, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->BUSY:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    .line 949
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWatchdog:Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    if-eqz v1, :cond_1

    .line 950
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->startMonitor()V

    .line 952
    :cond_1
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/camera/util/CameraUtil;->getJpegRotation(II)I

    move-result v1

    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mOrientation:I

    .line 965
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    if-eqz v1, :cond_2

    iget v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCurrentNumImage:I

    invoke-interface {v1}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->getNumRequiredImage()I

    move-result v1

    if-lt v2, v1, :cond_2

    return-void

    .line 968
    :cond_2
    iget v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCurrentNumImage:I

    add-int/lit8 v1, v1, 0x1

    .line 969
    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCurrentNumImage:I

    .line 970
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    if-nez v1, :cond_3

    return-void

    .line 973
    :cond_3
    new-instance v2, Lcom/android/camera/imageprocessor/PostProcessor$6;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/camera/imageprocessor/PostProcessor$6;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;Landroid/media/Image;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_0
    return-void
.end method

.method private clear()V
    .locals 1

    const/4 v0, 0x0

    .line 1032
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCurrentNumImage:I

    return-void
.end method

.method private clearFallOffImage()V
    .locals 3

    .line 204
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    .line 206
    :try_start_0
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/Image;->close()V

    .line 207
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 209
    invoke-virtual {v1}, Landroid/media/Image;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 214
    :cond_1
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method private findFallOffImage(J)Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;
    .locals 4

    .line 219
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    .line 220
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-nez v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    .line 226
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFallOffImages:Ljava/util/LinkedList;

    invoke-virtual {p0, v1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    :cond_2
    return-object v1
.end method

.method private isReadyToProcess()Z
    .locals 3

    .line 910
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 911
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 912
    monitor-exit v0

    return v2

    .line 914
    :cond_0
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCurrentNumImage:I

    invoke-interface {v1}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->getNumRequiredImage()I

    move-result v1

    if-lt p0, v1, :cond_1

    .line 915
    monitor-exit v0

    return v2

    .line 917
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private native nativeFlipNV21([BIIIZ)I
.end method

.method private native nativeNV21Split([BLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIII)I
.end method

.method private native nativeResizeImage([B[BIIIII)I
.end method

.method private onImageToProcess(Landroid/media/Image;)V
    .locals 7

    const-string v0, "CAM_PostProcessor"

    const-string v1, "onImageToProcess"

    .line 614
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->addImage(Landroid/media/Image;)V

    .line 616
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->isReadyToProcess()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 617
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    .line 618
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 619
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 620
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 621
    :cond_0
    iget-object v0, p1, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    :goto_0
    move-object v2, v0

    if-nez p1, :cond_1

    const-wide/16 v0, -0x1

    goto :goto_1

    .line 622
    :cond_1
    iget-wide v0, p1, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_1
    move-wide v3, v0

    .line 623
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getMediaSavedListener()Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v5

    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/camera/imageprocessor/PostProcessor;->processImage(Ljava/lang/String;JLcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    :cond_2
    return-void
.end method

.method private onRawImageToProcess(Landroid/media/Image;)V
    .locals 3

    .line 628
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 629
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    .line 630
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 631
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 632
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    invoke-virtual {p1, v1, v2}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 633
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 634
    :cond_0
    iget-object p1, p1, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    .line 635
    :goto_0
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object p0

    const-string v1, "raw"

    invoke-virtual {p0, v0, p1, v1}, Lcom/android/camera/MediaSaveService;->addRawImage([BLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private processImage(Ljava/lang/String;JLcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 10

    .line 1038
    iget-object v8, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    if-eqz v8, :cond_1

    iget-boolean v0, v8, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->isRunning:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    sget-object v1, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->BUSY:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1042
    :cond_0
    new-instance v9, Lcom/android/camera/imageprocessor/PostProcessor$7;

    move-object v0, v9

    move-object v1, p0

    move-object v2, v8

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/camera/imageprocessor/PostProcessor$7;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;Ljava/lang/String;JLcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private reprocessImage(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 10

    .line 525
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isLongShotActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 526
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 528
    :cond_0
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 529
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageReader:Landroid/media/ImageReader;

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 534
    :cond_1
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    if-nez v1, :cond_2

    .line 535
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    .line 536
    monitor-exit v0

    return-void

    .line 538
    :cond_2
    sget-boolean v1, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    if-eqz v1, :cond_3

    const-string v1, "CAM_PostProcessor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reprocess Image request "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 541
    :cond_3
    :try_start_1
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v1, p2}, Landroid/hardware/camera2/CameraDevice;->createReprocessCaptureRequest(Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p2

    .line 542
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    .line 543
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result v3

    invoke-static {v2, v3}, Lcom/android/camera/util/CameraUtil;->getJpegRotation(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 542
    invoke-virtual {p2, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 544
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_THUMBNAIL_SIZE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getThumbSize()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 545
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_THUMBNAIL_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v2, 0x50

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 546
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_ABERRATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x2

    .line 547
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 546
    invoke-virtual {p2, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 548
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 549
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 548
    invoke-virtual {p2, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 550
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 551
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 550
    invoke-virtual {p2, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 552
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/android/camera/util/VendorTagUtil;->setCdsMode(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Integer;)V

    const/4 v1, 0x1

    .line 553
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/android/camera/util/VendorTagUtil;->setJpegCropEnable(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/Byte;)V

    .line 554
    invoke-virtual {p1}, Landroid/media/Image;->getCropRect()Landroid/graphics/Rect;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    .line 556
    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 557
    :cond_4
    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v6

    invoke-direct {v3, v4, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 560
    :cond_5
    iget-object v5, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    invoke-virtual {v5}, Landroid/media/ImageReader;->getWidth()I

    move-result v5

    .line 561
    iget-object v6, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    invoke-virtual {v6}, Landroid/media/ImageReader;->getHeight()I

    move-result v6

    const-string v7, "CAM_PostProcessor"

    .line 562
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "reprocessImage targetWidth x targetHeight = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " x "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    int-to-float v7, v5

    int-to-float v8, v6

    div-float/2addr v7, v8

    .line 564
    invoke-static {v3, v7}, Lcom/android/camera/util/CameraUtil;->getFinalCropRect(Landroid/graphics/Rect;F)Landroid/graphics/Rect;

    move-result-object v3

    const/4 v7, 0x4

    new-array v7, v7, [I

    .line 566
    iget v8, v3, Landroid/graphics/Rect;->left:I

    aput v8, v7, v4

    iget v8, v3, Landroid/graphics/Rect;->top:I

    aput v8, v7, v1

    .line 567
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v1

    aput v1, v7, v2

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/4 v2, 0x3

    aput v1, v7, v2

    .line 566
    invoke-static {p2, v7}, Lcom/android/camera/util/VendorTagUtil;->setJpegCropRect(Landroid/hardware/camera2/CaptureRequest$Builder;[I)V

    .line 568
    filled-new-array {v4, v4, v5, v6}, [I

    move-result-object v1

    invoke-static {p2, v1}, Lcom/android/camera/util/VendorTagUtil;->setJpegRoiRect(Landroid/hardware/camera2/CaptureRequest$Builder;[I)V

    .line 571
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getLocationManager()Lcom/android/camera/LocationManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 573
    new-instance v2, Landroid/location/Location;

    invoke-direct {v2, v1}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    const-string v1, "CAM_PostProcessor"

    const-string v3, "sendReprocessRequest gps: "

    .line 574
    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Landroid/location/Location;->setTime(J)V

    .line 577
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_GPS_LOCATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p2, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 580
    :cond_6
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 582
    :try_start_2
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageWriter:Landroid/media/ImageWriter;

    invoke-virtual {v1, p1}, Landroid/media/ImageWriter;->queueInputImage(Landroid/media/Image;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_3
    const-string p1, "CAM_PostProcessor"

    const-string v1, "Queueing more than it can have"

    .line 584
    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    :goto_0
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p2

    new-instance v1, Lcom/android/camera/imageprocessor/PostProcessor$2;

    invoke-direct {v1, p0}, Lcom/android/camera/imageprocessor/PostProcessor$2;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;)V

    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    invoke-virtual {p1, p2, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_3
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 610
    :catch_1
    :try_start_4
    monitor-exit v0

    return-void

    :cond_7
    :goto_1
    const-string p0, "CAM_PostProcessor"

    const-string p2, "Reprocess request is called even before taking picture"

    .line 530
    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    .line 532
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 610
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private startBackgroundThread()V
    .locals 2

    .line 767
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "PostProcessorThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandlerThread:Landroid/os/HandlerThread;

    .line 768
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 769
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    .line 771
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ZSLHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandlerThread:Landroid/os/HandlerThread;

    .line 772
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 773
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandler:Landroid/os/Handler;

    .line 775
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SavingHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHandlerThread:Landroid/os/HandlerThread;

    .line 776
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 777
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHander:Landroid/os/Handler;

    .line 779
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    invoke-direct {v0, p0}, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWatchdog:Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    .line 780
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private stopBackgroundThread()V
    .locals 3

    .line 837
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandlerThread:Landroid/os/HandlerThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 838
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 840
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 843
    :catch_0
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandlerThread:Landroid/os/HandlerThread;

    .line 844
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    .line 846
    :cond_0
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 847
    :try_start_1
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandlerThread:Landroid/os/HandlerThread;

    if-eqz v2, :cond_1

    .line 848
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 850
    :try_start_2
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 853
    :catch_1
    :try_start_3
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandlerThread:Landroid/os/HandlerThread;

    .line 854
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLHandler:Landroid/os/Handler;

    .line 856
    :cond_1
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHandlerThread:Landroid/os/HandlerThread;

    if-eqz v2, :cond_2

    .line 857
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 859
    :try_start_4
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 862
    :catch_2
    :try_start_5
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHandlerThread:Landroid/os/HandlerThread;

    .line 863
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSavingHander:Landroid/os/Handler;

    .line 865
    :cond_2
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWatchdog:Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    if-eqz v2, :cond_3

    .line 866
    invoke-virtual {v2}, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->kill()V

    .line 867
    iput-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mWatchdog:Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    .line 869
    :cond_3
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->clear()V

    .line 870
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method


# virtual methods
.method public getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .locals 0

    .line 432
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCaptureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    return-object p0
.end method

.method public getFilterIndex()I
    .locals 0

    .line 736
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilterIndex:I

    return p0
.end method

.method public getImageHandler()Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageHandlerTask:Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;

    return-object p0
.end method

.method public getJpegQualityValue()I
    .locals 1

    .line 1195
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_jpegquality_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1196
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1197
    invoke-static {p0}, Lcom/android/camera/CaptureModule;->getQualityNumber(Ljava/lang/String;)I

    :cond_0
    const/16 p0, 0x37

    return p0
.end method

.method public getMaxRequiredImageNum()I
    .locals 0

    .line 152
    iget p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mMaxRequiredImageNum:I

    return p0
.end method

.method public getZSLReprocessImageReader()Landroid/media/ImageReader;
    .locals 0

    .line 165
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    return-object p0
.end method

.method public isFilterOn()Z
    .locals 0

    .line 688
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isItBusy()Z
    .locals 1

    .line 652
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    sget-object v0, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->BUSY:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isManualMode()Z
    .locals 0

    .line 668
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    invoke-interface {p0}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->isManualMode()Z

    move-result p0

    return p0
.end method

.method public isSelfieMirrorOn()Z
    .locals 1

    .line 695
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 696
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_selfiemirror_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 697
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "on"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isZSLEnabled()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public manualCapture(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession;Landroid/os/Handler;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 673
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    new-instance v1, Lcom/android/camera/imageprocessor/PostProcessor$3;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/camera/imageprocessor/PostProcessor$3;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public nv21ToJpeg(Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;ILandroid/hardware/camera2/TotalCaptureResult;)[B
    .locals 8

    .line 1180
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$BitmapOutputStream;

    const/16 v1, 0x400

    invoke-direct {v0, p0, v1}, Lcom/android/camera/imageprocessor/PostProcessor$BitmapOutputStream;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;I)V

    .line 1181
    new-instance v1, Landroid/graphics/YuvImage;

    iget-object v3, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->mData:[B

    const/16 v4, 0x11

    iget v5, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->width:I

    iget v6, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->height:I

    iget v2, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->stride:I

    filled-new-array {v2, v2}, [I

    move-result-object v7

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    .line 1183
    invoke-virtual {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->isSelfieMirrorOn()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isBackCamera()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1184
    iget v2, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->height:I

    iget-object v3, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    add-int/2addr v4, v3

    sub-int/2addr v2, v4

    .line 1185
    new-instance v3, Landroid/graphics/Rect;

    iget-object v4, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v6, v4, Landroid/graphics/Rect;->right:I

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    add-int/2addr v4, v2

    invoke-direct {v3, v5, v2, v6, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v3, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    .line 1187
    :cond_0
    iget-object p1, p1, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->getJpegQualityValue()I

    move-result p0

    invoke-virtual {v1, p1, p0, v0}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    .line 1188
    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/PostProcessor$BitmapOutputStream;->getArray()[B

    move-result-object p0

    .line 1189
    invoke-static {p0, p2, p3}, Lcom/android/camera/imageprocessor/PostProcessor;->addExifTags([BILandroid/hardware/camera2/TotalCaptureResult;)[B

    move-result-object p0

    return-object p0
.end method

.method public onClose()V
    .locals 3

    .line 740
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 741
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    if-eqz v1, :cond_0

    .line 742
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->setInActive()V

    .line 744
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 745
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->stopBackgroundThread()V

    const/4 v0, 0x0

    .line 747
    invoke-virtual {p0, v0}, Lcom/android/camera/imageprocessor/PostProcessor;->setFilter(I)Z

    .line 748
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 749
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue;->onClose()V

    .line 750
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

    .line 752
    :cond_1
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageWriter:Landroid/media/ImageWriter;

    if-eqz v1, :cond_2

    .line 753
    invoke-virtual {v1}, Landroid/media/ImageWriter;->close()V

    .line 754
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageWriter:Landroid/media/ImageWriter;

    .line 756
    :cond_2
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    if-eqz v1, :cond_3

    .line 757
    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 758
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    .line 760
    :cond_3
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 761
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 762
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageReader:Landroid/media/ImageReader;

    .line 763
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    return-void

    :catchall_0
    move-exception p0

    .line 744
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onContinuousZSLImage(Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;Z)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    .line 501
    iget-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mLatestResultForLongShot:Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz p2, :cond_1

    .line 502
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object p2

    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mLatestResultForLongShot:Landroid/hardware/camera2/TotalCaptureResult;

    invoke-direct {p0, p2, v1}, Lcom/android/camera/imageprocessor/PostProcessor;->reprocessImage(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 503
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 504
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->onRawImageToProcess(Landroid/media/Image;)V

    .line 506
    :cond_0
    iget p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0

    .line 510
    :cond_2
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v1

    invoke-direct {p0, p2, v1}, Lcom/android/camera/imageprocessor/PostProcessor;->reprocessImage(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 511
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 512
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->onRawImageToProcess(Landroid/media/Image;)V

    :cond_3
    return v0
.end method

.method public onImageReaderReady(Landroid/media/ImageReader;Landroid/util/Size;Landroid/util/Size;)V
    .locals 1

    .line 444
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageReader:Landroid/media/ImageReader;

    .line 445
    iget-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    if-eqz p1, :cond_0

    .line 446
    invoke-virtual {p3}, Landroid/util/Size;->getWidth()I

    move-result p1

    invoke-virtual {p3}, Landroid/util/Size;->getHeight()I

    move-result p2

    const/16 p3, 0x100

    iget v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mMaxRequiredImageNum:I

    invoke-static {p1, p2, p3, v0}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLReprocessImageReader:Landroid/media/ImageReader;

    .line 447
    iget-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->processedImageAvailableListener:Landroid/media/ImageReader$OnImageAvailableListener;

    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mHandler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    invoke-virtual {p1, p2, p0}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    :cond_0
    return-void
.end method

.method public onMetaAvailable(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 1

    .line 385
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

    if-eqz v0, :cond_0

    .line 386
    invoke-virtual {v0, p1}, Lcom/android/camera/imageprocessor/ZSLQueue;->add(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 388
    :cond_0
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mLatestResultForLongShot:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method

.method public onOpen(ZZZZZZZ)V
    .locals 1

    .line 706
    new-instance v0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;

    invoke-direct {v0, p0}, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;)V

    iput-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageHandlerTask:Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;

    .line 707
    iput-boolean p5, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSaveRaw:Z

    .line 708
    iput-boolean p7, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mIsDeepPortrait:Z

    const/4 p5, 0x0

    if-nez p1, :cond_1

    if-nez p2, :cond_1

    if-nez p3, :cond_1

    if-nez p4, :cond_1

    .line 710
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCameraZSLDisabled()Z

    move-result p1

    if-nez p1, :cond_1

    .line 711
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isZSLInAppEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    if-nez p6, :cond_1

    if-eqz p7, :cond_0

    goto :goto_0

    .line 721
    :cond_0
    iput-boolean p5, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    goto :goto_1

    .line 719
    :cond_1
    :goto_0
    iput-boolean p5, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    .line 724
    :goto_1
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->startBackgroundThread()V

    .line 725
    iget-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    if-eqz p1, :cond_2

    .line 726
    new-instance p1, Lcom/android/camera/imageprocessor/ZSLQueue;

    iget-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-direct {p1, p2}, Lcom/android/camera/imageprocessor/ZSLQueue;-><init>(Lcom/android/camera/CaptureModule;)V

    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

    :cond_2
    const/16 p1, 0xb

    .line 728
    iput p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mMaxRequiredImageNum:I

    .line 729
    iget-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->isLongShotSettingEnabled()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 730
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getLongshotShotLimit()I

    move-result p2

    add-int/lit8 p2, p2, 0x2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mMaxRequiredImageNum:I

    .line 732
    :cond_3
    iput p5, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    return-void
.end method

.method public onSessionConfigured(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    .line 436
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 437
    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 438
    iget-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mUseZSL:Z

    if-eqz p1, :cond_0

    .line 439
    invoke-virtual {p2}, Landroid/hardware/camera2/CameraCaptureSession;->getInputSurface()Landroid/view/Surface;

    move-result-object p1

    iget p2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mMaxRequiredImageNum:I

    invoke-static {p1, p2}, Landroid/media/ImageWriter;->newInstance(Landroid/view/Surface;I)Landroid/media/ImageWriter;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageWriter:Landroid/media/ImageWriter;

    :cond_0
    return-void
.end method

.method public onStartCapturing()V
    .locals 0

    .line 161
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method public setFilter(I)Z
    .locals 3

    const/4 v0, 0x0

    if-ltz p1, :cond_5

    const/16 v1, 0x9

    if-lt p1, v1, :cond_0

    goto :goto_1

    .line 878
    :cond_0
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 879
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    if-eqz v2, :cond_1

    .line 880
    invoke-interface {v2}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->deinit()V

    .line 882
    :cond_1
    sget-object v2, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->DEINIT:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mStatus:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    goto :goto_0

    .line 885
    :cond_2
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    .line 888
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 890
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->isSupported()Z

    move-result v1

    if-nez v1, :cond_3

    .line 891
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    invoke-interface {v1}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->getStringName()Ljava/lang/String;

    .line 892
    iput-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    .line 893
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/imageprocessor/PostProcessor$4;

    invoke-direct {v2, p0}, Lcom/android/camera/imageprocessor/PostProcessor$4;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 900
    :cond_3
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    if-nez v1, :cond_4

    .line 901
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilterIndex:I

    return v0

    .line 904
    :cond_4
    iput p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilterIndex:I

    .line 905
    invoke-interface {v1}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->getNumRequiredImage()I

    move-result p1

    new-array p1, p1, [Landroid/media/Image;

    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImages:[Landroid/media/Image;

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 888
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_5
    :goto_1
    const-string p0, "CAM_PostProcessor"

    const-string p1, "Invalid scene filter ID"

    .line 875
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public setRawImageReader(Landroid/media/ImageReader;)V
    .locals 0

    .line 381
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mImageHandlerTask:Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;

    invoke-virtual {p0, p1}, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->setRawImageReader(Landroid/media/ImageReader;)V

    return-void
.end method

.method public setRequiredImages(Landroid/hardware/camera2/CaptureRequest$Builder;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            ")",
            "Ljava/util/List<",
            "Landroid/hardware/camera2/CaptureRequest;",
            ">;"
        }
    .end annotation

    .line 658
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mFilter:Lcom/android/camera/imageprocessor/filter/ImageFilter;

    if-nez p0, :cond_0

    .line 659
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 660
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 663
    :cond_0
    invoke-interface {p0, p1}, Lcom/android/camera/imageprocessor/filter/ImageFilter;->setRequiredImages(Landroid/hardware/camera2/CaptureRequest$Builder;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public stopLongShot()V
    .locals 1

    const/4 v0, 0x0

    .line 521
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    return-void
.end method

.method public takeZSLPicture()Z
    .locals 4

    .line 458
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setJpegImageData([B)V

    .line 459
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mZSLQueue:Lcom/android/camera/imageprocessor/ZSLQueue;

    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/ZSLQueue;->tryToGetMatchingItem()Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    move-result-object v0

    .line 461
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getPreviewCaptureResult()Landroid/hardware/camera2/CaptureResult;

    move-result-object v2

    const-string v3, "CAM_PostProcessor"

    if-nez v2, :cond_2

    .line 464
    sget-boolean v2, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    if-eqz v2, :cond_0

    const-string v2, "Flash required image"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz v0, :cond_1

    .line 466
    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeImage()V

    :cond_1
    move-object v0, v1

    .line 469
    :cond_2
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isSelfieFlash()Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz v0, :cond_3

    .line 471
    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeImage()V

    :cond_3
    move-object v0, v1

    .line 474
    :cond_4
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isLongShotActive()Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v0, :cond_6

    .line 476
    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->closeImage()V

    goto :goto_0

    :cond_5
    move-object v1, v0

    :cond_6
    :goto_0
    const/4 v0, 0x1

    if-eqz v1, :cond_9

    .line 480
    sget-boolean v2, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    if-eqz v2, :cond_7

    const-string v2, "Got the item from the queue"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    :cond_7
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getMetadata()Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/android/camera/imageprocessor/PostProcessor;->reprocessImage(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 482
    iget-boolean v2, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mSaveRaw:Z

    if-eqz v2, :cond_8

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 483
    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/camera/imageprocessor/PostProcessor;->onRawImageToProcess(Landroid/media/Image;)V

    :cond_8
    return v0

    .line 487
    :cond_9
    sget-boolean v1, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    if-eqz v1, :cond_a

    const-string v1, "No good item in queue, register the request for the future"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    :cond_a
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mController:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isLongShotActive()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 489
    sget-boolean v1, Lcom/android/camera/imageprocessor/PostProcessor;->DEBUG_ZSL:Z

    if-eqz v1, :cond_b

    const-string v1, "Long shot active in ZSL"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    :cond_b
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getLongshotShotLimit()I

    move-result v1

    iput v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mPendingContinuousRequestCount:I

    return v0

    .line 493
    :cond_c
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mIsZSLFallOff:Z

    const/4 p0, 0x0

    return p0
.end method

.method public waitForMetaData(I)Landroid/hardware/camera2/TotalCaptureResult;
    .locals 3

    const/16 v0, 0xa

    :goto_0
    if-lez v0, :cond_1

    .line 1097
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-le v1, p1, :cond_0

    .line 1098
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/TotalCaptureResult;

    return-object p0

    :cond_0
    const-wide/16 v1, 0xa

    .line 1101
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1106
    :cond_1
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 1109
    :cond_2
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor;->mTotalCaptureResultList:Ljava/util/LinkedList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/TotalCaptureResult;

    return-object p0
.end method
