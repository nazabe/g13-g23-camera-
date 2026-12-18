.class public Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;
.super Ljava/lang/Object;
.source "ClearSightImageProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;,
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;,
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;,
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;,
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;,
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;,
        Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ReprocessableImage;
    }
.end annotation


# static fields
.field private static final CAM_TYPE_BAYER:I = 0x0

.field private static final CAM_TYPE_MONO:I = 0x1

.field private static final DEFAULT_CS_TIMEOUT_MS:I = 0x12c

.field private static final DEFAULT_IMAGES_TO_BURST:I = 0x4

.field private static final DEFAULT_TIMESTAMP_THRESHOLD_MS:J = 0xaL

.field private static final MIN_MONO_AREA:J = 0x1cfde0L

.field private static final MONO_SIZES:[Landroid/util/Size;

.field private static final MSG_CALIBRATION_DATA:I = 0x7

.field private static final MSG_END_CAPTURE:I = 0x6

.field private static final MSG_NEW_CAPTURE_FAIL:I = 0x3

.field private static final MSG_NEW_CAPTURE_RESULT:I = 0x2

.field private static final MSG_NEW_DEPTH:I = 0x9

.field private static final MSG_NEW_IMG:I = 0x1

.field private static final MSG_NEW_LENS_FOCUS_DISTANCE_BAYER:I = 0x8

.field private static final MSG_NEW_REPROC_FAIL:I = 0x5

.field private static final MSG_NEW_REPROC_RESULT:I = 0x4

.field private static final MSG_START_CAPTURE:I = 0x0

.field private static final NUM_CAM:I = 0x2

.field private static OTP_CALIB_BLOB:Landroid/hardware/camera2/CameraCharacteristics$Key; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CameraCharacteristics$Key<",
            "[B>;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "ClearSightImageProcessor"

.field private static mInstance:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;


# instance fields
.field private SCALE_CROP_ROTATION_REPROCESS_BLOB:Landroid/hardware/camera2/CaptureResult$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureResult$Key<",
            "[B>;"
        }
    .end annotation
.end field

.field private mCallback:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

.field private mCaptureSessions:[Landroid/hardware/camera2/CameraCaptureSession;

.field private mClearsightProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;

.field private mClearsightProcessThread:Landroid/os/HandlerThread;

.field private mClearsightRegisterHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;

.field private mClearsightRegisterThread:Landroid/os/HandlerThread;

.field private mCsTimeout:I

.field private mDepthProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;

.field private mDepthProcessThread:Landroid/os/HandlerThread;

.field private mDumpDepth:Z

.field private mDumpImages:Z

.field private mDumpYUV:Z

.field private mEncodeImageReader:[Landroid/media/ImageReader;

.field private mFinalMonoSize:Landroid/util/Size;

.field private mFinalPictureRatio:F

.field private mFinalPictureSize:Landroid/util/Size;

.field private mFinishReprocessNum:I

.field private mImageEncodeHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;

.field private mImageEncodeThread:Landroid/os/HandlerThread;

.field private mImageProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;

.field private mImageProcessThread:Landroid/os/HandlerThread;

.field private mImageReader:[Landroid/media/ImageReader;

.field private mImageWriter:[Landroid/media/ImageWriter;

.field private mIsClosing:Z

.field private mMediaSaveService:Lcom/android/camera/MediaSaveService;

.field private mMediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

.field private mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

.field private mNumBurstCount:I

.field private mNumFrameCount:I

.field private mTimestampThresholdNs:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 101
    new-instance v0, Landroid/util/Size;

    const/16 v1, 0x640

    const/16 v2, 0x4b0

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    new-instance v1, Landroid/util/Size;

    const/16 v2, 0x780

    const/16 v3, 0x438

    invoke-direct {v1, v2, v3}, Landroid/util/Size;-><init>(II)V

    new-instance v2, Landroid/util/Size;

    const/16 v3, 0x578

    invoke-direct {v2, v3, v3}, Landroid/util/Size;-><init>(II)V

    filled-new-array {v0, v1, v2}, [Landroid/util/Size;

    move-result-object v0

    sput-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->MONO_SIZES:[Landroid/util/Size;

    .line 122
    new-instance v0, Landroid/hardware/camera2/CameraCharacteristics$Key;

    const-string v1, "org.codeaurora.qcamera3.dualcam_calib_meta_data.dualcam_calib_meta_data_blob"

    const-class v2, [B

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CameraCharacteristics$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->OTP_CALIB_BLOB:Landroid/hardware/camera2/CameraCharacteristics$Key;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    new-instance v0, Landroid/hardware/camera2/CaptureResult$Key;

    const-string v1, "org.codeaurora.qcamera3.hal_private_data.reprocess_data_blob"

    const-class v2, [B

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureResult$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->SCALE_CROP_ROTATION_REPROCESS_BLOB:Landroid/hardware/camera2/CaptureResult$Key;

    const/4 v0, 0x2

    new-array v1, v0, [Landroid/media/ImageReader;

    .line 132
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    new-array v1, v0, [Landroid/media/ImageReader;

    .line 133
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    new-array v1, v0, [Landroid/media/ImageWriter;

    .line 134
    iput-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageWriter:[Landroid/media/ImageWriter;

    new-array v0, v0, [Landroid/hardware/camera2/CameraCaptureSession;

    .line 152
    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCaptureSessions:[Landroid/hardware/camera2/CameraCaptureSession;

    .line 169
    new-instance v0, Lcom/android/camera/CaptureModule$NamedImages;

    invoke-direct {v0}, Lcom/android/camera/CaptureModule$NamedImages;-><init>()V

    iput-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    .line 170
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getTimestampLimit()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    .line 171
    iput-wide v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mTimestampThresholdNs:J

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mTimestampThresholdNs: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mTimestampThresholdNs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClearSightImageProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getImageToBurst()I

    move-result v0

    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mNumBurstCount: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumFrameCount:I

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mNumFrameCount: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumFrameCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->isDumpFramesEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpImages:Z

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDumpImages: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpImages:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->isDumpYUVEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpYUV:Z

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDumpYUV: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpYUV:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->isDumpDepthEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpDepth:Z

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDumpDepth: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpDepth:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getClearSightTimeout()I

    move-result v0

    iput v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCsTimeout:I

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mCsTimeout: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCsTimeout:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic access$000(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z
    .locals 0

    .line 93
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->isClosing()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;

    return-object p0
.end method

.method static synthetic access$1000(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)J
    .locals 2

    .line 93
    iget-wide v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mTimestampThresholdNs:J

    return-wide v0
.end method

.method static synthetic access$1100(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)[Landroid/hardware/camera2/CameraCaptureSession;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCaptureSessions:[Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method static synthetic access$1200(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)[Landroid/media/ImageReader;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    return-object p0
.end method

.method static synthetic access$1300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)[Landroid/media/ImageWriter;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageWriter:[Landroid/media/ImageWriter;

    return-object p0
.end method

.method static synthetic access$1400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCallback:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    return-object p0
.end method

.method static synthetic access$1500(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpImages:Z

    return p0
.end method

.method static synthetic access$1600(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lcom/android/camera/MediaSaveService;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    return-object p0
.end method

.method static synthetic access$1700(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpYUV:Z

    return p0
.end method

.method static synthetic access$1800(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;

    return-object p0
.end method

.method static synthetic access$1900(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)[Landroid/media/ImageReader;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    return-object p0
.end method

.method static synthetic access$200(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;

    return-object p0
.end method

.method static synthetic access$2000(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getFinalCropRect(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Landroid/util/Size;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalMonoSize:Landroid/util/Size;

    return-object p0
.end method

.method static synthetic access$2200(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Landroid/util/Size;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureSize:Landroid/util/Size;

    return-object p0
.end method

.method static synthetic access$2300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDumpDepth:Z

    return p0
.end method

.method static synthetic access$2400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2, p3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->saveToFile([BLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lcom/android/camera/MediaSaveService$OnMediaSavedListener;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mMediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    return-object p0
.end method

.method static synthetic access$2600(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;[BII)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2, p3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->saveAsRGB([BII)V

    return-void
.end method

.method static synthetic access$300(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;

    return-object p0
.end method

.method static synthetic access$400(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)I
    .locals 0

    .line 93
    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    return p0
.end method

.method static synthetic access$500(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)I
    .locals 0

    .line 93
    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinishReprocessNum:I

    return p0
.end method

.method static synthetic access$502(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;I)I
    .locals 0

    .line 93
    iput p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinishReprocessNum:I

    return p1
.end method

.method static synthetic access$508(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)I
    .locals 2

    .line 93
    iget v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinishReprocessNum:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinishReprocessNum:I

    return v0
.end method

.method static synthetic access$600(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lcom/android/camera/CaptureModule$NamedImages;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNamedImages:Lcom/android/camera/CaptureModule$NamedImages;

    return-object p0
.end method

.method static synthetic access$700(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;

    return-object p0
.end method

.method static synthetic access$800(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)I
    .locals 0

    .line 93
    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCsTimeout:I

    return p0
.end method

.method static synthetic access$900(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;)I
    .locals 0

    .line 93
    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumFrameCount:I

    return p0
.end method

.method private createEncodeImageReader(III)Landroid/media/ImageReader;
    .locals 2

    .line 473
    iget v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumFrameCount:I

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x100

    invoke-static {p2, p3, v1, v0}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p2

    .line 475
    new-instance p3, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$3;

    invoke-direct {p3, p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$3;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;I)V

    const/4 p0, 0x0

    invoke-virtual {p2, p3, p0}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    return-object p2
.end method

.method private createImageReader(III)Landroid/media/ImageReader;
    .locals 2

    .line 455
    iget v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    iget v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumFrameCount:I

    add-int/2addr v0, v1

    const/16 v1, 0x23

    invoke-static {p2, p3, v1, v0}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p2

    .line 457
    new-instance p3, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$2;

    invoke-direct {p3, p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$2;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;I)V

    const/4 p0, 0x0

    invoke-virtual {p2, p3, p0}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    return-object p2
.end method

.method public static createInstance()V
    .locals 1

    .line 195
    sget-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    if-nez v0, :cond_0

    .line 196
    new-instance v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    invoke-direct {v0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;-><init>()V

    sput-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    .line 197
    invoke-static {}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->createInstance()V

    :cond_0
    return-void
.end method

.method private findMaxOutputSize(Landroid/hardware/camera2/params/StreamConfigurationMap;)Landroid/util/Size;
    .locals 0

    const/16 p0, 0x23

    .line 1568
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    .line 1569
    new-instance p1, Lcom/android/camera/util/CameraUtil$CompareSizesByArea;

    invoke-direct {p1}, Lcom/android/camera/util/CameraUtil$CompareSizesByArea;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 1570
    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    aget-object p0, p0, p1

    return-object p0
.end method

.method private getFinalCropRect(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 6

    .line 1612
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1613
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 1617
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getFinalCropRect - rect: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ClearSightImageProcessor"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1618
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getFinalCropRect - ratios: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1619
    iget v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    cmpl-float v4, v1, v2

    const/high16 v5, 0x3f000000    # 0.5f

    if-lez v4, :cond_0

    .line 1622
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    mul-float/2addr v1, p0

    add-float/2addr v1, v5

    float-to-int p0, v1

    .line 1623
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v1, p0

    div-int/lit8 v1, v1, 0x2

    iget p1, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, p1

    .line 1624
    iput v1, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, p0

    .line 1625
    iput v1, v0, Landroid/graphics/Rect;->right:I

    goto :goto_0

    :cond_0
    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 1629
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    div-float/2addr v1, p0

    add-float/2addr v1, v5

    float-to-int p0, v1

    .line 1630
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    sub-int/2addr v1, p0

    div-int/lit8 v1, v1, 0x2

    iget p1, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, p1

    .line 1631
    iput v1, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, p0

    .line 1632
    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 1635
    :cond_1
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p0

    rem-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p0

    rem-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_5

    .line 1636
    :cond_2
    new-instance p0, Landroid/graphics/Rect;

    iget p1, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    .line 1637
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    rem-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_3

    iget v2, v0, Landroid/graphics/Rect;->right:I

    goto :goto_1

    :cond_3
    iget v2, v0, Landroid/graphics/Rect;->right:I

    add-int/lit8 v2, v2, 0x1

    .line 1638
    :goto_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    rem-int/lit8 v4, v4, 0x2

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v0, 0x1

    :goto_2
    invoke-direct {p0, p1, v1, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v0, p0

    .line 1640
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "getFinalCropRect - final rect: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private getFinalMonoSize()Landroid/util/Size;
    .locals 9

    .line 1575
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    int-to-long v0, v0

    const-wide/32 v2, 0x1cfde0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-lez v0, :cond_4

    .line 1579
    sget-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->MONO_SIZES:[Landroid/util/Size;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v0, v3

    .line 1580
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 1581
    iget v6, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    cmpl-float v7, v5, v6

    if-nez v7, :cond_0

    move-object v1, v4

    goto :goto_2

    :cond_0
    sub-float v6, v5, v6

    .line 1584
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3dcccccd    # 0.1f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_3

    .line 1586
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v1

    .line 1587
    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    .line 1588
    iget v6, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    cmpl-float v7, v5, v6

    const/high16 v8, 0x3f000000    # 0.5f

    if-lez v7, :cond_1

    int-to-float v4, v1

    div-float/2addr v4, v6

    add-float/2addr v4, v8

    float-to-int v4, v4

    goto :goto_1

    :cond_1
    cmpg-float v5, v5, v6

    if-gez v5, :cond_2

    int-to-float v1, v4

    mul-float/2addr v1, v6

    add-float/2addr v1, v8

    float-to-int v1, v1

    .line 1597
    :cond_2
    :goto_1
    new-instance v5, Landroid/util/Size;

    invoke-direct {v5, v1, v4}, Landroid/util/Size;-><init>(II)V

    move-object v1, v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    if-nez v1, :cond_5

    .line 1605
    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureSize:Landroid/util/Size;

    :cond_5
    return-object v1
.end method

.method public static getInstance()Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;
    .locals 1

    .line 202
    sget-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    if-nez v0, :cond_0

    .line 203
    invoke-static {}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createInstance()V

    .line 205
    :cond_0
    sget-object v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mInstance:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;

    return-object v0
.end method

.method private isClosing()Z
    .locals 0

    .line 451
    iget-boolean p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mIsClosing:Z

    return p0
.end method

.method private saveAsRGB([BII)V
    .locals 4

    .line 1432
    array-length p0, p1

    new-array v0, p0, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_0

    .line 1434
    aget-byte v3, p1, v2

    add-int/lit16 v3, v3, 0x100

    rem-int/lit16 v3, v3, 0x100

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1437
    :cond_0
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    move p1, v1

    :goto_1
    if-ge p1, p3, :cond_2

    move v2, v1

    :goto_2
    if-ge v2, p2, :cond_1

    mul-int v3, p1, p2

    add-int/2addr v3, v2

    .line 1440
    aget v3, v0, v3

    .line 1441
    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {p0, v2, p1, v3}, Landroid/graphics/Bitmap;->setPixel(III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 1444
    :cond_2
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1445
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 p3, 0x64

    invoke-virtual {p0, p2, p3, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1446
    new-instance p0, Ljava/io/File;

    const-string p2, "sdcard/depthmap_rgb.jpg"

    invoke-direct {p0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1447
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 1448
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "jpeg.size="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p3, p1

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ClearSightImageProcessor"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x0

    .line 1451
    :try_start_0
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1452
    :try_start_1
    array-length p0, p1

    invoke-virtual {v0, p1, v1, p0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1458
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    :catchall_0
    move-exception p0

    move-object p2, v0

    goto :goto_5

    :catch_0
    move-exception p0

    move-object p2, v0

    goto :goto_3

    :catchall_1
    move-exception p0

    goto :goto_5

    :catch_1
    move-exception p0

    .line 1454
    :goto_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p2, :cond_3

    .line 1458
    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_2
    move-exception p0

    .line 1460
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_4
    return-void

    :goto_5
    if-eqz p2, :cond_4

    .line 1458
    :try_start_5
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_6

    :catch_3
    move-exception p1

    .line 1460
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1463
    :cond_4
    :goto_6
    throw p0
.end method

.method private saveToFile([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string p0, "ClearSightImageProcessor"

    .line 1467
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sdcard/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 1470
    :try_start_0
    new-instance p3, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p3, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1471
    :try_start_1
    array-length p2, p1

    const/4 v0, 0x0

    invoke-virtual {p3, p1, v0, p2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1477
    :try_start_2
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object p2, p3

    goto :goto_2

    :catch_0
    move-exception p1

    move-object p2, p3

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 1473
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p2, :cond_0

    .line 1477
    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 1479
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    return-void

    :goto_2
    if-eqz p2, :cond_1

    .line 1477
    :try_start_5
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p2

    .line 1479
    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1482
    :cond_1
    :goto_3
    throw p1
.end method


# virtual methods
.method public capture(ZLandroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/os/Handler;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "capture: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClearSightImageProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    xor-int/lit8 p1, p1, 0x1

    .line 399
    new-instance v0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$1;

    invoke-direct {v0, p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$1;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;I)V

    .line 438
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 439
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    aget-object v2, v2, p1

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    const/4 v2, 0x0

    move v3, v2

    .line 440
    :goto_0
    iget v4, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    if-ge v3, v4, :cond_0

    .line 441
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    .line 442
    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v4

    .line 443
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 446
    :cond_0
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v2, p1, p3, v3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    .line 447
    invoke-virtual {p2, v1, v0, p4}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    return-void
.end method

.method public close()V
    .locals 7

    const-string v0, "close() start"

    const-string v1, "ClearSightImageProcessor"

    .line 268
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 269
    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mIsClosing:Z

    .line 273
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessThread:Landroid/os/HandlerThread;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 274
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quit()Z

    .line 277
    :try_start_0
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V

    .line 278
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessThread:Landroid/os/HandlerThread;

    .line 279
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 281
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 285
    :cond_0
    :goto_0
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterThread:Landroid/os/HandlerThread;

    if-eqz v2, :cond_1

    .line 286
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quit()Z

    .line 289
    :try_start_1
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V

    .line 290
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterThread:Landroid/os/HandlerThread;

    .line 291
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 293
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 297
    :cond_1
    :goto_1
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessThread:Landroid/os/HandlerThread;

    if-eqz v2, :cond_2

    .line 298
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quit()Z

    .line 301
    :try_start_2
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V

    .line 302
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessThread:Landroid/os/HandlerThread;

    .line 303
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v2

    .line 305
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 309
    :cond_2
    :goto_2
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeThread:Landroid/os/HandlerThread;

    if-eqz v2, :cond_3

    .line 310
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quit()Z

    .line 313
    :try_start_3
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V

    .line 314
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeThread:Landroid/os/HandlerThread;

    .line 315
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v2

    .line 317
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 321
    :cond_3
    :goto_3
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessThread:Landroid/os/HandlerThread;

    if-eqz v2, :cond_4

    .line 322
    invoke-virtual {v2}, Landroid/os/HandlerThread;->quit()Z

    .line 324
    :try_start_4
    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->join()V

    .line 325
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessThread:Landroid/os/HandlerThread;

    .line 326
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v2

    .line 328
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_4
    :goto_4
    const/4 v2, 0x0

    move v4, v2

    .line 332
    :goto_5
    iget-object v5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    array-length v6, v5

    if-ge v4, v6, :cond_8

    .line 333
    aget-object v5, v5, v4

    if-eqz v5, :cond_5

    .line 334
    invoke-virtual {v5}, Landroid/media/ImageReader;->close()V

    .line 335
    iget-object v5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    aput-object v3, v5, v4

    .line 337
    :cond_5
    iget-object v5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    aget-object v5, v5, v4

    if-eqz v5, :cond_6

    .line 338
    invoke-virtual {v5}, Landroid/media/ImageReader;->close()V

    .line 339
    iget-object v5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    aput-object v3, v5, v4

    .line 341
    :cond_6
    iget-object v5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageWriter:[Landroid/media/ImageWriter;

    aget-object v5, v5, v4

    if-eqz v5, :cond_7

    .line 342
    invoke-virtual {v5}, Landroid/media/ImageWriter;->close()V

    .line 343
    iget-object v5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageWriter:[Landroid/media/ImageWriter;

    aput-object v3, v5, v4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 347
    :cond_8
    iget-object v4, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCaptureSessions:[Landroid/hardware/camera2/CameraCaptureSession;

    aput-object v3, v4, v0

    .line 348
    aput-object v3, v4, v2

    .line 349
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    .line 350
    iput-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mMediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    .line 351
    invoke-static {}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->getInstance()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

    move-result-object p0

    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->close()V

    const-string p0, "close() done"

    .line 352
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public createCaptureRequest(Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CaptureRequest$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    const-string p0, "ClearSightImageProcessor"

    const-string v0, "createCaptureRequest"

    .line 387
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x5

    .line 389
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public createCaptureSession(ZLandroid/hardware/camera2/CameraDevice;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroid/hardware/camera2/CameraDevice;",
            "Ljava/util/List<",
            "Landroid/view/Surface;",
            ">;",
            "Landroid/hardware/camera2/CameraCaptureSession$StateCallback;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createCaptureSession: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClearSightImageProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    xor-int/lit8 p1, p1, 0x1

    .line 369
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 370
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 372
    new-instance v0, Landroid/hardware/camera2/params/InputConfiguration;

    iget-object v1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    aget-object v1, v1, p1

    .line 373
    invoke-virtual {v1}, Landroid/media/ImageReader;->getWidth()I

    move-result v1

    iget-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    aget-object v2, v2, p1

    .line 374
    invoke-virtual {v2}, Landroid/media/ImageReader;->getHeight()I

    move-result v2

    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Landroid/media/ImageReader;->getImageFormat()I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Landroid/hardware/camera2/params/InputConfiguration;-><init>(III)V

    const/4 p0, 0x0

    .line 372
    invoke-virtual {p2, v0, p3, p4, p0}, Landroid/hardware/camera2/CameraDevice;->createReprocessableCaptureSession(Landroid/hardware/camera2/params/InputConfiguration;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public createYuvImage(Landroid/media/Image;)Landroid/graphics/YuvImage;
    .locals 13

    if-nez p1, :cond_0

    const-string p0, "ClearSightImageProcessor"

    const-string p1, "createYuvImage - invalid param"

    .line 1532
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 1535
    :cond_0
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p0

    const/4 v0, 0x0

    .line 1536
    aget-object v1, p0, v0

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x2

    .line 1537
    aget-object v3, p0, v2

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 1538
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    .line 1539
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v5

    add-int v6, v4, v5

    .line 1540
    new-array v8, v6, [B

    .line 1541
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1542
    invoke-virtual {v1, v8, v0, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 1543
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1544
    invoke-virtual {v3, v8, v4, v5}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 1545
    aget-object v0, p0, v0

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v0

    aget-object p0, p0, v2

    .line 1546
    invoke-virtual {p0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object v12

    .line 1548
    new-instance p0, Landroid/graphics/YuvImage;

    const/16 v9, 0x11

    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v10

    .line 1549
    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v11

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    return-object p0
.end method

.method public getJpegData(Landroid/media/Image;)[B
    .locals 2

    if-nez p1, :cond_0

    const-string p0, "ClearSightImageProcessor"

    const-string p1, "getJpegData - invalid param"

    .line 1554
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 1557
    :cond_0
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p0

    const/4 p1, 0x0

    .line 1558
    aget-object p0, p0, p1

    invoke-virtual {p0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 1559
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    .line 1560
    new-array v1, v0, [B

    .line 1561
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1562
    invoke-virtual {p0, v1, p1, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object v1
.end method

.method public init(Landroid/hardware/camera2/params/StreamConfigurationMap;IILandroid/content/Context;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;)V
    .locals 4

    const-string v0, "init() start"

    const-string v1, "ClearSightImageProcessor"

    .line 221
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 222
    iput-boolean v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mIsClosing:Z

    .line 223
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "CameraImageProcess"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessThread:Landroid/os/HandlerThread;

    .line 224
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 225
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "ClearsightRegister"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterThread:Landroid/os/HandlerThread;

    .line 226
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 227
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "ClearsightProcess"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessThread:Landroid/os/HandlerThread;

    .line 228
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 229
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "CameraImageEncode"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeThread:Landroid/os/HandlerThread;

    .line 230
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 231
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "DepthProcess"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessThread:Landroid/os/HandlerThread;

    .line 232
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 234
    new-instance v2, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;

    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageProcessHandler;

    .line 235
    new-instance v2, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;

    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightRegisterHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightRegisterHandler;

    .line 236
    new-instance v2, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;

    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mClearsightProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ClearsightProcessHandler;

    .line 237
    new-instance v2, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;

    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$ImageEncodeHandler;

    .line 238
    new-instance v2, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;

    iget-object v3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageEncodeThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;-><init>(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;Landroid/os/Looper;)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;

    .line 240
    new-instance v2, Landroid/util/Size;

    invoke-direct {v2, p2, p3}, Landroid/util/Size;-><init>(II)V

    iput-object v2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureSize:Landroid/util/Size;

    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    .line 241
    iput p2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalPictureRatio:F

    .line 242
    invoke-direct {p0}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getFinalMonoSize()Landroid/util/Size;

    move-result-object p2

    iput-object p2, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mFinalMonoSize:Landroid/util/Size;

    .line 243
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->findMaxOutputSize(Landroid/hardware/camera2/params/StreamConfigurationMap;)Landroid/util/Size;

    move-result-object p1

    .line 244
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p2

    .line 245
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    .line 246
    iget-object p3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    invoke-direct {p0, v0, p2, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createImageReader(III)Landroid/media/ImageReader;

    move-result-object v2

    aput-object v2, p3, v0

    .line 247
    iget-object p3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageReader:[Landroid/media/ImageReader;

    const/4 v2, 0x1

    invoke-direct {p0, v2, p2, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createImageReader(III)Landroid/media/ImageReader;

    move-result-object v3

    aput-object v3, p3, v2

    .line 248
    iget-object p3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    invoke-direct {p0, v0, p2, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createEncodeImageReader(III)Landroid/media/ImageReader;

    move-result-object v3

    aput-object v3, p3, v0

    .line 249
    iget-object p3, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mEncodeImageReader:[Landroid/media/ImageReader;

    invoke-direct {p0, v2, p2, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createEncodeImageReader(III)Landroid/media/ImageReader;

    move-result-object v3

    aput-object v3, p3, v2

    .line 251
    iput-object p5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mMediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    const-string p3, "camera"

    .line 252
    invoke-virtual {p4, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/hardware/camera2/CameraManager;

    :try_start_0
    const-string p4, "0"

    .line 254
    invoke-virtual {p3, p4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p3

    .line 255
    sget-object p4, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->OTP_CALIB_BLOB:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p3, p4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    .line 256
    invoke-static {p3}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;->createFromBytes([B)Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;

    move-result-object p3

    .line 257
    invoke-static {}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->getInstance()Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;

    move-result-object p4

    iget p5, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumFrameCount:I

    mul-int/lit8 p5, p5, 0x2

    invoke-virtual {p4, p5, p2, p1, p3}, Lorg/codeaurora/snapcam/filter/ClearSightNativeEngine;->init(IIILorg/codeaurora/snapcam/filter/ClearSightNativeEngine$CamSystemCalibrationData;)V

    .line 259
    iget-object p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mDepthProcessHandler:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$DepthProcessHandler;

    const/4 p1, 0x7

    invoke-virtual {p0, p1, v0, v0, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 260
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 262
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    :goto_0
    const-string p0, "init() done"

    .line 264
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public init(Landroid/hardware/camera2/params/StreamConfigurationMap;Landroid/content/Context;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;)V
    .locals 7

    .line 210
    invoke-direct {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->findMaxOutputSize(Landroid/hardware/camera2/params/StreamConfigurationMap;)Landroid/util/Size;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v3

    .line 212
    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v4

    .line 213
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 215
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera2_picturesize_key"

    .line 214
    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    move-object v6, p3

    .line 216
    invoke-virtual/range {v1 .. v6}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->init(Landroid/hardware/camera2/params/StreamConfigurationMap;IILandroid/content/Context;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;)V

    return-void
.end method

.method public onCaptureSessionConfigured(ZLandroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCaptureSessionConfigured: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ClearSightImageProcessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCaptureSessions:[Landroid/hardware/camera2/CameraCaptureSession;

    xor-int/lit8 v1, p1, 0x1

    aput-object p2, v0, v1

    .line 382
    iget-object v0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mImageWriter:[Landroid/media/ImageWriter;

    xor-int/lit8 p1, p1, 0x1

    .line 383
    invoke-virtual {p2}, Landroid/hardware/camera2/CameraCaptureSession;->getInputSurface()Landroid/view/Surface;

    move-result-object p2

    iget p0, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mNumBurstCount:I

    invoke-static {p2, p0}, Landroid/media/ImageWriter;->newInstance(Landroid/view/Surface;I)Landroid/media/ImageWriter;

    move-result-object p0

    aput-object p0, v0, p1

    return-void
.end method

.method public saveDebugImageAsJpeg(Lcom/android/camera/MediaSaveService;Landroid/graphics/YuvImage;ZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V
    .locals 13

    .line 1498
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1499
    new-instance v1, Landroid/graphics/Rect;

    .line 1500
    invoke-virtual {p2}, Landroid/graphics/YuvImage;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/YuvImage;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 v2, 0x64

    move-object v3, p2

    .line 1499
    invoke-virtual {p2, v1, v2, v0}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    .line 1502
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-virtual {p2}, Landroid/graphics/YuvImage;->getWidth()I

    move-result v6

    invoke-virtual {p2}, Landroid/graphics/YuvImage;->getHeight()I

    move-result v7

    move-object v3, p0

    move-object v4, p1

    move/from16 v8, p3

    move-object/from16 v9, p4

    move/from16 v10, p5

    move-wide/from16 v11, p6

    invoke-virtual/range {v3 .. v12}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->saveDebugImageAsJpeg(Lcom/android/camera/MediaSaveService;[BIIZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V

    return-void
.end method

.method public saveDebugImageAsJpeg(Lcom/android/camera/MediaSaveService;Landroid/media/Image;ZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V
    .locals 10

    move-object v0, p0

    move-object v1, p2

    .line 1508
    invoke-virtual {p2}, Landroid/media/Image;->getFormat()I

    move-result v2

    const/16 v3, 0x23

    if-ne v2, v3, :cond_0

    .line 1509
    invoke-virtual {p0, p2}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createYuvImage(Landroid/media/Image;)Landroid/graphics/YuvImage;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move-object v4, p4

    move v5, p5

    move-wide/from16 v6, p6

    invoke-virtual/range {v0 .. v7}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->saveDebugImageAsJpeg(Lcom/android/camera/MediaSaveService;Landroid/graphics/YuvImage;ZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V

    goto :goto_0

    .line 1510
    :cond_0
    invoke-virtual {p2}, Landroid/media/Image;->getFormat()I

    move-result v2

    const/16 v3, 0x100

    if-ne v2, v3, :cond_1

    .line 1511
    invoke-virtual {p0, p2}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->getJpegData(Landroid/media/Image;)[B

    move-result-object v2

    invoke-virtual {p2}, Landroid/media/Image;->getWidth()I

    move-result v3

    invoke-virtual {p2}, Landroid/media/Image;->getHeight()I

    move-result v4

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    move-object v6, p4

    move v7, p5

    move-wide/from16 v8, p6

    invoke-virtual/range {v0 .. v9}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->saveDebugImageAsJpeg(Lcom/android/camera/MediaSaveService;[BIIZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V

    :cond_1
    :goto_0
    return-void
.end method

.method public saveDebugImageAsJpeg(Lcom/android/camera/MediaSaveService;[BIIZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V
    .locals 17

    move-object/from16 v0, p6

    if-eqz p5, :cond_0

    const-string v1, "b"

    goto :goto_0

    :cond_0
    const-string v1, "m"

    :goto_0
    if-nez v0, :cond_1

    const-wide/16 v2, -0x1

    goto :goto_1

    .line 1488
    :cond_1
    iget-wide v2, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_1
    move-wide v7, v2

    .line 1489
    iget-object v0, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {p8 .. p9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s_%s%02d_%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 1493
    invoke-virtual/range {p1 .. p1}, Landroid/app/Service;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    const-string v16, "jpeg"

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move/from16 v10, p3

    move/from16 v11, p4

    .line 1491
    invoke-virtual/range {v4 .. v16}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    return-void
.end method

.method public saveDebugImageAsNV21(Landroid/media/Image;ZLcom/android/camera/CaptureModule$NamedImages$NamedEntity;IJ)V
    .locals 6

    .line 1517
    invoke-virtual {p1}, Landroid/media/Image;->getFormat()I

    move-result v0

    const/16 v1, 0x23

    if-eq v0, v1, :cond_0

    const-string v0, "ClearSightImageProcessor"

    const-string v1, "saveDebugImageAsNV21 - invalid param"

    .line 1518
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p2, :cond_1

    const-string p2, "b"

    goto :goto_0

    :cond_1
    const-string p2, "m"

    :goto_0
    move-object v3, p2

    .line 1522
    iget-object v0, p3, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    .line 1523
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "%s_%dx%d_NV21_%s%02d_%d"

    .line 1522
    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1525
    invoke-virtual {p0, p1}, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->createYuvImage(Landroid/media/Image;)Landroid/graphics/YuvImage;

    move-result-object p0

    const-string p1, "yuv"

    .line 1526
    invoke-static {p2, p1}, Lcom/android/camera/Storage;->generateFilepath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1527
    invoke-virtual {p0}, Landroid/graphics/YuvImage;->getYuvData()[B

    move-result-object p0

    const/4 p3, 0x0

    invoke-static {p2, p0, p3, p1}, Lcom/android/camera/Storage;->writeFile(Ljava/lang/String;[BLcom/android/camera/exif/ExifInterface;Ljava/lang/String;)I

    return-void
.end method

.method public setCallback(Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;)V
    .locals 0

    .line 356
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mCallback:Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor$Callback;

    return-void
.end method

.method public setMediaSaveService(Lcom/android/camera/MediaSaveService;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lorg/codeaurora/snapcam/filter/ClearSightImageProcessor;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    return-void
.end method
