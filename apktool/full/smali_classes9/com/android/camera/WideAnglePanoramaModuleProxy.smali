.class public Lcom/android/camera/WideAnglePanoramaModuleProxy;
.super Lcom/android/camera/ModuleProxyBase;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;
    }
.end annotation


# static fields
.field public static final CAPTURE_STATE_MOSAIC:I = 0x1

.field public static final CAPTURE_STATE_VIEWFINDER:I = 0x0

.field private static GOAL_ANGLE:F = 0.0f

.field private static final LIMIT_DIRECTION:Z = false

.field private static final MSG_GUIDE_DOWN_VIEW_INVISIBLE:I = 0x454

.field private static final MSG_GUIDE_DOWN_VIEW_RESET:I = 0x3f4

.field private static final MSG_GUIDE_DOWN_VIEW_UPDATE:I = 0x3f2

.field private static final MSG_GUIDE_DOWN_VIEW_VISIBLE:I = 0x452

.field private static final MSG_GUIDE_LEFT_VIEW_INVISIBLE:I = 0x3f7

.field private static final MSG_GUIDE_LEFT_VIEW_RESET:I = 0x3ec

.field private static final MSG_GUIDE_LEFT_VIEW_UPDATE:I = 0x3ea

.field private static final MSG_GUIDE_LEFT_VIEW_VISIBLE:I = 0x3f5

.field private static final MSG_GUIDE_RIGHT_VIEW_INVISIBLE:I = 0x3f8

.field private static final MSG_GUIDE_RIGHT_VIEW_RESET:I = 0x3eb

.field private static final MSG_GUIDE_RIGHT_VIEW_UPDATE:I = 0x3e9

.field private static final MSG_GUIDE_RIGHT_VIEW_VISIBLE:I = 0x3f6

.field private static final MSG_GUIDE_UP_VIEW_INVISIBLE:I = 0x453

.field private static final MSG_GUIDE_UP_VIEW_RESET:I = 0x3f3

.field private static final MSG_GUIDE_UP_VIEW_UPDATE:I = 0x3f1

.field private static final MSG_GUIDE_UP_VIEW_VISIBLE:I = 0x451

.field private static final MSG_PANO_BACK:I = 0x5

.field private static final MSG_PANO_CLICK_DISABLE:I = 0x7

.field private static final MSG_PANO_SAVE_COMPLETED:I = 0x2

.field private static final MSG_PANO_SAVE_START:I = 0x4

.field private static final MSG_PANO_SCROLLING:I = 0x1

.field private static final MSG_PANO_WRONG_DIRECTION:I = 0x3

.field private static final MSG_PREVIEW_SIZE_CHANGED:I = 0x6

.field private static final PANO_STATUS_BACK:I = 0x3

.field private static final PANO_STATUS_IDLE:I = -0x1

.field private static final PANO_STATUS_PROGRESS:I = 0x0

.field private static final PANO_STATUS_STILL_CAPTURE:I = 0x2

.field private static final PANO_STATUS_WRONG_ACTION:I = 0x1

.field private static PICTURE_HEIGHT:I = 0x438

.field private static PICTURE_WIDTH:I = 0x780

.field private static final PREVIEW_LONG_SIDE_CROP_RATIO:F = 0.8f

.field private static final PREVIEW_SKIP_FRAME_NUM:I = 0x0

.field private static final PreviewImageSynchronizedObject:Ljava/lang/Object;

.field private static final ROTATE_0:I = 0x0

.field private static final ROTATE_180:I = 0x2

.field private static final ROTATE_270:I = 0x3

.field private static final ROTATE_90:I = 0x1

.field private static final SLEEP_MICROSEC:I = 0x3e8

.field private static final SLEEP_MILLISEC:J = 0x1L

.field private static final SLEEP_NANOSEC:I = 0x0

.field private static final STABILIZE_PREVIEW_FRAME:Z = true

.field private static final STATUS_ENGINE_ATTACHED:I = 0x4

.field private static final STATUS_ENGINE_DIRECTION_DECIDE:I = 0x3

.field private static final STATUS_ENGINE_FINISHED:I = 0x7

.field private static final STATUS_ENGINE_IDLE:I = 0x0

.field private static final STATUS_ENGINE_INITED:I = 0x1

.field private static final STATUS_ENGINE_STARTED:I = 0x2

.field private static final STATUS_ENGINE_STOPED_END:I = 0x6

.field private static final STATUS_ENGINE_STOPED_START:I = 0x5

.field private static final STATUS_ENGINE_UNINITED:I = -0x1

.field private static final TAG:Ljava/lang/String; = "CAM_WidePanoModule"

.field private static final VISIBLE_PREVIEW_ANGLE:I = 0xb4

.field private static final VISIBLE_PREVIEW_ANGLE_MARGIN_HORIZONTAL:I = 0x3c

.field private static final VISIBLE_PREVIEW_ANGLE_MARGIN_VERTICAL:I = 0x28

.field private static final sAttachExit:Lcom/morphoinc/app/sdk/CaptureImage;


# instance fields
.field private final AF_VALUE_AUTO:I

.field private final AF_VALUE_CONTINUE_EDOF:I

.field private final AF_VALUE_CONTINUE_PICTURE:I

.field private final AF_VALUE_MACRO:I

.field private final AF_VALUE_OFF:I

.field private final AF_VALUE_VIDEO:I

.field private final AWB_AUTO:I

.field private final FORMAT_JPEG:Ljava/lang/String;

.field private final FORMAT_NV12:I

.field private final FORMAT_NV21:I

.field private final ORITATION_0:I

.field private final ORITATION_180:I

.field private final ORITATION_270:I

.field private final ORITATION_90:I

.field private final PANO_SH:I

.field private final PANO_SZ:I

.field protected arrayIcons:[I

.field protected arrayKey:[Ljava/lang/String;

.field protected arrayWhichRow:[I

.field private detector:Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isInvalidDir:Z

.field private mAeLockSupported:Z

.field private final mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/morphoinc/app/sdk/CaptureImage;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraId:I

.field private mCameraOrientation:I

.field private mCaptureState:I

.field private mClickDisable:Z

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mCurOrientation:I

.field private mDebug:Z

.field private mDecideRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

.field private mDirection:I

.field private mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

.field private mDrawBitmapOffset:Landroid/graphics/PointF;

.field private mDrawPreviewFitScale:F

.field private mEngineState:I

.field private final mExecutor:Ljava/util/concurrent/ExecutorService;

.field private mGyroscope:Landroid/hardware/Sensor;

.field private mGyroscopeUncalibrated:Landroid/hardware/Sensor;

.field private mImageFormat:Ljava/lang/String;

.field private final mInitParam:Lcom/morphoinc/app/sdk/InitParam;

.field private mLocationManager:Lcom/android/camera/LocationManager;

.field private mMaxHeight:I

.field private mMaxWidth:I

.field private mModuleStr:Ljava/lang/String;

.field private mModuleTagMake:Ljava/lang/String;

.field private mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

.field mMorphoPanoramaGPEngineCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;

.field mMorphoPanoramaGPResultCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

.field private mOritation:I

.field private mPanoBrandType:I

.field private mPanoProcess:Z

.field private mPanoStatus:I

.field private mPaused:Z

.field private mPortViewPorcess:Z

.field private mPreviewAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

.field private mPreviewBitmap:Landroid/graphics/Bitmap;

.field private mPreviewDataCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;

.field private mPreviewFitAngle:D

.field private mPreviewFitBitmap:Landroid/graphics/Bitmap;

.field private mPreviewFitBitmapCanvas:Landroid/graphics/Canvas;

.field private mPreviewFitBitmapPaint:Landroid/graphics/Paint;

.field private mPreviewFitMatrix:Landroid/graphics/Matrix;

.field private mPreviewHeight:I

.field private mPreviewLimitPos:D

.field private mPreviewNv12:Z

.field private mPreviewScrollOffset:Landroid/graphics/PointF;

.field private mPreviewWidth:I

.field private mRoundDetector:Lcom/morphoinc/app/panoramagp31/RoundDetector;

.field private mSaveProcess:I

.field private mSensorAspectIndex:I

.field private mSensorManager:Landroid/hardware/SensorManager;

.field protected mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

.field private mSupport5M:Z

.field private mSupportLand:Z

.field private mSupportedSettings:[Lcom/android/camera/ISettings;

.field private mTextureView:Landroid/view/TextureView;

.field private mTimeTaken:J

.field private mViewAngleH:F

.field private mViewAngleV:F

.field private mViewHandler:Landroid/os/Handler;

.field private mWarningTextDir:I

.field private mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

.field protected modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

.field private picture_size:Ljava/lang/String;

.field private preview_skip_count:I

.field private ratios:[F

.field private uiUpdateRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 266
    new-instance v0, Lcom/morphoinc/app/sdk/Camera2Image;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/morphoinc/app/sdk/Camera2Image;-><init>(Landroid/media/Image;)V

    sput-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->sAttachExit:Lcom/morphoinc/app/sdk/CaptureImage;

    const/high16 v0, 0x43700000    # 240.0f

    .line 267
    sput v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    .line 275
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PreviewImageSynchronizedObject:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 5

    .line 1528
    invoke-direct {p0, p1}, Lcom/android/camera/ModuleProxyBase;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 140
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->firstLines:Ljava/util/List;

    const/4 p1, 0x0

    .line 146
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewDataCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;

    const/4 v0, 0x0

    .line 148
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mOritation:I

    .line 149
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSupportLand:Z

    .line 150
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSupport5M:Z

    .line 151
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPaused:Z

    const/4 v1, 0x1

    .line 152
    iput-boolean v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDebug:Z

    .line 153
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPanoProcess:Z

    .line 157
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCaptureState:I

    .line 159
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    .line 160
    new-instance v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;

    invoke-direct {v2, p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$MainHandler;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const-string v2, "MTK"

    .line 163
    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleStr:Ljava/lang/String;

    const-string v2, "Moto"

    .line 164
    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleTagMake:Ljava/lang/String;

    const-string v2, "jpeg"

    .line 165
    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->FORMAT_JPEG:Ljava/lang/String;

    const-string v2, "1440x648"

    .line 171
    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->picture_size:Ljava/lang/String;

    .line 174
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AF_VALUE_OFF:I

    .line 175
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AF_VALUE_AUTO:I

    const/4 v2, 0x2

    .line 176
    iput v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AF_VALUE_MACRO:I

    const/4 v3, 0x3

    .line 177
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AF_VALUE_VIDEO:I

    const/4 v3, 0x4

    .line 178
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AF_VALUE_CONTINUE_PICTURE:I

    const/4 v3, 0x5

    .line 179
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AF_VALUE_CONTINUE_EDOF:I

    .line 182
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->AWB_AUTO:I

    const/4 v3, -0x1

    .line 190
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPanoStatus:I

    .line 202
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ORITATION_0:I

    const/16 v4, 0x5a

    .line 203
    iput v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ORITATION_90:I

    const/16 v4, 0xb4

    .line 204
    iput v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ORITATION_180:I

    const/16 v4, 0x10e

    .line 205
    iput v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ORITATION_270:I

    .line 207
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 209
    iput-boolean v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPortViewPorcess:Z

    .line 212
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPanoBrandType:I

    .line 213
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PANO_SZ:I

    .line 214
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PANO_SH:I

    .line 217
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->FORMAT_NV12:I

    .line 218
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->FORMAT_NV21:I

    .line 219
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSaveProcess:I

    .line 220
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewNv12:Z

    .line 221
    iput-boolean v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAeLockSupported:Z

    .line 269
    new-instance v1, Lcom/morphoinc/app/sdk/InitParam;

    invoke-direct {v1}, Lcom/morphoinc/app/sdk/InitParam;-><init>()V

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    .line 270
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    .line 271
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmap:Landroid/graphics/Bitmap;

    .line 278
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 281
    new-instance v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->uiUpdateRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;

    .line 282
    new-instance v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanoramaGPResultCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

    .line 283
    new-instance v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanoramaGPEngineCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;

    .line 284
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 287
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mGyroscope:Landroid/hardware/Sensor;

    .line 288
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mGyroscopeUncalibrated:Landroid/hardware/Sensor;

    .line 290
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCurOrientation:I

    const/4 v1, 0x0

    .line 292
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleH:F

    .line 293
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleV:F

    .line 296
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorAspectIndex:I

    new-array v1, v2, [F

    .line 298
    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    .line 301
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->preview_skip_count:I

    .line 302
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewScrollOffset:Landroid/graphics/PointF;

    .line 303
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    .line 310
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDecideRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    .line 311
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    .line 313
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    .line 1531
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->picture_size:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)Z
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isUndefinedDirection(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirection:I

    return p0
.end method

.method static synthetic access$1402(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I
    .locals 0

    .line 136
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirection:I

    return p1
.end method

.method static synthetic access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    return p0
.end method

.method static synthetic access$1502(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I
    .locals 0

    .line 136
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    return p1
.end method

.method static synthetic access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    return p0
.end method

.method static synthetic access$1602(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I
    .locals 0

    .line 136
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    return p1
.end method

.method static synthetic access$1700(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)V
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->createDirection(I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    return p0
.end method

.method static synthetic access$2002(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I
    .locals 0

    .line 136
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    return p1
.end method

.method static synthetic access$2200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->preview_skip_count:I

    return p0
.end method

.method static synthetic access$2202(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I
    .locals 0

    .line 136
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->preview_skip_count:I

    return p1
.end method

.method static synthetic access$2210(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 2

    .line 136
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->preview_skip_count:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->preview_skip_count:I

    return v0
.end method

.method static synthetic access$2300(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->createPreviewImage()V

    return-void
.end method

.method static synthetic access$2400(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)V
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->attachEnd(I)V

    return-void
.end method

.method static synthetic access$2500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$2602(Lcom/android/camera/WideAnglePanoramaModuleProxy;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$2700()Ljava/lang/Object;
    .locals 1

    .line 136
    sget-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PreviewImageSynchronizedObject:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->detector:Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->uiUpdateRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/WideAnglePanoramaModuleProxy;Z)Z
    .locals 0

    .line 136
    iput-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mRoundDetector:Lcom/morphoinc/app/panoramagp31/RoundDetector;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3302(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I
    .locals 0

    .line 136
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSaveProcess:I

    return p1
.end method

.method static synthetic access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D
    .locals 2

    .line 136
    iget-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    return-wide v0
.end method

.method static synthetic access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewScrollOffset:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D
    .locals 2

    .line 136
    iget-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    return-wide v0
.end method

.method static synthetic access$3700()F
    .locals 1

    .line 136
    sget v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    return v0
.end method

.method static synthetic access$3800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    return p0
.end method

.method static synthetic access$4100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mOritation:I

    return p0
.end method

.method static synthetic access$4200(Lcom/android/camera/WideAnglePanoramaModuleProxy;[BIII)[B
    .locals 0

    .line 136
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->encodeNv21([BIII)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4300(Lcom/android/camera/WideAnglePanoramaModuleProxy;[BIII)Landroid/net/Uri;
    .locals 0

    .line 136
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->savePanorama([BIII)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->releaseImageBitmap()V

    return-void
.end method

.method static synthetic access$500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setAttachExit()V

    return-void
.end method

.method static synthetic access$600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$700()Lcom/morphoinc/app/sdk/CaptureImage;
    .locals 1

    .line 136
    sget-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->sAttachExit:Lcom/morphoinc/app/sdk/CaptureImage;

    return-object v0
.end method

.method static synthetic access$800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Z
    .locals 0

    .line 136
    iget-boolean p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isInvalidDir:Z

    return p0
.end method

.method static synthetic access$902(Lcom/android/camera/WideAnglePanoramaModuleProxy;Z)Z
    .locals 0

    .line 136
    iput-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isInvalidDir:Z

    return p1
.end method

.method private addAttachQueue(Lcom/morphoinc/app/sdk/CaptureImage;)V
    .locals 2

    const-string v0, "CAM_WidePanoModule"

    const-string v1, "addAttachQueue"

    .line 2356
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2357
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 2360
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ge v0, p1, :cond_1

    .line 2361
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/morphoinc/app/sdk/CaptureImage;

    if-eqz p1, :cond_0

    .line 2363
    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/CaptureImage;->close()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private addPreviewDataCallback()V
    .locals 2

    .line 2028
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewDataCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;

    if-eqz v0, :cond_0

    const-string v0, "CAM_WidePanoModule"

    const-string v1, "addPreviewDataCallback"

    .line 2029
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2030
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewDataCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;

    const/16 v1, 0x23

    invoke-virtual {v0, p0, v1}, Lcom/android/camera/CaptureModule;->addPreviewDataCallback(Lcom/android/camera/CaptureModule$PreviewDataListener;I)V

    :cond_0
    return-void
.end method

.method private attachEnd(I)V
    .locals 0

    .line 2754
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initAttachQueue()V

    .line 2756
    invoke-virtual {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onStateCodeToStopCapture(I)V

    return-void
.end method

.method private attachInputImage(Lcom/morphoinc/app/sdk/CaptureImage;)Z
    .locals 2

    .line 2290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "attachInputImage, mEngineState :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2291
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "attachInputImage mMorphoPanoramaGP is null!!"

    .line 2292
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2296
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->addAttachQueue(Lcom/morphoinc/app/sdk/CaptureImage;)V

    .line 2297
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    if-nez p1, :cond_1

    .line 2298
    new-instance p1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    invoke-direct {p1, p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    .line 2299
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private checkBestPictureSize(Ljava/util/List;II)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)Z"
        }
    .end annotation

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 1931
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x78

    .line 1935
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 1936
    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v1, v3

    .line 1937
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ne v2, p2, :cond_1

    if-ne v0, p3, :cond_1

    return v3

    :cond_3
    return p0
.end method

.method private checkBestPreviewSize(Ljava/util/List;II)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Size;",
            ">;II)Z"
        }
    .end annotation

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 1913
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    .line 1914
    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 1915
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    if-ne v0, p2, :cond_1

    if-ne v1, p3, :cond_1

    const/4 p0, 0x1

    :cond_2
    return p0
.end method

.method private createDirection(I)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 2393
    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const-string v3, "direction : HORIZONTAL_RIGHT"

    const-string v4, "direction : HORIZONTAL_LEFT"

    const-string v5, "direction : VERTICAL_DOWN"

    const-string v6, "direction : VERTICAL_UP"

    const/4 v7, 0x6

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v13, 0x3

    const-string v14, "CAM_WidePanoModule"

    const/16 v15, 0x5a

    if-eq v2, v15, :cond_d

    const/16 v12, 0x10e

    if-ne v2, v12, :cond_0

    goto/16 :goto_4

    :cond_0
    if-eq v1, v13, :cond_a

    if-eq v1, v9, :cond_7

    if-eq v1, v8, :cond_4

    if-eq v1, v7, :cond_1

    goto/16 :goto_9

    .line 2513
    :cond_1
    invoke-static {v14, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2514
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleV()I

    move-result v21

    .line 2515
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_2

    .line 2516
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;

    sget v17, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v18, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object/from16 v16, v1

    move/from16 v19, v2

    move/from16 v20, v3

    move/from16 v22, v4

    invoke-direct/range {v16 .. v22}, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_0

    .line 2518
    :cond_2
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;

    sget v17, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v18, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object/from16 v16, v1

    move/from16 v19, v2

    move/from16 v20, v3

    move/from16 v22, v4

    invoke-direct/range {v16 .. v22}, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2520
    :goto_0
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v2

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v15, :cond_3

    .line 2521
    iput v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2524
    :cond_3
    iput v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2497
    :cond_4
    invoke-static {v14, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2498
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleV()I

    move-result v7

    .line 2499
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_5

    .line 2500
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;

    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_1

    .line 2502
    :cond_5
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;

    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2504
    :goto_1
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v2

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v15, :cond_6

    .line 2505
    iput v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2508
    :cond_6
    iput v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2481
    :cond_7
    invoke-static {v14, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2482
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleH()I

    move-result v7

    .line 2483
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_8

    .line 2484
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;

    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_2

    .line 2486
    :cond_8
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;

    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2488
    :goto_2
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v2

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v15, :cond_9

    const/4 v1, 0x2

    .line 2489
    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2492
    :cond_9
    iput v13, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2465
    :cond_a
    invoke-static {v14, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2466
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleH()I

    move-result v7

    .line 2467
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_b

    .line 2468
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;

    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_3

    .line 2470
    :cond_b
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;

    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v8, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2472
    :goto_3
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v2

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v15, :cond_c

    const/4 v1, 0x2

    .line 2473
    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2476
    :cond_c
    iput v13, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    :cond_d
    :goto_4
    const/16 v2, 0xb4

    if-eq v1, v13, :cond_17

    if-eq v1, v9, :cond_14

    if-eq v1, v8, :cond_11

    if-eq v1, v7, :cond_e

    goto/16 :goto_9

    .line 2444
    :cond_e
    invoke-static {v14, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2445
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleH()I

    move-result v21

    .line 2446
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_f

    .line 2447
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;

    sget v17, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v18, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v5, v5, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object/from16 v16, v1

    move/from16 v19, v3

    move/from16 v20, v4

    move/from16 v22, v5

    invoke-direct/range {v16 .. v22}, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_5

    .line 2449
    :cond_f
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;

    sget v17, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v18, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v5, v5, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object/from16 v16, v1

    move/from16 v19, v3

    move/from16 v20, v4

    move/from16 v22, v5

    invoke-direct/range {v16 .. v22}, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2451
    :goto_5
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v3

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v2, :cond_10

    .line 2452
    iput v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2455
    :cond_10
    iput v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2428
    :cond_11
    invoke-static {v14, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2429
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleH()I

    move-result v8

    .line 2430
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_12

    .line 2431
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/morphoinc/app/panoramagp31/direction/UpDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_6

    .line 2433
    :cond_12
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/morphoinc/app/panoramagp31/direction/DownDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2435
    :goto_6
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v3

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v2, :cond_13

    .line 2436
    iput v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2439
    :cond_13
    iput v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto/16 :goto_9

    .line 2412
    :cond_14
    invoke-static {v14, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2413
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleV()I

    move-result v8

    .line 2414
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_15

    .line 2415
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_7

    .line 2417
    :cond_15
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2419
    :goto_7
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v3

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v2, :cond_16

    const/4 v1, 0x2

    .line 2420
    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto :goto_9

    .line 2423
    :cond_16
    iput v13, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto :goto_9

    .line 2396
    :cond_17
    invoke-static {v14, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2397
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getScaleV()I

    move-result v8

    .line 2398
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    if-ne v1, v15, :cond_18

    .line 2399
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/morphoinc/app/panoramagp31/direction/RightDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    goto :goto_8

    .line 2401
    :cond_18
    new-instance v1, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;

    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/morphoinc/app/panoramagp31/direction/LeftDirectionFunction;-><init>(IIIIII)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    .line 2403
    :goto_8
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int/2addr v1, v3

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v2, :cond_19

    const/4 v1, 0x2

    .line 2404
    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    goto :goto_9

    .line 2407
    :cond_19
    iput v13, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWarningTextDir:I

    :goto_9
    return-void
.end method

.method private createName(Ljava/lang/String;J)Ljava/lang/String;
    .locals 0

    .line 2140
    new-instance p0, Ljava/util/Date;

    invoke-direct {p0, p2, p3}, Ljava/util/Date;-><init>(J)V

    .line 2141
    new-instance p2, Ljava/text/SimpleDateFormat;

    invoke-direct {p2, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 2142
    invoke-virtual {p2, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private createPreviewImage()V
    .locals 6

    .line 2716
    sget-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PreviewImageSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 2717
    :try_start_0
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    .line 2718
    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCurOrientation:I

    const/16 v3, 0x5a

    const/4 v4, 0x0

    if-eq v2, v3, :cond_1

    const/16 v3, 0x10e

    if-eq v2, v3, :cond_0

    int-to-float v2, v2

    .line 2720
    iget v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-virtual {v1, v2, v3, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_0

    :cond_0
    rsub-int v2, v2, 0x168

    int-to-float v2, v2

    .line 2727
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 2728
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v2, v2

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_1
    rsub-int v2, v2, 0x168

    int-to-float v2, v2

    .line 2723
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 2724
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v2, v2

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 2731
    :goto_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 2732
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewScrollOffset:Landroid/graphics/PointF;

    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 2733
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 2734
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    const-string v1, "panwei"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createPreviewImage, w= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", h= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    .line 2735
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",scroll_x = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewScrollOffset:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", scroll_y = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewScrollOffset:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", bit_x = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", bit_y = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", scale = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2734
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2738
    :cond_2
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_3

    .line 2739
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmapCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 2741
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

.method private decideDirection(Lcom/morphoinc/app/sdk/CaptureImage;)Z
    .locals 2

    .line 2275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "decideDirection, mEngineState :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2276
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "decideDirection mMorphoPanoramaGP is null!!"

    .line 2277
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2281
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->addAttachQueue(Lcom/morphoinc/app/sdk/CaptureImage;)V

    .line 2282
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDecideRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    if-nez p1, :cond_1

    .line 2283
    new-instance p1, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    invoke-direct {p1, p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDecideRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    .line 2284
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private destroyEngine()V
    .locals 2

    .line 2945
    sget-object v0, Lcom/morphoinc/app/panoramagp31/CameraConstants;->EngineSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2946
    :try_start_0
    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    const/4 v1, -0x1

    .line 2947
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    .line 2948
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private encodeNv21([BIII)[B
    .locals 6

    .line 2125
    :try_start_0
    new-instance p0, Landroid/graphics/YuvImage;

    const/16 v2, 0x11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    .line 2127
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2128
    new-instance p4, Landroid/graphics/Rect;

    const/4 v0, 0x0

    invoke-direct {p4, v0, v0, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 p2, 0x64

    invoke-virtual {p0, p4, p2, p1}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    .line 2129
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 2130
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 2134
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private finishEngine()V
    .locals 6

    .line 2930
    sget-object v0, Lcom/morphoinc/app/panoramagp31/CameraConstants;->EngineSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 2931
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2932
    monitor-exit v0

    return-void

    .line 2935
    :cond_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    invoke-interface {v1}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->finish()I

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "CAM_WidePanoModule"

    .line 2937
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "MorphoPanoramaGP3.finish error ret:0x%08X"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const/4 v1, 0x7

    .line 2939
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    .line 2941
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private getBaseAspect()I
    .locals 2

    .line 2308
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "CAM_WidePanoModule"

    const-string v0, "getBaseAspect, SettingsManager == null, return"

    .line 2309
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2312
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getPhysicalSize(I)Landroid/util/SizeF;

    move-result-object v0

    .line 2313
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    invoke-virtual {v1, p0}, Lcom/android/camera/SettingsManager;->getActiveArraySize(I)Landroid/graphics/Rect;

    move-result-object p0

    .line 2314
    invoke-virtual {v0}, Landroid/util/SizeF;->getWidth()F

    move-result v1

    invoke-virtual {v0}, Landroid/util/SizeF;->getHeight()F

    move-result v0

    invoke-static {v1, v0}, Lcom/android/camera/util/CameraUtil;->getAspectTableIndex(FF)I

    move-result v0

    .line 2315
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    invoke-static {v1, p0}, Lcom/android/camera/util/CameraUtil;->getAspectTableIndex(FF)I

    move-result p0

    if-ne v0, p0, :cond_1

    return v0

    :cond_1
    return p0
.end method

.method private getBestPicSize(Ljava/util/List;F)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;F)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 1967
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x78

    .line 1971
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    .line 1972
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    .line 1973
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v2, v3

    int-to-float v1, v1

    div-float/2addr v2, v1

    sub-float/2addr v2, p2

    .line 1975
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    return-object v0

    :cond_3
    return-object p0
.end method

.method private getBestPreviewSize(Ljava/util/List;F)Landroid/util/Size;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Size;",
            ">;F)",
            "Landroid/util/Size;"
        }
    .end annotation

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 1952
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    .line 1953
    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 1954
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v2, v3

    int-to-float v1, v1

    div-float/2addr v2, v1

    sub-float/2addr v2, p2

    .line 1956
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3f50624dd2f1a9fcL    # 0.001

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    return-object v0

    :cond_2
    return-object p0
.end method

.method private getDevAfMode()I
    .locals 0

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method private getScaleH()I
    .locals 3

    .line 2384
    sget v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v0, v1

    .line 2385
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    .line 2386
    :cond_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    .line 2387
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    add-int/2addr p0, v1

    const/4 v2, 0x1

    sub-int/2addr p0, v2

    div-int/2addr p0, v1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private getScaleV()I
    .locals 3

    .line 2377
    sget v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v0, v1

    .line 2378
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    .line 2379
    :cond_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    .line 2380
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    add-int/2addr p0, v1

    const/4 v2, 0x1

    sub-int/2addr p0, v2

    div-int/2addr p0, v1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private initAttachQueue()V
    .locals 1

    .line 2347
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 2348
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAttachImageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/morphoinc/app/sdk/CaptureImage;

    if-eqz v0, :cond_0

    .line 2350
    invoke-virtual {v0}, Lcom/morphoinc/app/sdk/CaptureImage;->close()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private initPanoEngineer()V
    .locals 17

    move-object/from16 v0, p0

    .line 2180
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    const/4 v2, 0x0

    iput v2, v1, Lcom/morphoinc/app/sdk/InitParam;->direction:I

    .line 2181
    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    iput v3, v1, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    .line 2182
    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    iput v3, v1, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    .line 2185
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    invoke-virtual {v1, v4}, Lcom/android/camera/SettingsManager;->getSensorOrientation(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/16 v1, 0x5a

    .line 2186
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getBaseAspect()I

    move-result v4

    iput v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorAspectIndex:I

    .line 2187
    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleH:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    const/4 v6, 0x1

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    if-eqz v4, :cond_1

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleV:F

    cmpl-float v4, v4, v5

    if-nez v4, :cond_6

    .line 2188
    :cond_1
    sget v4, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    int-to-float v4, v4

    sget v9, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    int-to-float v9, v9

    invoke-static {v4, v9}, Lcom/android/camera/util/CameraUtil;->getAspectTableIndex(FF)I

    move-result v4

    .line 2189
    iget v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorAspectIndex:I

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    invoke-static {v9, v4, v10}, Lcom/android/camera/util/CameraUtil;->getRatios(II[F)V

    .line 2193
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v4, :cond_5

    .line 2194
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    iget v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    invoke-virtual {v4, v10}, Lcom/android/camera/SettingsManager;->getPhysicalSize(I)Landroid/util/SizeF;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 2195
    invoke-virtual {v4}, Landroid/util/SizeF;->getWidth()F

    move-result v10

    goto :goto_1

    :cond_2
    move v10, v5

    :goto_1
    if-eqz v4, :cond_3

    .line 2196
    invoke-virtual {v4}, Landroid/util/SizeF;->getHeight()F

    move-result v5

    .line 2197
    :cond_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    iget v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    invoke-virtual {v4, v11}, Lcom/android/camera/SettingsManager;->getFocalLengths(I)[F

    move-result-object v4

    if-eqz v4, :cond_4

    .line 2198
    aget v9, v4, v2

    :cond_4
    move v4, v5

    move v5, v10

    goto :goto_2

    :cond_5
    move v4, v5

    .line 2200
    :goto_2
    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    aget v10, v10, v2

    mul-float/2addr v5, v10

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v9, v10

    div-float/2addr v5, v9

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->atan(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v10

    mul-double/2addr v10, v7

    double-to-float v5, v10

    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleH:F

    .line 2201
    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    aget v5, v5, v6

    mul-float/2addr v4, v5

    div-float/2addr v4, v9

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->atan(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    mul-double/2addr v4, v7

    double-to-float v4, v4

    iput v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleV:F

    .line 2203
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initPanoEngineer  mViewAngleH="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleH:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " mViewAngleV="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleV:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " ratiox="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    aget v5, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " ratioy="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    aget v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "CAM_WidePanoModule"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2204
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleH:F

    float-to-double v9, v9

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v9, v11

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v9, v13

    const-wide v15, 0x4066800000000000L    # 180.0

    div-double/2addr v9, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->tan(D)D

    move-result-wide v9

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    aget v3, v3, v2

    float-to-double v2, v3

    mul-double/2addr v9, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->atan(D)D

    move-result-wide v2

    mul-double/2addr v2, v7

    mul-double/2addr v2, v15

    div-double/2addr v2, v13

    iput-wide v2, v4, Lcom/morphoinc/app/sdk/InitParam;->aovx:D

    .line 2205
    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleV:F

    float-to-double v3, v3

    mul-double/2addr v3, v11

    mul-double/2addr v3, v13

    div-double/2addr v3, v15

    invoke-static {v3, v4}, Ljava/lang/Math;->tan(D)D

    move-result-wide v3

    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->ratios:[F

    aget v9, v9, v6

    float-to-double v9, v9

    mul-double/2addr v3, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    mul-double/2addr v3, v7

    mul-double/2addr v3, v15

    div-double/2addr v3, v13

    iput-wide v3, v2, Lcom/morphoinc/app/sdk/InitParam;->aovy:D

    .line 2207
    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    .line 2208
    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v2}, Lcom/android/camera/util/CameraUtil;->getDisplayRotation(Landroid/app/Activity;)I

    move-result v2

    .line 2209
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCurOrientation:I

    add-int/2addr v7, v2

    add-int/2addr v4, v7

    add-int/lit16 v4, v4, 0x168

    rem-int/lit16 v4, v4, 0x168

    iput v4, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    .line 2210
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initPanoEngineer  aovx="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget-wide v7, v4, Lcom/morphoinc/app/sdk/InitParam;->aovx:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " aovy="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget-wide v7, v4, Lcom/morphoinc/app/sdk/InitParam;->aovy:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, ", orientation = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", output_rotation = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", degrees = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_9

    const/16 v2, 0xb4

    if-eq v1, v2, :cond_8

    const/16 v2, 0x10e

    if-eq v1, v2, :cond_7

    const/4 v2, 0x0

    goto :goto_3

    :cond_7
    const/4 v2, 0x3

    goto :goto_3

    :cond_8
    const/4 v2, 0x2

    goto :goto_3

    :cond_9
    move v2, v6

    .line 2220
    :goto_3
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iput v2, v1, Lcom/morphoinc/app/sdk/InitParam;->sensor_rotation:I

    .line 2222
    new-instance v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;

    iget-object v2, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Impl;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    .line 2223
    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    const-string v3, "YVU420_SEMIPLANAR"

    iput-object v3, v2, Lcom/morphoinc/app/sdk/InitParam;->input_format:Ljava/lang/String;

    .line 2224
    iput-object v3, v2, Lcom/morphoinc/app/sdk/InitParam;->output_format:Ljava/lang/String;

    .line 2225
    sget v3, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    float-to-double v3, v3

    iput-wide v3, v2, Lcom/morphoinc/app/sdk/InitParam;->goal_angle:D

    .line 2226
    invoke-direct {v0, v1, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initializeEngine(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;Lcom/morphoinc/app/sdk/InitParam;)V

    return-void
.end method

.method private initPreference()V
    .locals 3

    .line 1887
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050079

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSupportLand:Z

    .line 1888
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050076

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSupport5M:Z

    const/4 v0, 0x0

    .line 1890
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCaptureState:I

    .line 1891
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Mode()Z

    move-result v2

    invoke-static {v1, v2}, Lcom/android/camera/CameraHolder;->setCamera2Mode(Landroid/content/Context;Z)V

    .line 1892
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v1

    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    .line 1893
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0066

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPanoBrandType:I

    .line 1894
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050057

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewNv12:Z

    .line 1895
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    const-string v0, "persist.sys.exif.model"

    .line 1896
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleStr:Ljava/lang/String;

    .line 1897
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ro.product.model"

    .line 1898
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleStr:Ljava/lang/String;

    :cond_0
    const-string v0, "ro.product.manufacturer"

    .line 1900
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleTagMake:Ljava/lang/String;

    return-void
.end method

.method private initWideAnglePanoramaUI()V
    .locals 2

    .line 1904
    new-instance v0, Lcom/android/camera/WideAnglePanoramaUI;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p0}, Lcom/android/camera/WideAnglePanoramaUI;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    .line 1905
    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->init()V

    return-void
.end method

.method private initializeEngine(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;Lcom/morphoinc/app/sdk/InitParam;)V
    .locals 2

    .line 2244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initializeEngine, begin mEngineState :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2247
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanoramaGPEngineCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaEngineCallback;

    invoke-interface {p1, p2, v0}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->init(Lcom/morphoinc/app/sdk/InitParam;Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;)I

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "initializeEngine, FAILED"

    .line 2249
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    .line 2250
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 2252
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    :goto_0
    return-void
.end method

.method private isUndefinedDirection(I)Z
    .locals 1

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :cond_1
    :goto_0
    return p0
.end method

.method private onCaptureStart()V
    .locals 6

    const-string v0, "onCaptureStart + "

    const-string v1, "CAM_WidePanoModule"

    .line 1987
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1988
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->startPreviewDataCallback()V

    .line 1989
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/android/camera/CaptureModule;->mWideTakingPicture:Z

    .line 1990
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 1991
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 1994
    invoke-direct {p0, v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setTakePictureVisible(Z)V

    .line 1995
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v4, "pref_pano_capture_key"

    const-string v5, "on"

    invoke-virtual {v0, v4, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1996
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->onStartCapture()V

    .line 1997
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSaveProcess:I

    .line 1998
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initPanoEngineer()V

    .line 1999
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initAttachQueue()V

    .line 2000
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setPanoCaptureSts(Z)V

    const-string v0, "onCaptureStart - "

    .line 2001
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2002
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->keepScreenOn()V

    return-void
.end method

.method private onCaptureStop(ZZ)V
    .locals 6

    const-string v0, "onCaptureStop + "

    const-string v1, "CAM_WidePanoModule"

    .line 2006
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2007
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCaptureStop process "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "aborted "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2008
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/android/camera/CaptureModule;->mWideTakingPicture:Z

    .line 2009
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 2010
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 2011
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v4, "pref_pano_capture_key"

    const-string v5, "off"

    invoke-virtual {v0, v4, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2012
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setPanoCaptureSts(Z)V

    .line 2013
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->onStopCapture()V

    if-eqz p1, :cond_0

    .line 2015
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    xor-int/lit8 p1, p2, 0x1

    .line 2016
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->stopPanoProcess(Z)V

    .line 2017
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->uninitPanoEngineer()V

    .line 2019
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->stopPreviewDataCallback()V

    .line 2020
    invoke-direct {p0, v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setTakePictureVisible(Z)V

    .line 2021
    invoke-direct {p0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setGuideViewVisible(Z)V

    const/4 p1, -0x1

    .line 2022
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPanoStatus:I

    .line 2023
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->keepScreenOnAwhile()V

    const-string p0, "onCaptureStop - "

    .line 2024
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private registerSensorListener()V
    .locals 4

    .line 2906
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v1, -0x1

    .line 2907
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v0

    .line 2908
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/Sensor;

    .line 2909
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1

    .line 2910
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mGyroscope:Landroid/hardware/Sensor;

    .line 2912
    :cond_1
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    move-result v1

    const/16 v2, 0x10

    if-ne v1, v2, :cond_0

    .line 2913
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mGyroscopeUncalibrated:Landroid/hardware/Sensor;

    goto :goto_0

    .line 2917
    :cond_2
    new-instance v0, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;

    invoke-direct {v0}, Lcom/morphoinc/app/panoramagp31/GyroscopeRoundDetector;-><init>()V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mRoundDetector:Lcom/morphoinc/app/panoramagp31/RoundDetector;

    .line 2918
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mGyroscope:Landroid/hardware/Sensor;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 2919
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {p0, v0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_1

    .line 2920
    :cond_3
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mGyroscopeUncalibrated:Landroid/hardware/Sensor;

    if-eqz v1, :cond_4

    .line 2921
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {p0, v0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_4
    :goto_1
    return-void
.end method

.method private releaseImageBitmap()V
    .locals 3

    .line 2745
    sget-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PreviewImageSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 2746
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Lcom/android/camera/WideAnglePanoramaUI;->setPreviewDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2747
    :cond_0
    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewBitmap:Landroid/graphics/Bitmap;

    .line 2748
    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmap:Landroid/graphics/Bitmap;

    .line 2749
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private removePreviewDataCallback()V
    .locals 0

    .line 2035
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->removePreviewCallback()V

    return-void
.end method

.method private runOnUiThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 2983
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "runOnUiThread, mActivity = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2984
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private saveNotPanoramaPicture()Z
    .locals 8

    .line 2849
    sget-object v0, Lcom/morphoinc/app/panoramagp31/CameraConstants;->EngineSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    .line 2850
    :try_start_0
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setAttachExit()V

    .line 2852
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 2853
    invoke-direct {p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setGuideViewVisible(Z)V

    .line 2854
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    invoke-interface {v3, v7, v4, v5, v6}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;ID)I

    move-result v3

    if-eqz v3, :cond_0

    const-string v4, "CAM_WidePanoModule"

    .line 2856
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "MorphoPanoramaGP3.end error ret:0x%08X"

    new-array v7, v2, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v7, v1

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2859
    :cond_0
    new-instance v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$1;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    invoke-direct {p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2865
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private savePanorama([BIII)Landroid/net/Uri;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    const-string v13, "CAM_WidePanoModule"

    const-string v14, "http://ns.google.com/photos/1.0/panorama/"

    const/4 v0, 0x0

    if-eqz v9, :cond_7

    if-eqz p4, :cond_0

    const/4 v2, 0x0

    move v7, v2

    goto :goto_0

    :cond_0
    move/from16 v7, p4

    .line 2041
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    .line 2042
    iget-object v2, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2043
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1202d9

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    .line 2042
    invoke-direct {v1, v2, v3, v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->createName(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v3

    const-string v2, "jpeg"

    .line 2045
    invoke-static {v3, v2}, Lcom/android/camera/Storage;->generateFilepath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2046
    invoke-static {v3, v2}, Lcom/android/camera/Storage;->generateDbFilepath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 2048
    iget-object v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mLocationManager:Lcom/android/camera/LocationManager;

    if-nez v2, :cond_1

    .line 2049
    iget-object v2, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getLocationManager()Lcom/android/camera/LocationManager;

    move-result-object v2

    iput-object v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mLocationManager:Lcom/android/camera/LocationManager;

    .line 2052
    :cond_1
    iget-object v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mLocationManager:Lcom/android/camera/LocationManager;

    if-eqz v2, :cond_2

    .line 2053
    invoke-virtual {v2}, Lcom/android/camera/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v0

    :cond_2
    if-nez v0, :cond_3

    .line 2057
    iget-object v0, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getLastLocation()Landroid/location/Location;

    move-result-object v0

    :cond_3
    move-object v6, v0

    .line 2060
    new-instance v8, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v8}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    .line 2062
    :try_start_0
    invoke-virtual {v8, v9}, Lcom/android/camera/exif/ExifInterface;->readExif([B)V

    .line 2063
    iget-object v0, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleTagMake:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "motorola"

    .line 2064
    iput-object v0, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleTagMake:Ljava/lang/String;

    .line 2066
    :cond_4
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_MAKE:I

    iget-object v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleTagMake:Ljava/lang/String;

    invoke-virtual {v8, v0, v2}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v0

    .line 2069
    invoke-virtual {v8, v0}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 2070
    iget-object v0, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleStr:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "penangf"

    .line 2071
    iput-object v0, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleStr:Ljava/lang/String;

    .line 2073
    :cond_5
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_MODEL:I

    iget-object v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mModuleStr:Ljava/lang/String;

    invoke-virtual {v8, v0, v2}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v0

    .line 2076
    invoke-virtual {v8, v0}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 2077
    iget-wide v10, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    invoke-virtual {v8, v10, v11}, Lcom/android/camera/exif/ExifInterface;->addGpsDateTimeStampTag(J)Z

    .line 2078
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME:I

    iget-wide v10, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    .line 2079
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    .line 2078
    invoke-virtual {v8, v0, v10, v11, v2}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 2080
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME_DIGITIZED:I

    iget-wide v10, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    .line 2081
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    .line 2080
    invoke-virtual {v8, v0, v10, v11, v2}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 2082
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_DATE_TIME_ORIGINAL:I

    iget-wide v10, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    .line 2083
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    .line 2082
    invoke-virtual {v8, v0, v10, v11, v2}, Lcom/android/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 2087
    invoke-static {v6, v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->writeLocation(Landroid/location/Location;Lcom/android/camera/exif/ExifInterface;)V

    .line 2088
    invoke-static {}, Lcom/android/camera/Storage;->initStorageDir()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 2090
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot set exif for create "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2092
    :goto_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    .line 2093
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get save path = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get db path = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2095
    iget-object v2, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mContentResolver:Landroid/content/ContentResolver;

    iget-wide v4, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTimeTaken:J

    const-string v12, "jpeg"

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    invoke-static/range {v2 .. v12}, Lcom/android/camera/Storage;->addImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIILjava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 2097
    iget v0, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSaveProcess:I

    if-nez v0, :cond_6

    .line 2098
    invoke-static {}, Lcom/android/camera/util/XmpUtil;->createXMPMeta()Lcom/adobe/xmp/XMPMeta;

    move-result-object v0

    .line 2099
    iget v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    mul-int/lit8 v3, p3, 0x3

    sub-int v4, v1, p2

    .line 2101
    div-int/lit8 v4, v4, 0x2

    sub-int v5, v3, p3

    .line 2102
    div-int/lit8 v5, v5, 0x2

    :try_start_1
    const-string v6, "UsePanoramaViewer"

    .line 2104
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v14, v6, v7}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "ProjectionType"

    const-string v7, "equirectangular"

    .line 2105
    invoke-interface {v0, v14, v6, v7}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "CroppedAreaImageWidthPixels"

    .line 2106
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v14, v6, v7}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "CroppedAreaImageHeightPixels"

    .line 2107
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v14, v6, v7}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "FullPanoWidthPixels"

    .line 2108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v14, v6, v1}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "FullPanoHeightPixels"

    .line 2109
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v14, v1, v3}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "CroppedAreaLeftPixels"

    .line 2110
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v14, v1, v3}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "CroppedAreaTopPixels"

    .line 2111
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v14, v1, v3}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2112
    invoke-static {v15, v0}, Lcom/android/camera/util/XmpUtil;->writeXMPMeta(Ljava/lang/String;Lcom/adobe/xmp/XMPMeta;)Z
    :try_end_1
    .catch Lcom/adobe/xmp/XMPException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    const-string v1, "zh1010 create XMPMeta error"

    .line 2114
    invoke-static {v13, v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2115
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    :goto_2
    return-object v2

    :cond_7
    return-object v0
.end method

.method private setAttachExit()V
    .locals 1

    .line 2369
    sget-object v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->sAttachExit:Lcom/morphoinc/app/sdk/CaptureImage;

    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->addAttachQueue(Lcom/morphoinc/app/sdk/CaptureImage;)V

    return-void
.end method

.method private setGuideViewVisible(Z)V
    .locals 2

    .line 2952
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGuideViewVisible, status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x3f6

    const/16 v1, 0x3f5

    if-eqz p1, :cond_0

    .line 2954
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2955
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 2957
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2958
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2959
    :cond_1
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2960
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2961
    :cond_2
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x451

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2962
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2963
    :cond_3
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x452

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2964
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2966
    :cond_4
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x3f7

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2967
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x3f8

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2968
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x453

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2969
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x454

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2970
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x3ec

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2971
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x3eb

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2972
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 v0, 0x3f3

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2973
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/16 p1, 0x3f4

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_0
    return-void
.end method

.method private setPreviewGesterEnable(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method private setTakePictureVisible(Z)V
    .locals 2

    .line 2162
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, p1}, Lcom/android/camera/CameraActivity;->setThumbnailImageVisible(Z)V

    .line 2164
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 2165
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->firstLines:Ljava/util/List;

    const/16 v1, 0x32

    .line 2166
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2167
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    :cond_0
    return-void
.end method

.method private startEngine()Z
    .locals 4

    .line 2257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startEngine, mEngineState :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2258
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setNullDirectionFunction()V

    .line 2259
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string p0, "startEngine. mMorphoPanoramaGP is null!!"

    .line 2260
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 2265
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    invoke-interface {v0}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->start()I

    move-result v0

    if-eqz v0, :cond_1

    .line 2267
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMorphoPanoramaGP.start error ret:"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_1
    const/4 v0, 0x2

    .line 2270
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    const/4 p0, 0x1

    return p0
.end method

.method private stopPanoProcess(Z)V
    .locals 2

    const-string v0, "CAM_WidePanoModule"

    const-string v1, "PanoProcessStop"

    .line 2978
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2979
    invoke-virtual {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->requestSaveProcess(Z)Z

    return-void
.end method

.method private uninitPanoEngineer()V
    .locals 2

    .line 2230
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDecideRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDecideRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    .line 2231
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    if-eqz v0, :cond_1

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;

    .line 2232
    :cond_1
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    if-eqz v0, :cond_2

    .line 2233
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->finishEngine()V

    .line 2234
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->destroyEngine()V

    :cond_2
    return-void
.end method

.method private unregisterSensorListener()V
    .locals 1

    .line 2926
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mRoundDetector:Lcom/morphoinc/app/panoramagp31/RoundDetector;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method private updateFocusMode(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 1628
    :cond_0
    :try_start_0
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1629
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1630
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CAM_WidePanoModule"

    if-eqz p2, :cond_1

    .line 1632
    :try_start_1
    iget-boolean p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAeLockSupported:Z

    if-eqz p0, :cond_2

    const-string p0, "updateFocusMode1 : "

    .line 1633
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1634
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1635
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1638
    :cond_1
    iget-boolean p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mAeLockSupported:Z

    if-eqz p0, :cond_2

    const-string p0, "updateFocusMode2 : "

    .line 1639
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1640
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1641
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1645
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method private updatedOrientation(I)V
    .locals 3

    .line 2326
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotation(Landroid/app/Activity;)I

    move-result v0

    add-int/2addr p1, v0

    .line 2327
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCurOrientation:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x2d

    .line 2330
    div-int/lit8 v0, v0, 0x5a

    mul-int/lit8 v0, v0, 0x5a

    rem-int/lit16 v0, v0, 0x168

    add-int/lit8 v1, p1, 0x2d

    .line 2331
    div-int/lit8 v1, v1, 0x5a

    mul-int/lit8 v1, v1, 0x5a

    rem-int/lit16 v1, v1, 0x168

    if-eq v0, v1, :cond_1

    sub-int v0, p1, v0

    .line 2333
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    add-int/lit8 p1, p1, 0x2d

    .line 2339
    div-int/lit8 p1, p1, 0x5a

    mul-int/lit8 p1, p1, 0x5a

    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCurOrientation:I

    :cond_2
    return-void
.end method

.method private static writeLocation(Landroid/location/Location;Lcom/android/camera/exif/ExifInterface;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 2151
    :cond_0
    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/android/camera/exif/ExifInterface;->addGpsTags(DD)Z

    .line 2152
    sget v0, Lcom/android/camera/exif/ExifInterface;->TAG_GPS_PROCESSING_METHOD:I

    invoke-virtual {p0}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    const-string v0, "applySettingsToCameraDevice +"

    const-string v1, "CAM_WidePanoModule"

    .line 1727
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    .line 1731
    :cond_0
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_SCENE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1732
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1733
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_pano_capture_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "on"

    .line 1734
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 1735
    invoke-direct {p0, p1, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->updateFocusMode(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1737
    invoke-direct {p0, p1, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->updateFocusMode(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V

    :goto_0
    const-string p0, "applySettingsToCameraDevice -"

    .line 1739
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public doPrePanoramaPreview()V
    .locals 12

    .line 2555
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    invoke-virtual {v0}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->getScale()I

    move-result v0

    .line 2556
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->getPreviewSize()Landroid/util/Size;

    move-result-object v1

    .line 2557
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v3, v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "previewSize %dx%d, scale %d"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "CAM_WidePanoModule"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2558
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    invoke-virtual {v0}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->getDirection()I

    move-result v4

    .line 2559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "direction--->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mmmm"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x3f4ccccd    # 0.8f

    const/4 v3, 0x2

    const/4 v5, 0x3

    if-eq v4, v5, :cond_1

    if-ne v4, v3, :cond_0

    goto :goto_0

    .line 2564
    :cond_0
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v6

    iput v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    .line 2565
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    goto :goto_1

    .line 2561
    :cond_1
    :goto_0
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    .line 2562
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    .line 2568
    :goto_1
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v6

    iput v6, v0, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    .line 2569
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v6

    iput v6, v0, Lcom/morphoinc/app/sdk/InitParam;->preview_img_height:I

    .line 2570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getPreviewSize()--->"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2573
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    .line 2574
    new-instance v1, Landroid/util/Size;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v0}, Landroid/util/Size;-><init>(II)V

    .line 2578
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v0, v0, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const/16 v2, 0xb4

    const/4 v6, 0x0

    if-eqz v0, :cond_7

    if-ne v0, v2, :cond_2

    goto/16 :goto_3

    :cond_2
    const-wide v7, 0x406b800000000000L    # 220.0

    .line 2609
    iput-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    if-eq v4, v5, :cond_5

    if-ne v4, v3, :cond_3

    goto :goto_2

    .line 2623
    :cond_3
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v0

    .line 2624
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-double v7, v1

    iget-wide v9, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    mul-double/2addr v7, v9

    sget v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    float-to-double v9, v1

    div-double/2addr v7, v9

    .line 2625
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    mul-int/2addr v1, v0

    int-to-double v9, v1

    div-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int v1, v7

    int-to-float v3, v1

    .line 2626
    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v5, v5

    div-float/2addr v3, v5

    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    .line 2627
    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    mul-int/2addr v5, v2

    int-to-float v2, v5

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    div-float/2addr v2, v5

    float-to-double v7, v2

    iput-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    if-nez v4, :cond_4

    .line 2629
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    int-to-float v5, v0

    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v7, v7

    mul-float/2addr v3, v7

    sub-float/2addr v5, v3

    invoke-virtual {v2, v5, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 2630
    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    int-to-double v2, v2

    iget-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    sub-double/2addr v2, v7

    iput-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    goto/16 :goto_6

    .line 2632
    :cond_4
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    invoke-virtual {v2, v6, v6}, Landroid/graphics/PointF;->set(FF)V

    goto/16 :goto_6

    .line 2611
    :cond_5
    :goto_2
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    .line 2612
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-double v7, v0

    iget-wide v9, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    mul-double/2addr v7, v9

    sget v0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    float-to-double v9, v0

    div-double/2addr v7, v9

    .line 2613
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    mul-int/2addr v0, v1

    int-to-double v9, v0

    div-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int v0, v7

    int-to-float v5, v0

    .line 2614
    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v7, v7

    div-float/2addr v5, v7

    iput v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    .line 2615
    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    mul-int/2addr v7, v2

    int-to-float v2, v7

    sget v7, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    div-float/2addr v2, v7

    float-to-double v7, v2

    iput-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    if-ne v4, v3, :cond_6

    .line 2617
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    int-to-float v3, v1

    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v7, v7

    mul-float/2addr v5, v7

    sub-float/2addr v3, v5

    invoke-virtual {v2, v6, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 2618
    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    int-to-double v2, v2

    iget-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    sub-double/2addr v2, v7

    iput-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    goto/16 :goto_6

    .line 2620
    :cond_6
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    invoke-virtual {v2, v6, v6}, Landroid/graphics/PointF;->set(FF)V

    goto/16 :goto_6

    :cond_7
    :goto_3
    const-wide/high16 v7, 0x406e000000000000L    # 240.0

    .line 2579
    iput-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    if-eq v4, v5, :cond_a

    if-ne v4, v3, :cond_8

    goto :goto_5

    .line 2593
    :cond_8
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v0

    .line 2594
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-double v7, v1

    iget-wide v9, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    mul-double/2addr v7, v9

    sget v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    float-to-double v9, v1

    div-double/2addr v7, v9

    .line 2595
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    mul-int/2addr v1, v0

    int-to-double v9, v1

    div-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int v1, v7

    int-to-float v3, v1

    .line 2596
    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v5, v5

    div-float/2addr v3, v5

    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    .line 2597
    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    mul-int/2addr v5, v2

    int-to-float v2, v5

    sget v5, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    div-float/2addr v2, v5

    float-to-double v7, v2

    iput-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    if-nez v4, :cond_9

    .line 2599
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    int-to-float v5, v0

    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v7, v7

    mul-float/2addr v3, v7

    sub-float/2addr v5, v3

    invoke-virtual {v2, v6, v5}, Landroid/graphics/PointF;->set(FF)V

    .line 2600
    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    int-to-double v2, v2

    iget-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    sub-double/2addr v2, v7

    iput-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    goto :goto_4

    .line 2602
    :cond_9
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    invoke-virtual {v2, v6, v6}, Landroid/graphics/PointF;->set(FF)V

    :goto_4
    move v11, v1

    move v1, v0

    move v0, v11

    goto :goto_6

    .line 2581
    :cond_a
    :goto_5
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v0

    .line 2582
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-double v7, v1

    iget-wide v9, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitAngle:D

    mul-double/2addr v7, v9

    sget v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    float-to-double v9, v1

    div-double/2addr v7, v9

    .line 2583
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    mul-int/2addr v1, v0

    int-to-double v9, v1

    div-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int v1, v7

    int-to-float v3, v1

    .line 2584
    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v7, v7

    div-float/2addr v3, v7

    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    .line 2585
    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    mul-int/2addr v7, v2

    int-to-float v2, v7

    sget v7, Lcom/android/camera/WideAnglePanoramaModuleProxy;->GOAL_ANGLE:F

    div-float/2addr v2, v7

    float-to-double v7, v2

    iput-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    if-ne v4, v5, :cond_b

    .line 2587
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    int-to-float v5, v0

    iget v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v7, v7

    mul-float/2addr v3, v7

    sub-float/2addr v5, v3

    invoke-virtual {v2, v5, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 2588
    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    int-to-double v2, v2

    iget-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    sub-double/2addr v2, v7

    iput-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewLimitPos:D

    goto :goto_6

    .line 2590
    :cond_b
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawBitmapOffset:Landroid/graphics/PointF;

    invoke-virtual {v2, v6, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 2636
    :goto_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PanoramaPreview, fit_preview_width = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", fit_preview_height = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "panwei"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2637
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_c

    .line 2639
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmapCanvas:Landroid/graphics/Canvas;

    .line 2640
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitBitmapPaint:Landroid/graphics/Paint;

    .line 2641
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 2643
    :cond_c
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    .line 2644
    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCurOrientation:I

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_e

    const/16 v2, 0x10e

    if-eq v1, v2, :cond_d

    int-to-float v1, v1

    .line 2646
    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v5, v5

    div-float/2addr v5, v3

    invoke-virtual {v0, v1, v2, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_7

    :cond_d
    rsub-int v1, v1, 0x168

    int-to-float v1, v1

    .line 2653
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 2654
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewHeight:I

    int-to-float v1, v1

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_7

    :cond_e
    rsub-int v1, v1, 0x168

    int-to-float v1, v1

    .line 2649
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 2650
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v6, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 2657
    :goto_7
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewFitMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDrawPreviewFitScale:F

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 2659
    new-instance v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxWidth:I

    iget v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMaxHeight:I

    invoke-direct {v0, p0, v4, v1, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;III)V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->detector:Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;

    if-eqz v4, :cond_f

    const/4 v0, 0x1

    if-ne v4, v0, :cond_10

    .line 2661
    :cond_f
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mRoundDetector:Lcom/morphoinc/app/panoramagp31/RoundDetector;

    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget v3, v0, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleH:F

    iget v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewAngleV:F

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->setStartPosition(IIFFZ)V

    .line 2668
    :cond_10
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    iget p0, p0, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    return-void
.end method

.method public getCameraID()I
    .locals 0

    .line 1620
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraId:I

    return p0
.end method

.method public getCurrentGuideViewDirection()I
    .locals 0

    .line 2537
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->getDirection()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getDeviceRotation()I
    .locals 0

    .line 2549
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    if-eqz p0, :cond_0

    iget p0, p0, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "4080x2296"

    return-object p0
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "1920x1080"

    return-object p0
.end method

.method protected getSettingsRowArray()[I
    .locals 5

    .line 1869
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030005

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayKey:[Ljava/lang/String;

    .line 1871
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayWhichRow:[I

    .line 1873
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 1875
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayIcons:[I

    const/4 v1, 0x0

    move v2, v1

    .line 1876
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 1877
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayIcons:[I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1879
    :cond_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1880
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayWhichRow:[I

    return-object p0
.end method

.method public getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;
    .locals 0

    .line 1773
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-object p0
.end method

.method public hasImage()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public init()V
    .locals 3

    .line 1540
    invoke-super {p0}, Lcom/android/camera/ModuleProxyBase;->init()V

    const-string v0, "init +"

    const-string v1, "CAM_WidePanoModule"

    .line 1541
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1542
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initPreference()V

    .line 1543
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mContentResolver:Landroid/content/ContentResolver;

    .line 1544
    new-instance v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPreviewDataCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;

    .line 1545
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->addPreviewDataCallback()V

    .line 1546
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initWideAnglePanoramaUI()V

    .line 1547
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getLocationManager()Lcom/android/camera/LocationManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mLocationManager:Lcom/android/camera/LocationManager;

    const/4 v0, 0x0

    .line 1548
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setPreviewGesterEnable(Z)V

    .line 1549
    new-instance v0, Lcom/android/camera/ui/SpecialCameraPopup;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v2}, Lcom/android/camera/ui/SpecialCameraPopup;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    .line 1550
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->registerSensorListener()V

    const-string p0, "init -"

    .line 1551
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected initPrivateUI()V
    .locals 8

    const-string v0, "initPrivateUI + "

    const-string v1, "CAM_WidePanoModule"

    .line 1748
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 1750
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1751
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 1752
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getSettingsRowArray()[I

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setSettingsRowArray([I)V

    .line 1753
    new-instance v3, Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayKey:[Ljava/lang/String;

    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayWhichRow:[I

    iget-object v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayIcons:[I

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/android/camera/ui/CameraSettingPopupList;-><init>(Landroid/content/Context;[Ljava/lang/String;[I[I)V

    iput-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    .line 1754
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1755
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v4}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    .line 1756
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 1759
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getTextureView()Lcom/android/camera/ui/RoundTextureView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mTextureView:Landroid/view/TextureView;

    const-string p0, "initPrivateUI - "

    .line 1760
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 0

    .line 0
    return-void
.end method

.method public isARrecording()Z
    .locals 0

    .line 2175
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result p0

    :goto_0
    return p0
.end method

.method public isEngineRunning()Z
    .locals 1

    .line 2837
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    if-lez p0, :cond_0

    const/4 v0, 0x5

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isPortraitScreen()Z
    .locals 5

    .line 2543
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mInitParam:Lcom/morphoinc/app/sdk/InitParam;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget v0, v0, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mCameraOrientation:I

    add-int v3, v0, p0

    rem-int/lit16 v3, v3, 0x168

    const/16 v4, 0x5a

    if-eq v3, v4, :cond_0

    add-int/2addr v0, p0

    rem-int/lit16 v0, v0, 0x168

    const/16 p0, 0x10e

    if-ne v0, p0, :cond_1

    :cond_0
    move v2, v1

    :cond_1
    xor-int/lit8 p0, v2, 0x1

    return p0
.end method

.method public needRemoveSettingItems()V
    .locals 0

    .line 0
    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 1852
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1853
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const-string p0, "CAM_WidePanoModule"

    const-string v0, "onBackPressed PANO stop process"

    .line 1854
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1857
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->checkAndPlayPanoSound(Z)V

    .line 1858
    invoke-direct {p0, v2, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onCaptureStop(ZZ)V

    return v2

    :cond_1
    return v1
.end method

.method public onMediaSaved(Landroid/net/Uri;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 5

    .line 1778
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mOritation:I

    .line 1779
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ORIETATION old = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " NEW:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_WidePanoModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1780
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->updatedOrientation(I)V

    if-eq v0, p1, :cond_2

    .line 1782
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mOritation:I

    .line 1783
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    if-eqz v0, :cond_0

    .line 1784
    invoke-virtual {v0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->onOrientationChanged(I)V

    .line 1786
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1787
    iget-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    if-eqz p1, :cond_1

    const-string p0, "PANO stop process"

    .line 1788
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1792
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->checkAndPlayPanoSound(Z)V

    const/4 p1, 0x1

    .line 1793
    iput-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 1794
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1795
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1796
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1797
    invoke-direct {p0, p1, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onCaptureStop(ZZ)V

    :cond_2
    return-void
.end method

.method public onPause()V
    .locals 3

    const-string v0, "onPause +"

    const-string v1, "CAM_WidePanoModule"

    .line 1593
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 1594
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPaused:Z

    const/4 v2, 0x0

    .line 1595
    iput-boolean v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 1596
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    if-eqz v2, :cond_0

    .line 1597
    invoke-virtual {v2}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result v2

    invoke-direct {p0, v2, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onCaptureStop(ZZ)V

    .line 1598
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->onPause()V

    .line 1600
    :cond_0
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    if-eqz p0, :cond_1

    const/4 v0, 0x7

    .line 1601
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    const-string p0, "onPause -"

    .line 1603
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPictureTaken([B)V
    .locals 0

    .line 0
    return-void
.end method

.method public onResume()V
    .locals 1

    const/4 v0, 0x0

    .line 1581
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPaused:Z

    .line 1582
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 1583
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    if-eqz p0, :cond_0

    .line 1584
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->onResume()V

    :cond_0
    return-void
.end method

.method public onSaveImage(Lcom/morphoinc/app/sdk/CaptureImage;)Z
    .locals 4

    .line 2815
    invoke-virtual {p1}, Lcom/morphoinc/app/sdk/CaptureImage;->getImageFormat()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mImageFormat:Ljava/lang/String;

    .line 2816
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImageFormat :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mImageFormat:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mEngineState :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2817
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    const/4 v3, 0x4

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 2830
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->attachInputImage(Lcom/morphoinc/app/sdk/CaptureImage;)Z

    move-result p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    :goto_0
    return v1

    .line 2823
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->startEngine()Z

    move-result v0

    if-nez v0, :cond_3

    return v2

    .line 2826
    :cond_3
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->decideDirection(Lcom/morphoinc/app/sdk/CaptureImage;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v1

    .line 2819
    :cond_5
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->initPanoEngineer()V

    return v2
.end method

.method public onShutterButtonClick()V
    .locals 7

    .line 1659
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onShutterButtonClick +, CaptureSts = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    if-nez v1, :cond_0

    const-string v1, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_WidePanoModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1661
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPaused:Z

    if-eqz v0, :cond_1

    return-void

    .line 1665
    :cond_1
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result v0

    const/4 v2, 0x7

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    .line 1666
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    if-eqz v0, :cond_2

    const-string p0, "PANO stop process"

    .line 1667
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1671
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lcom/android/camera/CaptureModule;->checkAndPlayPanoSound(Z)V

    .line 1672
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 1673
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1674
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const-wide/16 v5, 0x3e8

    invoke-virtual {v0, v2, v5, v6}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1675
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1676
    invoke-direct {p0, v3, v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onCaptureStop(ZZ)V

    goto :goto_1

    .line 1681
    :cond_3
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaUI;->getAnimationStatus()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, -0x1

    .line 1685
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mPanoStatus:I

    .line 1686
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureModule;->checkAndPlayPanoSound(Z)V

    .line 1687
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 1688
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1689
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x258

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1690
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onCaptureStart()V

    :cond_5
    :goto_1
    const-string p0, "onShutterButtonClick -"

    .line 1692
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6
    :goto_2
    const-string p0, "PANO save process"

    .line 1682
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onShutterButtonLongClick()V
    .locals 0

    .line 0
    return-void
.end method

.method public onSingleTapUp(Landroid/view/View;II)V
    .locals 0

    .line 0
    return-void
.end method

.method public onStateCodeToStopCapture(I)V
    .locals 5

    if-nez p1, :cond_2

    .line 2774
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mWideAnglePanoramaUI:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2775
    iget-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    if-eqz p1, :cond_0

    const-string p0, "CAM_WidePanoModule"

    const-string p1, "onStateCodeToStopCapture:PANO stop process"

    .line 2776
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2780
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->checkAndPlayPanoSound(Z)V

    const/4 p1, 0x1

    .line 2781
    iput-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mClickDisable:Z

    .line 2782
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2783
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mViewHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2784
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2785
    invoke-direct {p0, p1, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onCaptureStop(ZZ)V

    :cond_1
    return-void

    .line 2810
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->uninitPanoEngineer()V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 2

    const-string v0, "removePrivateUI + "

    const-string v1, "CAM_WidePanoModule"

    .line 1765
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1766
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    const-string p0, "removePrivateUI - "

    .line 1768
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public requestSaveProcess(Z)Z
    .locals 5

    if-nez p1, :cond_0

    .line 2875
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->saveNotPanoramaPicture()Z

    move-result p0

    return p0

    .line 2879
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    const-string v0, "CAM_WidePanoModule"

    const/4 v1, 0x0

    if-nez p1, :cond_1

    const-string p0, "mMorphoPanoramaGP is null"

    .line 2880
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 2887
    :cond_1
    invoke-direct {p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setGuideViewVisible(Z)V

    const/4 p1, 0x5

    .line 2888
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    .line 2889
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanorama:Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mMorphoPanoramaGPResultCallback:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mRoundDetector:Lcom/morphoinc/app/panoramagp31/RoundDetector;

    invoke-virtual {v3}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree0Base()I

    move-result v3

    int-to-double v3, v3

    invoke-interface {p1, v2, v3, v4}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;D)I

    move-result p1

    if-eqz p1, :cond_2

    .line 2891
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mMorphoPanoramaGP.end error ret:"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    const/4 p1, 0x6

    .line 2894
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mEngineState:I

    .line 2895
    new-instance p1, Lcom/android/camera/WideAnglePanoramaModuleProxy$2;

    invoke-direct {p1, p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$2;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public setNullDirectionFunction()V
    .locals 8

    .line 2373
    new-instance v7, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    sget v1, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_WIDTH:I

    sget v2, Lcom/android/camera/WideAnglePanoramaModuleProxy;->PICTURE_HEIGHT:I

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;-><init>(IIIIII)V

    iput-object v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mDirectionFunction:Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    return-void
.end method

.method protected setSettingsRowArray([I)V
    .locals 0

    .line 1865
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->arrayWhichRow:[I

    return-void
.end method

.method public unInit()V
    .locals 5

    .line 1560
    invoke-super {p0}, Lcom/android/camera/ModuleProxyBase;->unInit()V

    const-string v0, "uninit +"

    const-string v1, "CAM_WidePanoModule"

    .line 1561
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 1562
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->setPreviewGesterEnable(Z)V

    .line 1563
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->removePreviewDataCallback()V

    .line 1564
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->unregisterSensorListener()V

    .line 1565
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 1567
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mExecutor:Ljava/util/concurrent/ExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    invoke-interface {v0, v3, v4, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1569
    :catch_0
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 1570
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    const-string p0, "uninit -"

    .line 1573
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
