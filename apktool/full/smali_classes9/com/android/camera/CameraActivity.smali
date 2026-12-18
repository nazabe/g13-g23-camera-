.class public Lcom/android/camera/CameraActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "CameraActivity.java"

# interfaces
.implements Landroidx/appcompat/app/ActionBar$OnMenuVisibilityListener;
.implements Landroidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener;
.implements Lcom/android/camera/LightSensorManager$LightSensorManagerListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/CameraActivity$MyOrientationEventListener;,
        Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;,
        Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;,
        Lcom/android/camera/CameraActivity$UpdateThumbnailTask;,
        Lcom/android/camera/CameraActivity$ShowBlurTask;,
        Lcom/android/camera/CameraActivity$MyBackgroundHandler;,
        Lcom/android/camera/CameraActivity$MainHandler;,
        Lcom/android/camera/CameraActivity$SimpleModeContentObserver;,
        Lcom/android/camera/CameraActivity$OnStorageUpdateDoneListener;,
        Lcom/android/camera/CameraActivity$RestoreSettingsThread;,
        Lcom/android/camera/CameraActivity$MusicInfo;,
        Lcom/android/camera/CameraActivity$LcdBrightnessContentObserver;,
        Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;,
        Lcom/android/camera/CameraActivity$InitSettingsManagerThread;,
        Lcom/android/camera/CameraActivity$CircularDrawable;
    }
.end annotation


# static fields
.field public static final ACTION_IMAGE_CAPTURE_SECURE:Ljava/lang/String; = "android.media.action.IMAGE_CAPTURE_SECURE"

.field public static final ACTION_TRIM_VIDEO:Ljava/lang/String; = "com.android.camera.action.TRIM"

.field private static final ANIM_DURATION:I = 0xe6

.field private static final AUTHORITY:Ljava/lang/String; = "com.hmct.userexperienceprogram.datacollection"

.field private static final AUTO_TEST_INTENT:Ljava/lang/String; = "com.android.camera.autotest"

.field private static final BASE_PATH:Ljava/lang/String;

.field private static final BATTERY_TEMPERATURE_COLD:I = 0x0

.field private static final BATTERY_TEMPERATURE_HOT:I = 0x2

.field private static final BATTERY_TEMPERATURE_WARM:I = 0x1

.field private static final BATTERY_TO_FLASH:I = 0xf

.field private static final BATTERY_VAULE_TO_LOWER:I = 0xa

.field private static final BATTERY_VAULE_TO_LOWEST:I = 0x5

.field private static final CAMERA_FINISH_MSG:I = 0xd1

.field private static final CAMERA_GUESTURE_MSG:I = 0xd2

.field private static final CAMERA_ON_DELAY:I = 0x1d4c0

.field private static final CHANGE_MODULE_PROXY:I = 0xd0

.field private static final CHANGE_MODULE_PROXY_GETBLURIMAGE:I = 0x7d8

.field private static final CLEAR_SCREEN_DELAY:I = 0xca

.field private static final CLEAR_SCREEN_DIM_TIPS_DELAY:I = 0xcf

.field private static final CLEAR_SCREEN_LIGHT:I = 0xd0

.field private static final CLEAR_SCREEN_LIGHT_DELAY:I = 0xc9

.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static final CORE_POOL_SIZE:I = 0x4

.field private static final CPU_COUNT:I = 0x3

.field public static final EPD_MANAGER_CLASS:Ljava/lang/String; = "com.hmct.epd.EpdManager"

.field public static final FAST_RUN_BEAUTY:Ljava/lang/String; = "android.camera.action.SHORTCUT_SELFIE"

.field public static final FAST_RUN_BOKEH:Ljava/lang/String; = "android.camera.action.SHORTCUT_BOKEH"

.field public static final FAST_RUN_NIGHT:Ljava/lang/String; = "android.camera.action.SHORTCUT_NIGHT"

.field public static final FAST_RUN_VIDEO:Ljava/lang/String; = "android.camera.action.SHORTCUT_VIDEO"

.field public static final FRONT_BOKEN:I = 0x66

.field public static final GESTURE_CAMERA_NAME:Ljava/lang/String; = "com.android.camera.CameraGestureActivity"

.field public static final GETPIC_PATH:Ljava/lang/String;

.field public static final GOOGLE_PHOTOS_PACKAGE_NAME:Ljava/lang/String; = "com.google.android.apps.photos"

.field public static final HDR:I = 0x67

.field private static final HIDE_ACTION_BAR:I = 0x1

.field private static final HIDE_PREVIEW_COVER:I = 0xcb

.field public static final HIDE_RULER_VIEW:I = 0xcc

.field private static final HIDE_THUMBNAIL_PREVIEW_COVER:I = 0xcd

.field private static final INTENT_ACTION_STILL_IMAGE_CAMERA_SECURE:Ljava/lang/String; = "android.media.action.STILL_IMAGE_CAMERA_SECURE"

.field private static final INTERVAL:I = 0x3e8

.field public static final IS_SNAPSHOT:Ljava/lang/String; = "is_snapshot"

.field private static final KEEP_ALIVE:I = 0x1

.field private static final KEY_FROM_SNAPCAM:Ljava/lang/String; = "from-snapcam"

.field public static final KEY_HIDE_NAVBAR:Ljava/lang/String; = "hide_navbar"

.field public static final KEY_TOTAL_NUMBER:Ljava/lang/String; = "total-number"

.field private static final MAXIMUM_POOL_SIZE:I = 0x4

.field public static final MEDIA_ITEM_PATH:Ljava/lang/String; = "media-item-path"

.field public static final ON_PREVIEW_SWIPE_LEFT:I = 0x0

.field public static final ON_PREVIEW_SWIPE_RIGHT:I = 0x1

.field public static final PERMISSIONS_REQUEST_ACCESS_AUDIO:I = 0x64

.field private static final PERMISSIONS_REQUEST_ACCESS_FINE_LOCATION:I = 0x1

.field private static final PIC_PATH:Ljava/lang/String; = "Pictures/Eink_cover_pics/preload_cameracover_pics"

.field private static PIE_MENU_ENABLED:Z = false

.field public static final POWER_MODE_COMMON:Ljava/lang/String; = "powermanager_mode_common"

.field public static final POWER_MODE_SUPER:Ljava/lang/String; = "powermanager_mode"

.field public static final QUICK_SHARE:I = 0x68

.field public static final RAPID_BLIND_SHOT:I = 0x65

.field private static final REFOCUS_ACTIVITY_CODE:I = 0x1

.field private static final REPORT_DATA_TABLE_NAME:Ljava/lang/String; = "report"

.field public static final REQ_CODE_DONT_SWITCH_TO_PREVIEW:I = 0x8e

.field public static final REQ_CODE_GCAM_DEBUG_POSTCAPTURE:I = 0x3e7

.field public static final RULER_VIEW_SHOW_TIME:I = 0x5dc

.field public static final RULER_VIEW_SHOW_TIME2:I = 0x12c

.field private static final SCREEN_AUTO:I = 0x1

.field private static final SCREEN_DELAY:I = 0x7530

.field private static final SCREEN_LIGHT_DELAY:I = 0x7530

.field public static final SECURE_CAMERA_EXTRA:Ljava/lang/String; = "secure_camera"

.field public static SETTING_LIST_WIDTH_1:I = 0xfa

.field public static SETTING_LIST_WIDTH_2:I = 0xfa

.field private static final SHOW_ACTION_BAR_TIMEOUT_MS:J = 0xbb8L

.field public static final SHOW_WHEN_LOCK:Ljava/lang/String; = "show_when_lock"

.field public static final SIMPLE_MODE_KEY:Ljava/lang/String; = "simple_mode"

.field public static final SIMPLE_MODE_OFF:Ljava/lang/String; = "0"

.field public static final SIMPLE_MODE_ON:Ljava/lang/String; = "1"

.field public static final SIMPLE_MODE_POSTFIX:Ljava/lang/String; = "_simple"

.field public static final SIMPLE_MODE_PROP:Ljava/lang/String; = "ro.hmct.simplemode.support"

.field private static final STATE_PREVIEW:I = 0x0

.field private static final SUPPORT_ALL:I = -0x1

.field private static final SUPPORT_CROP:I = 0x8

.field private static final SUPPORT_DELETE:I = 0x1

.field private static final SUPPORT_EDIT:I = 0x20

.field private static final SUPPORT_INFO:I = 0x4

.field private static final SUPPORT_ROTATE:I = 0x2

.field private static final SUPPORT_SETAS:I = 0x10

.field private static final SUPPORT_SHARE:I = 0x80

.field private static final SUPPORT_SHARE_PANORAMA360:I = 0x100

.field private static final SUPPORT_SHOW_ON_MAP:I = 0x200

.field private static final SUPPORT_TRIM:I = 0x40

.field private static final SWITCH_SAVE_PATH:I = 0x2

.field private static final SYSTEM_DIALOG_REASON_HOME_KEY:Ljava/lang/String; = "homekey"

.field private static final SYSTEM_DIALOG_REASON_KEY:Ljava/lang/String; = "reason"

.field private static final TAG:Ljava/lang/String; = "CAM_Activity"

.field public static final THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

.field private static final THUMBNAIL_PREVIEW_COVER_SHOW_TIME:I = 0x1388

.field private static final TYPE_CAMERA_GESTURE:I = 0x1004a

.field private static final USER_EXPERIENCE:Ljava/lang/String; = "com.hmct.userexperienceprogram"

.field public static mActivity:Landroidx/appcompat/app/AppCompatActivity;

.field public static mCloseCameraThread:Ljava/lang/Thread;

.field public static mCreateSessionEndTime:J

.field public static mCreateSessionRunTime:J

.field public static mCreateSessionStartTime:J

.field public static mLaunchCameraTime:J

.field public static mOnCreateStartTime:J

.field public static mOpenCameraEndTime:J

.field public static mOpenCameraRunTime:J

.field public static mOpenCameraStartTime:J

.field public static mStartPreviewEndTime:J

.field public static mStartPreviewRunTime:J

.field public static mStartPreviewStartTime:J

.field private static moduleChangeCount:I

.field private static moduleLock:Ljava/lang/Object;

.field private static final sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final BURSTSNAP:Ljava/lang/String;

.field private final COVER:Ljava/lang/String;

.field private final DEFAULT_SYSTEM_UI_VISIBILITY:I

.field private final DOT:Ljava/lang/String;

.field private final DOT_DNG:Ljava/lang/String;

.field private final DOT_RAW:Ljava/lang/String;

.field private final IMG:Ljava/lang/String;

.field private Last_BatteryFull_Flash_mode:Ljava/lang/String;

.field private Last_BatteryFull_Video_Flash_mode:Ljava/lang/String;

.field private Last_Flash_mode:Ljava/lang/String;

.field private Last_Video_Flash_mode:Ljava/lang/String;

.field private aSensor:Landroid/hardware/Sensor;

.field private accelerometerValues:[F

.field private brightness_mode:I

.field private brightness_old:I

.field private cSensor:Landroid/hardware/Sensor;

.field private cameraControlsLayout:Landroid/widget/FrameLayout;

.field private circleView:Lcom/android/camera/ui/CircleRotateView;

.field private currentBrightness:I

.field private displayOrientationForId0:I

.field private durationTime:J

.field private errorPrevSize:Z

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private goingToGallery:Z

.field public guesture_flag:Z

.field public isFirstDownQucikShare:Z

.field private isGetBlurImageInBackground:Z

.field private isMaxedBrightness:Z

.field private isPauseToStartSetting:Z

.field private isRestoreSettings:Z

.field private isScreenSleep:Z

.field private isTouchFocusStart:Z

.field private isVStabDisable:Z

.field private mAPSConnection:Landroid/content/ServiceConnection;

.field private mAPSService:Lcom/android/camera/APSService;

.field private mAboveFilmstripControlLayout:Landroid/widget/FrameLayout;

.field private mActionBar:Landroidx/appcompat/app/ActionBar;

.field private mActionBarMenu:Landroid/view/Menu;

.field private mAlertDialog:Landroid/app/AlertDialog;

.field private mAlpha:F

.field mAnimationManager:Lcom/android/camera/AnimationManager;

.field private mAutoTestEnabled:Z

.field private mAutoTestReceiver:Landroid/content/BroadcastReceiver;

.field private mBackgroundHandler:Landroid/os/Handler;

.field private mBackgroundThread:Landroid/os/HandlerThread;

.field private mBottomBlock:Landroid/view/View;

.field private mBottomProgress:Landroid/widget/ProgressBar;

.field private mCameraIdToSwitch:Ljava/lang/String;

.field private mCameraPreviewData:Lcom/android/camera/data/CameraPreviewData;

.field private mCameraRootFrame:Landroid/widget/FrameLayout;

.field private mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

.field private mCancelThumbnail:Landroid/graphics/Bitmap;

.field private mCaptureModule:Lcom/android/camera/CaptureModule;

.field private mConnection:Landroid/content/ServiceConnection;

.field private mContext:Landroid/content/Context;

.field private mControlPanelRootFrame:Landroid/widget/RelativeLayout;

.field private mCounterDataAdapter:Lcom/android/camera/util/Counter;

.field private mCounterInitSettingsManager:Lcom/android/camera/util/Counter;

.field private mCounterOncreateModuleInit:Lcom/android/camera/util/Counter;

.field private mCounterOtherProcess:Lcom/android/camera/util/Counter;

.field private mCounterSetView:Lcom/android/camera/util/Counter;

.field private mCover:Lcom/android/camera/ui/ScreenTextView;

.field mCurrentIndexForQuick:I

.field private mCurrentModule:Lcom/android/camera/CameraModule;

.field private mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

.field private mCurrentModuleInited:Z

.field private mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

.field private mCurrentModuleProxyIndex:I

.field private mCurrentTempreatureSt:I

.field private mCursor:Landroid/database/Cursor;

.field private mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

.field private mDataRequested:Z

.field private mDefaultThumbnail:Landroid/graphics/Bitmap;

.field private mDeveloperMenuEnabled:Z

.field private mDisplayUtil:Lcom/android/camera/DisplayUtil;

.field private mEnableSwitchCamera:Z

.field private mEpdManager:Ljava/lang/Object;

.field private mFalshStatusIsChanged:Z

.field private mFilmStripListener:Lcom/android/camera/ui/FilmStripView$Listener;

.field private mFilmStripView:Lcom/android/camera/ui/FilmStripView;

.field private mFinishAppReceiver:Landroid/content/BroadcastReceiver;

.field private mFirstClickTime:J

.field private mFlashEnable:Z

.field public mFlashSwitcher:Lcom/android/camera/ui/FlashSwitcher;

.field private mForceReleaseCamera:Z

.field private mGlContainer:Landroid/widget/FrameLayout;

.field public mHDRSwitcher:Lcom/android/camera/ui/HDRSwitcher;

.field private mHeadsetPlugReceiver:Landroid/content/BroadcastReceiver;

.field private mHighConfigurationCamera:Z

.field private mHomeKeyReceiver:Landroid/content/BroadcastReceiver;

.field private mImageShareIntent:Landroid/content/Intent;

.field private mImageView:Landroid/widget/ImageView;

.field public mInAudioRecodring:Z

.field public mInPhonoRecording:Z

.field private mIsBackPressed:Z

.field public mIsChangedFalshStatus:Z

.field private mIsCloseSessioning:Z

.field private mIsEditActivityInProgress:Z

.field private mIsFirstClick:Z

.field private mIsFirstRunShortCut:Z

.field private mIsFlashDisable:Z

.field private mIsHeadsetPlugged:Z

.field private mIsLowBatteryStatus:Z

.field private mIsNewIntent:Z

.field private mIsRunOCRFromIntent:Z

.field public mIsScreenRecord:Z

.field mIsStartingPermissionActivity:Z

.field private mIsStopCalled:Z

.field private mIsUndoingDeletion:Z

.field private mIsVideoSnapDisable:Z

.field mLastIndexForQuick:I

.field private mLastModeIndex:I

.field private mLastModuleForQuick:Lcom/android/camera/IModuleProxy;

.field private mLastModuleProxy:Lcom/android/camera/IModuleProxy;

.field public mLastRawOrientation:I

.field private mLastValues:[F

.field private mLcdBrightnessserver:Landroid/database/ContentObserver;

.field private mLensApi:Lcom/google/lens/sdk/LensApi;

.field private mLensApiStatus:I

.field private mLightCircleAnimaRunning:Z

.field private mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

.field private mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

.field private mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

.field private mMainHandler:Landroid/os/Handler;

.field private mMediaSaveService:Lcom/android/camera/MediaSaveService;

.field private mNavigationBlock:Landroid/view/View;

.field private final mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mNetworkManager:Landroid/net/ConnectivityManager;

.field public mNewIntentTime:J

.field private mNfcPushUris:[Landroid/net/Uri;

.field private mOnActionBarVisibilityListener:Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;

.field private mOnCreateOtherTaskProcess:Ljava/lang/Runnable;

.field private mOnCreateSettingsManagerInit:Ljava/lang/Runnable;

.field private mOnResumeTask1:Ljava/lang/Runnable;

.field private mOrientationListener:Lcom/android/camera/CameraActivity$MyOrientationEventListener;

.field private mPanoStitchingPanel:Landroid/view/View;

.field private mPanoramaManager:Lcom/android/camera/app/PanoramaStitchingManager;

.field private mPanoramaShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

.field private mPanoramaShareIntent:Landroid/content/Intent;

.field private mPanoramaViewHelper:Lcom/android/camera/util/PhotoSphereHelper$PanoramaViewHelper;

.field public mPaused:Z

.field private mPendingDeletion:Z

.field private mPlaceholderListener:Lcom/android/camera/ImageTaskManager$TaskListener;

.field private mPreviewBitmap:Landroid/graphics/Bitmap;

.field private mPreviewContentLayout:Landroid/widget/FrameLayout;

.field public mPreviewCover:Landroid/widget/ImageView;

.field public mPreviewCover2:Landroid/widget/ImageView;

.field public mPreviewCoverBlack:Landroid/widget/ImageView;

.field public mPreviewCoverParent:Landroid/widget/FrameLayout;

.field private mPrivateContainer:Landroid/widget/FrameLayout;

.field private mResetToPreviewOnResume:Z

.field private mRestoreSettingsDialog:Landroid/app/AlertDialog;

.field private mResultCodeForTesting:I

.field private mResultDataForTesting:Landroid/content/Intent;

.field private mSDcardMountedReceiver:Landroid/content/BroadcastReceiver;

.field private mScreenHeight:I

.field private mScreenOffReceiver:Landroid/content/BroadcastReceiver;

.field private mScreenRecordReceiver:Landroid/content/BroadcastReceiver;

.field private mScreenWaken:Z

.field private mScreenWidth:I

.field private mSecureCamera:Z

.field private mSensor:Landroid/hardware/Sensor;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mSettingsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ISettings;",
            ">;"
        }
    .end annotation
.end field

.field private mSettingsManager:Lcom/android/camera/SettingsManager;

.field mShortcutList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mShortcutManager:Landroid/content/pm/ShortcutManager;

.field private mSimpleModeObserver:Landroid/database/ContentObserver;

.field private mSpecialCameraPopup:Lcom/android/camera/ui/SpecialCameraPopup;

.field private mStandardShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

.field private mStandardShareIntent:Landroid/content/Intent;

.field private mStitchingListener:Lcom/android/camera/ImageTaskManager$TaskListener;

.field private mStorageSpaceBytes:J

.field private final mStorageSpaceLock:Ljava/lang/Object;

.field public mSwipIntercept:Z

.field private mSwipeEnable:Z

.field private mSwitchCameraTime:J

.field public mSwitchingMode:Z

.field private mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

.field private mTargetModuleIndex:I

.field private mTelephoneState:I

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

.field private mTopBloker:Landroid/view/View;

.field private mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

.field private mUI:Lcom/android/camera/ManualPhotoUI;

.field private mUndoDeletionBar:Landroid/view/ViewGroup;

.field private mUpdateThumbnailTask:Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

.field private mVibrator:Landroid/os/Vibrator;

.field private mVideoShareIntent:Landroid/content/Intent;

.field private mVisionDialog:Landroid/app/AlertDialog;

.field private mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWrappedDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

.field private magneticFieldValues:[F

.field private matrixR:[F

.field private mbatteryLevelReceiver:Landroid/content/BroadcastReceiver;

.field private moreLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mySensorListener:Landroid/hardware/SensorEventListener;

.field public needStartSound:Z

.field public needUpadteCurrentModule:Z

.field private resetBroadcastReceiver:Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;

.field private restoreSettingsThread:Ljava/lang/Thread;

.field private startTime:J

.field private switchPreviewBlur:Landroid/graphics/Bitmap;

.field private uriNeedToAddLocation:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private uriNeedToAddPath:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private values:[F


# direct methods
.method public static synthetic $r8$lambda$5n3AgJ9SUUNcqix5V834VUL4MSI(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->lambda$startLightCircleAnimation$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$IeX45yqN5WFV9_PJLh1y2mImLno(Lcom/android/camera/CameraActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->lambda$checkLensSdkAvailability$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$fDQ6ql-UsVegngO6B1Adhh1u6Pk(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->lambda$setAnim$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$i25AZILKNNPW4y4bx4eEZ5Vv-VY(Lcom/android/camera/CameraActivity;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->lambda$setModeSwipeNavVisible$4(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$vNSxG_YdEMt1yu9iZkAmiP8t25A(I)V
    .locals 0

    .line 0
    invoke-static {p0}, Lcom/android/camera/CameraActivity;->lambda$gotoGoogleLens$0(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 497
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/CameraActivity;->BASE_PATH:Ljava/lang/String;

    .line 498
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Pictures/Eink_cover_pics/preload_cameracover_pics"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/CameraActivity;->GETPIC_PATH:Ljava/lang/String;

    .line 517
    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0x80

    invoke-direct {v7, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sput-object v7, Lcom/android/camera/CameraActivity;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    .line 519
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x4

    const/4 v3, 0x4

    const-wide/16 v4, 0x1

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {v8}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const-wide/16 v0, 0x0

    .line 534
    sput-wide v0, Lcom/android/camera/CameraActivity;->mOpenCameraStartTime:J

    .line 535
    sput-wide v0, Lcom/android/camera/CameraActivity;->mOpenCameraEndTime:J

    .line 536
    sput-wide v0, Lcom/android/camera/CameraActivity;->mOpenCameraRunTime:J

    .line 537
    sput-wide v0, Lcom/android/camera/CameraActivity;->mCreateSessionStartTime:J

    .line 538
    sput-wide v0, Lcom/android/camera/CameraActivity;->mCreateSessionEndTime:J

    .line 539
    sput-wide v0, Lcom/android/camera/CameraActivity;->mCreateSessionRunTime:J

    .line 540
    sput-wide v0, Lcom/android/camera/CameraActivity;->mStartPreviewStartTime:J

    .line 541
    sput-wide v0, Lcom/android/camera/CameraActivity;->mStartPreviewEndTime:J

    .line 542
    sput-wide v0, Lcom/android/camera/CameraActivity;->mStartPreviewRunTime:J

    .line 543
    sput-wide v0, Lcom/android/camera/CameraActivity;->mOnCreateStartTime:J

    .line 544
    sput-wide v0, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const/4 v0, 0x0

    .line 2847
    sput v0, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    .line 4659
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/camera/CameraActivity;->moduleLock:Ljava/lang/Object;

    const-string v0, "content://com.hmct.userexperienceprogram.datacollection/report"

    .line 6422
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/camera/CameraActivity;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 234
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 242
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    const/4 v1, 0x1

    .line 323
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mResetToPreviewOnResume:Z

    const/4 v2, 0x0

    .line 324
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mInPhonoRecording:Z

    .line 325
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mInAudioRecodring:Z

    .line 344
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mDeveloperMenuEnabled:Z

    .line 358
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleInited:Z

    .line 361
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->needStartSound:Z

    .line 363
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mSwipeEnable:Z

    .line 364
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mFlashEnable:Z

    .line 365
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 366
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mSwipIntercept:Z

    .line 371
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceLock:Ljava/lang/Object;

    const-wide/32 v3, 0xc800000

    .line 372
    iput-wide v3, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceBytes:J

    .line 376
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mEnableSwitchCamera:Z

    .line 384
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mOnActionBarVisibilityListener:Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;

    .line 387
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsUndoingDeletion:Z

    .line 388
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsEditActivityInProgress:Z

    .line 391
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    .line 392
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mForceReleaseCamera:Z

    .line 393
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    new-array v3, v1, [Landroid/net/Uri;

    .line 395
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mNfcPushUris:[Landroid/net/Uri;

    .line 397
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mSettingsList:Ljava/util/List;

    const/16 v3, 0x400

    .line 406
    iput v3, p0, Lcom/android/camera/CameraActivity;->DEFAULT_SYSTEM_UI_VISIBILITY:I

    .line 408
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    .line 421
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    .line 422
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->guesture_flag:Z

    .line 430
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mAutoTestEnabled:Z

    .line 435
    iput v2, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    .line 436
    iput v2, p0, Lcom/android/camera/CameraActivity;->brightness_mode:I

    const/16 v3, 0xa8

    .line 437
    iput v3, p0, Lcom/android/camera/CameraActivity;->currentBrightness:I

    .line 439
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isScreenSleep:Z

    .line 441
    iput v2, p0, Lcom/android/camera/CameraActivity;->mTelephoneState:I

    .line 458
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewBitmap:Landroid/graphics/Bitmap;

    .line 460
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsLowBatteryStatus:Z

    .line 461
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsVideoSnapDisable:Z

    .line 462
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsHeadsetPlugged:Z

    .line 463
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isVStabDisable:Z

    .line 464
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsFlashDisable:Z

    .line 471
    iput v2, p0, Lcom/android/camera/CameraActivity;->mCurrentTempreatureSt:I

    .line 472
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsChangedFalshStatus:Z

    .line 477
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mFalshStatusIsChanged:Z

    const/high16 v3, 0x3f800000    # 1.0f

    .line 478
    iput v3, p0, Lcom/android/camera/CameraActivity;->mAlpha:F

    .line 481
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mShortcutList:Ljava/util/ArrayList;

    .line 482
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsFirstRunShortCut:Z

    .line 483
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsRunOCRFromIntent:Z

    .line 484
    iput v2, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    .line 488
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    .line 489
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddPath:Ljava/util/ArrayList;

    .line 494
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsNewIntent:Z

    .line 503
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsScreenRecord:Z

    .line 504
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    .line 505
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->restoreSettingsThread:Ljava/lang/Thread;

    .line 506
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    .line 509
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsFirstClick:Z

    .line 522
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mSensorManager:Landroid/hardware/SensorManager;

    .line 523
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->aSensor:Landroid/hardware/Sensor;

    .line 524
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mSensor:Landroid/hardware/Sensor;

    .line 525
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->cSensor:Landroid/hardware/Sensor;

    const/4 v0, 0x3

    new-array v3, v0, [F

    .line 526
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->accelerometerValues:[F

    new-array v3, v0, [F

    .line 527
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->magneticFieldValues:[F

    new-array v3, v0, [F

    .line 528
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->values:[F

    new-array v0, v0, [F

    .line 529
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLastValues:[F

    const/16 v0, 0x9

    new-array v0, v0, [F

    .line 530
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->matrixR:[F

    .line 531
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isTouchFocusStart:Z

    .line 532
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mScreenWaken:Z

    .line 533
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    const-wide/16 v3, 0x0

    .line 545
    iput-wide v3, p0, Lcom/android/camera/CameraActivity;->mNewIntentTime:J

    .line 546
    iput-wide v3, p0, Lcom/android/camera/CameraActivity;->startTime:J

    .line 547
    iput-wide v3, p0, Lcom/android/camera/CameraActivity;->durationTime:J

    const/4 v0, -0x1

    .line 550
    iput v0, p0, Lcom/android/camera/CameraActivity;->mLensApiStatus:I

    .line 553
    iput-wide v3, p0, Lcom/android/camera/CameraActivity;->mSwitchCameraTime:J

    .line 555
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsCloseSessioning:Z

    .line 556
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsBackPressed:Z

    .line 557
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsStopCalled:Z

    const-string v3, "0"

    .line 559
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mCameraIdToSwitch:Ljava/lang/String;

    .line 560
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mLightCircleAnimaRunning:Z

    .line 563
    new-instance v3, Lcom/android/camera/CameraActivity$1;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$1;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mySensorListener:Landroid/hardware/SensorEventListener;

    .line 796
    new-instance v3, Lcom/android/camera/CameraActivity$2;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$2;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mConnection:Landroid/content/ServiceConnection;

    .line 813
    new-instance v3, Lcom/android/camera/CameraActivity$3;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$3;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mAPSConnection:Landroid/content/ServiceConnection;

    .line 830
    new-instance v3, Lcom/android/camera/CameraActivity$4;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$4;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mFinishAppReceiver:Landroid/content/BroadcastReceiver;

    .line 838
    new-instance v3, Lcom/android/camera/CameraActivity$5;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$5;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

    .line 919
    new-instance v3, Lcom/android/camera/CameraActivity$7;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$7;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mScreenOffReceiver:Landroid/content/BroadcastReceiver;

    .line 1058
    new-instance v3, Lcom/android/camera/CameraActivity$8;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$8;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mFilmStripListener:Lcom/android/camera/ui/FilmStripView$Listener;

    .line 1230
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/camera/CameraActivity;->mFirstClickTime:J

    const-string v3, "BurstSnap"

    .line 1527
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->BURSTSNAP:Ljava/lang/String;

    const-string v3, "COVER"

    .line 1528
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->COVER:Ljava/lang/String;

    const-string v3, "IMG"

    .line 1529
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->IMG:Ljava/lang/String;

    const-string v3, "."

    .line 1530
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->DOT:Ljava/lang/String;

    const-string v3, ".dng"

    .line 1531
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->DOT_DNG:Ljava/lang/String;

    const-string v3, ".raw"

    .line 1532
    iput-object v3, p0, Lcom/android/camera/CameraActivity;->DOT_RAW:Ljava/lang/String;

    .line 2160
    new-instance v3, Lcom/android/camera/CameraActivity$14;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$14;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mPlaceholderListener:Lcom/android/camera/ImageTaskManager$TaskListener;

    .line 2195
    new-instance v3, Lcom/android/camera/CameraActivity$15;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$15;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mStitchingListener:Lcom/android/camera/ImageTaskManager$TaskListener;

    .line 2532
    new-instance v3, Lcom/android/camera/CameraActivity$17;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$17;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mAutoTestReceiver:Landroid/content/BroadcastReceiver;

    .line 2560
    new-instance v3, Lcom/android/camera/util/Counter;

    invoke-direct {v3, v1}, Lcom/android/camera/util/Counter;-><init>(I)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mCounterOncreateModuleInit:Lcom/android/camera/util/Counter;

    .line 2561
    new-instance v3, Lcom/android/camera/util/Counter;

    invoke-direct {v3, v1}, Lcom/android/camera/util/Counter;-><init>(I)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mCounterSetView:Lcom/android/camera/util/Counter;

    .line 2562
    new-instance v3, Lcom/android/camera/util/Counter;

    invoke-direct {v3, v1}, Lcom/android/camera/util/Counter;-><init>(I)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mCounterInitSettingsManager:Lcom/android/camera/util/Counter;

    .line 2563
    new-instance v3, Lcom/android/camera/util/Counter;

    invoke-direct {v3, v1}, Lcom/android/camera/util/Counter;-><init>(I)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mCounterDataAdapter:Lcom/android/camera/util/Counter;

    .line 2564
    new-instance v3, Lcom/android/camera/util/Counter;

    invoke-direct {v3, v1}, Lcom/android/camera/util/Counter;-><init>(I)V

    iput-object v3, p0, Lcom/android/camera/CameraActivity;->mCounterOtherProcess:Lcom/android/camera/util/Counter;

    .line 2565
    new-instance v1, Lcom/android/camera/CameraActivity$18;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$18;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->mOnCreateSettingsManagerInit:Ljava/lang/Runnable;

    .line 2597
    new-instance v1, Lcom/android/camera/CameraActivity$19;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$19;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->mOnCreateOtherTaskProcess:Ljava/lang/Runnable;

    .line 3377
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isFirstDownQucikShare:Z

    .line 3850
    new-instance v1, Lcom/android/camera/CameraActivity$29;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$29;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->mOnResumeTask1:Ljava/lang/Runnable;

    .line 4582
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isRestoreSettings:Z

    .line 4655
    iput v2, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iput v2, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    .line 4660
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->firstLines:Ljava/util/List;

    .line 4661
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->moreLines:Ljava/util/List;

    .line 4662
    iput v0, p0, Lcom/android/camera/CameraActivity;->mTargetModuleIndex:I

    .line 4826
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->isGetBlurImageInBackground:Z

    .line 5848
    new-instance v0, Lcom/android/camera/CameraActivity$51;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$51;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mbatteryLevelReceiver:Landroid/content/BroadcastReceiver;

    .line 5919
    new-instance v0, Lcom/android/camera/CameraActivity$53;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$53;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mHomeKeyReceiver:Landroid/content/BroadcastReceiver;

    .line 5933
    new-instance v0, Lcom/android/camera/CameraActivity$54;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$54;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mHeadsetPlugReceiver:Landroid/content/BroadcastReceiver;

    .line 6234
    new-instance v0, Lcom/android/camera/CameraActivity$63;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$63;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 6405
    new-instance v0, Lcom/android/camera/CameraActivity$64;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$64;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mScreenRecordReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/CameraActivity;)[F
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->accelerometerValues:[F

    return-object p0
.end method

.method static synthetic access$002(Lcom/android/camera/CameraActivity;[F)[F
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->accelerometerValues:[F

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/camera/CameraActivity;)[F
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->magneticFieldValues:[F

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/SettingsManager;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mSettingsManager:Lcom/android/camera/SettingsManager;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/android/camera/CameraActivity;Lcom/android/camera/SettingsManager;)Lcom/android/camera/SettingsManager;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mSettingsManager:Lcom/android/camera/SettingsManager;

    return-object p1
.end method

.method static synthetic access$102(Lcom/android/camera/CameraActivity;[F)[F
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->magneticFieldValues:[F

    return-object p1
.end method

.method static synthetic access$1100(Lcom/android/camera/CameraActivity;FFF)V
    .locals 0

    .line 234
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/CameraActivity;->updateLevelerViewAngle(FFF)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/camera/CameraActivity;)I
    .locals 0

    .line 234
    iget p0, p0, Lcom/android/camera/CameraActivity;->displayOrientationForId0:I

    return p0
.end method

.method static synthetic access$1300(Lcom/android/camera/CameraActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/android/camera/CameraActivity;Landroid/view/ViewGroup;)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->rotateIcons(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/camera/CameraActivity;)Lcom/android/camera/MediaSaveService;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/android/camera/CameraActivity;Lcom/android/camera/MediaSaveService;)Lcom/android/camera/MediaSaveService;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/APSService;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAPSService:Lcom/android/camera/APSService;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/android/camera/CameraActivity;Lcom/android/camera/APSService;)Lcom/android/camera/APSService;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mAPSService:Lcom/android/camera/APSService;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/android/camera/CameraActivity;)I
    .locals 0

    .line 234
    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    return p0
.end method

.method static synthetic access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/tabedit/CameraTabEditView;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/CameraActivity;J)J
    .locals 0

    .line 234
    iput-wide p1, p0, Lcom/android/camera/CameraActivity;->mSwitchCameraTime:J

    return-wide p1
.end method

.method static synthetic access$2100(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ScreenTextView;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/android/camera/CameraActivity;I)Ljava/lang/String;
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->fileNameFromDataID(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Lcom/android/camera/CameraActivity;I)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->removeData(I)V

    return-void
.end method

.method static synthetic access$2400(Lcom/android/camera/CameraActivity;ZZ)V
    .locals 0

    .line 234
    invoke-direct {p0, p1, p2}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(ZZ)V

    return-void
.end method

.method static synthetic access$2500(Lcom/android/camera/CameraActivity;)Landroidx/appcompat/app/ActionBar;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mActionBar:Landroidx/appcompat/app/ActionBar;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/android/camera/CameraActivity;Z)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->setPreviewControlsVisibility(Z)V

    return-void
.end method

.method static synthetic access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/android/camera/CameraActivity;)Z
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->arePreviewControlsVisible()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/CameraActivity;)Landroid/os/Vibrator;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mVibrator:Landroid/os/Vibrator;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hidePanoStitchingProgress()V

    return-void
.end method

.method static synthetic access$3100(Lcom/android/camera/CameraActivity;)Z
    .locals 0

    .line 234
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    return p0
.end method

.method static synthetic access$3200(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->performDeletion()V

    return-void
.end method

.method static synthetic access$3300(Lcom/android/camera/CameraActivity;I)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->updateActionBarMenu(I)V

    return-void
.end method

.method static synthetic access$3400(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->showPanoStitchingProgress()V

    return-void
.end method

.method static synthetic access$3500(Lcom/android/camera/CameraActivity;)[Landroid/net/Uri;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mNfcPushUris:[Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/android/camera/CameraActivity;Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->getPathFromUri(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3800(Lcom/android/camera/CameraActivity;)Ljava/lang/String;
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->getPathFromUriNotBurst()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3900(Lcom/android/camera/CameraActivity;Landroid/net/Uri;)I
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->getOrientationFromUri(Landroid/net/Uri;)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/CameraActivity;)[F
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->matrixR:[F

    return-object p0
.end method

.method static synthetic access$4000(Lcom/android/camera/CameraActivity;)Landroid/graphics/Bitmap;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDefaultThumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$4002(Lcom/android/camera/CameraActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mDefaultThumbnail:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/android/camera/CameraActivity;)Landroid/graphics/Bitmap;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCancelThumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$4300(Lcom/android/camera/CameraActivity;I)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->updateStitchingProgress(I)V

    return-void
.end method

.method static synthetic access$4402(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mHighConfigurationCamera:Z

    return p1
.end method

.method static synthetic access$4500(Lcom/android/camera/CameraActivity;)Lcom/android/camera/util/Counter;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCounterInitSettingsManager:Lcom/android/camera/util/Counter;

    return-object p0
.end method

.method static synthetic access$4600(Lcom/android/camera/CameraActivity;)Z
    .locals 0

    .line 234
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    return p0
.end method

.method static synthetic access$4700(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->addCameraShortcuts()V

    return-void
.end method

.method static synthetic access$4800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/util/Counter;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCounterOtherProcess:Lcom/android/camera/util/Counter;

    return-object p0
.end method

.method static synthetic access$4900(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->initDataAdapter()V

    return-void
.end method

.method static synthetic access$500(Lcom/android/camera/CameraActivity;)[F
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->values:[F

    return-object p0
.end method

.method static synthetic access$5000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/util/Counter;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCounterDataAdapter:Lcom/android/camera/util/Counter;

    return-object p0
.end method

.method static synthetic access$5200()Ljava/lang/Object;
    .locals 1

    .line 234
    sget-object v0, Lcom/android/camera/CameraActivity;->moduleLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$5308()I
    .locals 2

    .line 234
    sget v0, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    return v0
.end method

.method static synthetic access$5310()I
    .locals 2

    .line 234
    sget v0, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    return v0
.end method

.method static synthetic access$5400(Lcom/android/camera/CameraActivity;)Landroid/graphics/Bitmap;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->switchPreviewBlur:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$5402(Lcom/android/camera/CameraActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->switchPreviewBlur:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$5500(Lcom/android/camera/CameraActivity;)Z
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->needShowBlurAnimEarly()Z

    move-result p0

    return p0
.end method

.method static synthetic access$5600(Lcom/android/camera/CameraActivity;)Z
    .locals 0

    .line 234
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->isGetBlurImageInBackground:Z

    return p0
.end method

.method static synthetic access$5602(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->isGetBlurImageInBackground:Z

    return p1
.end method

.method static synthetic access$5700(Lcom/android/camera/CameraActivity;)Landroid/view/View;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$5800(Lcom/android/camera/CameraActivity;)Landroid/view/View;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$5900(Lcom/android/camera/CameraActivity;)Landroid/view/View;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/CameraActivity;)Z
    .locals 0

    .line 234
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->isTouchFocusStart:Z

    return p0
.end method

.method static synthetic access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    return-object p0
.end method

.method static synthetic access$602(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->isTouchFocusStart:Z

    return p1
.end method

.method static synthetic access$6100(Lcom/android/camera/CameraActivity;)F
    .locals 0

    .line 234
    iget p0, p0, Lcom/android/camera/CameraActivity;->mAlpha:F

    return p0
.end method

.method static synthetic access$6200(Lcom/android/camera/CameraActivity;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$6300(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalMediaObserver;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    return-object p0
.end method

.method static synthetic access$6400(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalMediaObserver;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    return-object p0
.end method

.method static synthetic access$6500(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mbatteryLevelReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$6600(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mScreenRecordReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$6700(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mHeadsetPlugReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$6800(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mHomeKeyReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$6900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CameraActivity$MyOrientationEventListener;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mOrientationListener:Lcom/android/camera/CameraActivity$MyOrientationEventListener;

    return-object p0
.end method

.method static synthetic access$6902(Lcom/android/camera/CameraActivity;Lcom/android/camera/CameraActivity$MyOrientationEventListener;)Lcom/android/camera/CameraActivity$MyOrientationEventListener;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mOrientationListener:Lcom/android/camera/CameraActivity$MyOrientationEventListener;

    return-object p1
.end method

.method static synthetic access$700(Lcom/android/camera/CameraActivity;)[F
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mLastValues:[F

    return-object p0
.end method

.method static synthetic access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mSensorManager:Landroid/hardware/SensorManager;

    return-object p0
.end method

.method static synthetic access$7002(Lcom/android/camera/CameraActivity;Landroid/hardware/SensorManager;)Landroid/hardware/SensorManager;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mSensorManager:Landroid/hardware/SensorManager;

    return-object p1
.end method

.method static synthetic access$7100(Lcom/android/camera/CameraActivity;)Landroid/hardware/Sensor;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->aSensor:Landroid/hardware/Sensor;

    return-object p0
.end method

.method static synthetic access$7102(Lcom/android/camera/CameraActivity;Landroid/hardware/Sensor;)Landroid/hardware/Sensor;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->aSensor:Landroid/hardware/Sensor;

    return-object p1
.end method

.method static synthetic access$7200(Lcom/android/camera/CameraActivity;)Landroid/hardware/Sensor;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mSensor:Landroid/hardware/Sensor;

    return-object p0
.end method

.method static synthetic access$7202(Lcom/android/camera/CameraActivity;Landroid/hardware/Sensor;)Landroid/hardware/Sensor;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mSensor:Landroid/hardware/Sensor;

    return-object p1
.end method

.method static synthetic access$7300(Lcom/android/camera/CameraActivity;)Landroid/hardware/Sensor;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->cSensor:Landroid/hardware/Sensor;

    return-object p0
.end method

.method static synthetic access$7302(Lcom/android/camera/CameraActivity;Landroid/hardware/Sensor;)Landroid/hardware/Sensor;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->cSensor:Landroid/hardware/Sensor;

    return-object p1
.end method

.method static synthetic access$7400(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorEventListener;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mySensorListener:Landroid/hardware/SensorEventListener;

    return-object p0
.end method

.method static synthetic access$7500(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->setLcdBrightness()V

    return-void
.end method

.method static synthetic access$7600(Lcom/android/camera/CameraActivity;)I
    .locals 0

    .line 234
    iget p0, p0, Lcom/android/camera/CameraActivity;->brightness_mode:I

    return p0
.end method

.method static synthetic access$7700(Lcom/android/camera/CameraActivity;)I
    .locals 0

    .line 234
    iget p0, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    return p0
.end method

.method static synthetic access$7800(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->initVersion()V

    return-void
.end method

.method static synthetic access$7902(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mDataRequested:Z

    return p1
.end method

.method static synthetic access$800(Lcom/android/camera/CameraActivity;[F[F)F
    .locals 0

    .line 234
    invoke-direct {p0, p1, p2}, Lcom/android/camera/CameraActivity;->valuesChange([F[F)F

    move-result p0

    return p0
.end method

.method static synthetic access$8100(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->showAlertDialog()V

    return-void
.end method

.method static synthetic access$8200(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mLastModuleForQuick:Lcom/android/camera/IModuleProxy;

    return-object p0
.end method

.method static synthetic access$8300(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$8402(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mLightCircleAnimaRunning:Z

    return p1
.end method

.method static synthetic access$8502(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleInited:Z

    return p1
.end method

.method static synthetic access$8602(Lcom/android/camera/CameraActivity;Lcom/android/camera/IModuleProxy;)Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mLastModuleProxy:Lcom/android/camera/IModuleProxy;

    return-object p1
.end method

.method static synthetic access$8700(Lcom/android/camera/CameraActivity;Z)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->hideUndoDeletionBar(Z)V

    return-void
.end method

.method static synthetic access$8802(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsUndoingDeletion:Z

    return p1
.end method

.method static synthetic access$8900(Lcom/android/camera/CameraActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-object p0
.end method

.method static synthetic access$9002(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsFlashDisable:Z

    return p1
.end method

.method static synthetic access$9100(Lcom/android/camera/CameraActivity;)I
    .locals 0

    .line 234
    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentTempreatureSt:I

    return p0
.end method

.method static synthetic access$9102(Lcom/android/camera/CameraActivity;I)I
    .locals 0

    .line 234
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentTempreatureSt:I

    return p1
.end method

.method static synthetic access$9200(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->resetScreenBrightness()V

    return-void
.end method

.method static synthetic access$9302(Lcom/android/camera/CameraActivity;Z)Z
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsHeadsetPlugged:Z

    return p1
.end method

.method static synthetic access$9400(Lcom/android/camera/CameraActivity;)Landroid/app/AlertDialog;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$9402(Lcom/android/camera/CameraActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$9500(Lcom/android/camera/CameraActivity;)Landroid/app/AlertDialog;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mVisionDialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$9502(Lcom/android/camera/CameraActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mVisionDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$9600(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 234
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->afterDisableAR()V

    return-void
.end method

.method private addCameraShortcuts()V
    .locals 5

    .line 6181
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mShortcutManager:Landroid/content/pm/ShortcutManager;

    .line 6182
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050033

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6183
    new-instance v0, Landroid/content/pm/ShortcutInfo$Builder;

    const-string v1, "bokeh"

    invoke-direct {v0, p0, v1}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x7f120895

    .line 6184
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    .line 6185
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    const v1, 0x7f08052c

    .line 6186
    invoke-static {p0, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.camera.action.SHORTCUT_BOKEH"

    .line 6187
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    .line 6188
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v0

    .line 6189
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mShortcutList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6192
    :cond_0
    new-instance v0, Landroid/content/pm/ShortcutInfo$Builder;

    const-string v1, "night"

    invoke-direct {v0, p0, v1}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x7f120896

    .line 6193
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    .line 6194
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    const v1, 0x7f08052d

    .line 6195
    invoke-static {p0, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.camera.action.SHORTCUT_NIGHT"

    .line 6196
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    .line 6197
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v0

    .line 6198
    new-instance v1, Landroid/content/pm/ShortcutInfo$Builder;

    const-string v2, "selfie"

    invoke-direct {v1, p0, v2}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x7f120897

    .line 6199
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v1

    .line 6200
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v1

    const v2, 0x7f08052e

    .line 6201
    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "android.camera.action.SHORTCUT_SELFIE"

    .line 6202
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v1

    .line 6203
    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    .line 6205
    new-instance v2, Landroid/content/pm/ShortcutInfo$Builder;

    const-string v3, "video"

    invoke-direct {v2, p0, v3}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v3, 0x7f120898

    .line 6206
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    .line 6207
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    const v3, 0x7f08052f

    .line 6208
    invoke-static {p0, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v4, "android.camera.action.SHORTCUT_VIDEO"

    .line 6209
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    .line 6210
    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v2

    .line 6212
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mShortcutList:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6213
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mShortcutList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6214
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mShortcutList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6215
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mShortcutManager:Landroid/content/pm/ShortcutManager;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mShortcutList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Landroid/content/pm/ShortcutManager;->setDynamicShortcuts(Ljava/util/List;)Z

    return-void
.end method

.method private afterDisableAR()V
    .locals 1

    const/16 v0, 0x32

    .line 6079
    iput v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    const/4 v0, 0x0

    .line 6080
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    return-void
.end method

.method private arePreviewControlsVisible()Z
    .locals 0

    .line 5609
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 5610
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->arePreviewControlsVisible()Z

    move-result p0

    return p0
.end method

.method private bindAPSService()V
    .locals 3

    const-string v0, "CAM_Activity"

    const-string v1, "bindAPSService"

    .line 2379
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2380
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/camera/APSService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2381
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAPSConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 2382
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private bindMediaSaveService()V
    .locals 3

    .line 2368
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/camera/MediaSaveService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2369
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private cameraConnected()Z
    .locals 1

    const-string v0, "camera"

    .line 4073
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    const/4 v0, 0x0

    .line 4075
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception p0

    .line 4077
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    return v0
.end method

.method public static checkPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-string v1, ""

    .line 6443
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 6446
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v1, 0x2000

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method private checkSavePath()V
    .locals 7

    .line 3204
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "first_check_save_path"

    const/4 v2, 0x0

    .line 3205
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "CAM_Activity"

    const-string v5, "1"

    const-string v6, "pref_camera2_savepath_key"

    if-eqz v3, :cond_2

    .line 3207
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    .line 3208
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3209
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3210
    :catch_0
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3211
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->getPreferenceGroup()Lcom/android/camera/PreferenceGroup;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3212
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->settingsStored()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 3215
    :cond_0
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3216
    invoke-static {v3}, Lcom/android/camera/Storage;->setSaveSDCard(Z)V

    const-string v0, "checkSavePath change to SDCard"

    .line 3217
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3218
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v6, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_2

    :cond_1
    :goto_1
    const-wide/16 v0, 0x1

    .line 3213
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 3221
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ComboPreferences;->getGlobalSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 3222
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "0"

    .line 3224
    invoke-interface {p0, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3225
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 3226
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v1, :cond_3

    .line 3227
    invoke-static {v2}, Lcom/android/camera/Storage;->setSaveSDCard(Z)V

    const-string v1, "checkSavePath change to phone"

    .line 3228
    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3229
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3230
    invoke-interface {p0, v6, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3231
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    return-void
.end method

.method private closeModule(Lcom/android/camera/IModuleProxy;)V
    .locals 1

    const/4 v0, 0x0

    .line 5461
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleInited:Z

    .line 5462
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 5463
    new-instance v0, Lcom/android/camera/CameraActivity$46;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/CameraActivity$46;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/IModuleProxy;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private doubleToLocation(D)Ljava/lang/String;
    .locals 8

    double-to-int p0, p1

    int-to-double v0, p0

    sub-double v2, p1, v0

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    div-double/2addr v0, v6

    sub-double/2addr p1, v0

    int-to-double v0, v2

    div-double/2addr v0, v4

    sub-double/2addr p1, v0

    const-wide v0, 0x414b774000000000L    # 3600000.0

    mul-double/2addr p1, v0

    double-to-int p1, p1

    .line 2328
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/1,"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/10000"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fileNameFromDataID(I)Ljava/lang/String;
    .locals 0

    .line 1052
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    .line 1054
    new-instance p1, Ljava/io/File;

    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1055
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getOrientationFromUri(Landroid/net/Uri;)I
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1506
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 p0, 0x1

    new-array v4, p0, [Ljava/lang/String;

    const-string p0, "orientation"

    aput-object p0, v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1509
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1510
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1515
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return p0

    :cond_0
    if-eqz v1, :cond_2

    goto :goto_0

    :catchall_0
    move-exception p0

    if-eqz v1, :cond_1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 1516
    :cond_1
    throw p0

    :catch_0
    if-eqz v1, :cond_2

    .line 1515
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_2
    return v0
.end method

.method private getPathFromUri(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 1500
    invoke-direct {p0, p1, v0}, Lcom/android/camera/CameraActivity;->getPathFromUri(Landroid/net/Uri;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getPathFromUri(Landroid/net/Uri;I)Ljava/lang/String;
    .locals 9

    .line 1534
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " getPathFromUri uri = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "_data"

    .line 1535
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    const-string v2, "cursor start --"

    .line 1538
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v8, 0x0

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    if-eq p2, v2, :cond_0

    move-object p0, v8

    goto :goto_0

    .line 1546
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v5, "(_data like ? or _data like ? ) and title not like \"%BurstSnap%\" and title like \"%IMG%\""

    .line 1551
    invoke-static {}, Lcom/android/camera/data/CameraDataAdapter;->getCameraSavePath()[Ljava/lang/String;

    move-result-object v6

    const-string v7, "date_added DESC, _id DESC LIMIT 1"

    move-object v3, p1

    .line 1546
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    .line 1543
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-nez p0, :cond_2

    return-object v8

    :cond_2
    const-string p1, "cursor end --"

    .line 1559
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1560
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    .line 1562
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1563
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1565
    :cond_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 1566
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, " getPathFromUri path = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :catch_0
    return-object v8
.end method

.method private getPathFromUriNotBurst()Ljava/lang/String;
    .locals 2

    .line 1521
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v0, "content://media/secret/images/media"

    .line 1522
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/camera/CameraActivity;->getPathFromUri(Landroid/net/Uri;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1524
    :cond_0
    sget-object v0, Lcom/android/camera/data/LocalMediaData$PhotoData;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v0, v1}, Lcom/android/camera/CameraActivity;->getPathFromUri(Landroid/net/Uri;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getScreenOffTime()I
    .locals 1

    .line 3786
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "screen_off_timeout"

    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private getShareIntentFromType(Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    const-string v0, "video/"

    .line 2005
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "android.intent.action.SEND"

    if-eqz v0, :cond_1

    .line 2006
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mVideoShareIntent:Landroid/content/Intent;

    if-nez p1, :cond_0

    .line 2007
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mVideoShareIntent:Landroid/content/Intent;

    const-string v0, "video/*"

    .line 2008
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2010
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mVideoShareIntent:Landroid/content/Intent;

    return-object p0

    :cond_1
    const-string v0, "image/"

    .line 2011
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2012
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mImageShareIntent:Landroid/content/Intent;

    if-nez p1, :cond_2

    .line 2013
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mImageShareIntent:Landroid/content/Intent;

    const-string v0, "image/*"

    .line 2014
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2016
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mImageShareIntent:Landroid/content/Intent;

    return-object p0

    .line 2018
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "unsupported mimeType "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_Activity"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private hasCriticalPermissions()Z
    .locals 1

    const-string v0, "android.permission.CAMERA"

    .line 3601
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 3603
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 3605
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private hasLocationPermission()Z
    .locals 1

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 3616
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private hidePanoStitchingProgress()V
    .locals 0

    .line 0
    return-void
.end method

.method private hideUndoDeletionBar(Z)V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "Hiding undo deletion bar"

    .line 5547
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 5548
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    .line 5549
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 5551
    invoke-virtual {v0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    .line 5552
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    .line 5553
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$50;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$50;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 5554
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 5575
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    .line 5577
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private initDataAdapter()V
    .locals 12

    const-string v0, "CAM_Activity"

    const-string v1, "initDataAdapter"

    .line 3112
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3113
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->checkSavePath()V

    .line 3114
    new-instance v0, Lcom/android/camera/data/CameraPreviewData;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/camera/data/CameraPreviewData;-><init>(Landroid/view/View;II)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraPreviewData:Lcom/android/camera/data/CameraPreviewData;

    .line 3118
    new-instance v0, Lcom/android/camera/data/FixedFirstDataAdapter;

    new-instance v1, Lcom/android/camera/data/CameraDataAdapter;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    .line 3120
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0602b0

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {v1, v2}, Lcom/android/camera/data/CameraDataAdapter;-><init>(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraPreviewData:Lcom/android/camera/data/CameraPreviewData;

    invoke-direct {v0, v1, v2}, Lcom/android/camera/data/FixedFirstDataAdapter;-><init>(Lcom/android/camera/data/LocalDataAdapter;Lcom/android/camera/data/LocalData;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mWrappedDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    .line 3123
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    .line 3124
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07008e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 3123
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FilmStripView;->setViewGap(I)V

    .line 3127
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mFilmStripListener:Lcom/android/camera/ui/FilmStripView$Listener;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FilmStripView;->setListener(Lcom/android/camera/ui/FilmStripView$Listener;)V

    .line 3128
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 3129
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mWrappedDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    .line 3131
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    if-eqz v3, :cond_3

    .line 3132
    invoke-virtual {v3, v0}, Lcom/android/camera/ui/FilmStripView;->setDataAdapter(Lcom/android/camera/ui/FilmStripView$DataAdapter;)V

    goto :goto_0

    .line 3138
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "is_snapshot"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3139
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mWrappedDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    .line 3140
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    if-eqz v3, :cond_1

    .line 3141
    invoke-virtual {v3, v0}, Lcom/android/camera/ui/FilmStripView;->setDataAdapter(Lcom/android/camera/ui/FilmStripView$DataAdapter;)V

    .line 3143
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_2

    .line 3144
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/android/camera/data/LocalDataAdapter;->requestLoad(Landroid/content/ContentResolver;)V

    .line 3145
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mDataRequested:Z

    .line 3148
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v3, 0x7f0c00d9

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    .line 3150
    new-instance v0, Lcom/android/camera/CameraActivity$21;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$21;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3156
    new-instance v0, Lcom/android/camera/data/FixedLastDataAdapter;

    iget-object v10, p0, Lcom/android/camera/CameraActivity;->mWrappedDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    new-instance v11, Lcom/android/camera/data/SimpleViewData;

    .line 3160
    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    .line 3161
    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v11

    invoke-direct/range {v3 .. v9}, Lcom/android/camera/data/SimpleViewData;-><init>(Landroid/view/View;IIIII)V

    invoke-direct {v0, v10, v11}, Lcom/android/camera/data/FixedLastDataAdapter;-><init>(Lcom/android/camera/data/LocalDataAdapter;Lcom/android/camera/data/LocalData;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    .line 3164
    invoke-interface {v0}, Lcom/android/camera/data/LocalDataAdapter;->flush()V

    .line 3165
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    if-eqz v0, :cond_3

    .line 3166
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/FilmStripView;->setDataAdapter(Lcom/android/camera/ui/FilmStripView$DataAdapter;)V

    .line 3172
    :cond_3
    :goto_0
    new-instance v0, Lcom/android/camera/data/LocalMediaObserver;

    invoke-direct {v0}, Lcom/android/camera/data/LocalMediaObserver;-><init>()V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    .line 3173
    new-instance v0, Lcom/android/camera/data/LocalMediaObserver;

    invoke-direct {v0}, Lcom/android/camera/data/LocalMediaObserver;-><init>()V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    .line 3176
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3177
    invoke-static {v1}, Landroid/system/Os;->umask(I)I

    .line 3178
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://media/secret/images/media"

    .line 3179
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    .line 3178
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 3181
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://media/secret/video/media"

    .line 3182
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    .line 3181
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_1

    .line 3185
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 3188
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 3194
    :goto_1
    new-instance v0, Lcom/android/camera/CameraActivity$SimpleModeContentObserver;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$SimpleModeContentObserver;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mSimpleModeObserver:Landroid/database/ContentObserver;

    .line 3195
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "simple_mode"

    .line 3196
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mSimpleModeObserver:Landroid/database/ContentObserver;

    .line 3195
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 3199
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->registerSDcardMountedReceiver()V

    .line 3200
    invoke-static {}, Lcom/android/camera/Storage;->initStorageDir()V

    return-void
.end method

.method private initIntent()V
    .locals 8

    .line 2909
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "secret check:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 2913
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 2914
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "snapdragoncamera_version: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 2916
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 2919
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    .line 2920
    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.media.action.STILL_IMAGE_CAMERA_SECURE"

    .line 2921
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "com.android.camera.CameraGestureActivity"

    const/4 v5, 0x1

    if-nez v3, :cond_1

    .line 2922
    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const-string v3, "secure_camera"

    .line 2925
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    goto :goto_2

    .line 2923
    :cond_1
    :goto_1
    iput-boolean v5, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    .line 2927
    :goto_2
    iget-boolean v3, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-nez v3, :cond_2

    const-string v3, "show_when_lock"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2929
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2930
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    .line 2931
    iget v6, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v7, 0x80000

    or-int/2addr v6, v7

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 2932
    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2933
    iget v2, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v4, 0x200000

    or-int/2addr v2, v4

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    const-string v2, "power"

    .line 2934
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 2935
    invoke-virtual {v2, v5, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 2936
    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->acquire()V

    const-string v2, "acquire wake lock"

    .line 2937
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2939
    :cond_3
    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2942
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 2944
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mScreenOffReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_4
    return-void
.end method

.method private initUI()V
    .locals 5

    const-string v0, "initUI"

    const-string v1, "CAM_Activity"

    .line 2973
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "setContentView start"

    .line 2974
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f0c0027

    .line 2975
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    const-string v0, "setContentView end"

    .line 2976
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f090143

    .line 2977
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/FilmStripView;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    .line 2978
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c0025

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 2979
    invoke-virtual {v0, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f09009d

    .line 2980
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const-string v2, "inflate camera.xml end"

    .line 2981
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2982
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mActionBar:Landroidx/appcompat/app/ActionBar;

    .line 2983
    invoke-virtual {p0, v4}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    .line 2985
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v3, 0x7f09009b

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    .line 2986
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v3, 0x7f09007f

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    .line 2987
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v3, 0x7f090381

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    .line 2988
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v3, 0x7f09025f

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    const v2, 0x7f09022d

    .line 2989
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/ThumbnailImageView;

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const v3, 0x7f09022e

    .line 2990
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v2, v0}, Lcom/android/camera/ui/ThumbnailImageView;->setThumbVideo(Lcom/android/camera/ui/RotateImageView;)V

    .line 2992
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v2, 0x7f090295

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    .line 2993
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v2, 0x7f090296

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover2:Landroid/widget/ImageView;

    .line 2994
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v2, 0x7f090298

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    .line 2995
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v2, 0x7f090297

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCoverBlack:Landroid/widget/ImageView;

    .line 2996
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v2, 0x7f090004

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    .line 2998
    new-instance v0, Lcom/android/camera/AnimationManager;

    invoke-direct {v0, p0}, Lcom/android/camera/AnimationManager;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    const-string p0, "initUI end"

    .line 2999
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private initVersion()V
    .locals 8

    const-string p0, "ro.software.version"

    const-string v0, ""

    .line 4055
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "ro.hmct.sw.internal.version"

    .line 4056
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ro.build.date"

    .line 4057
    invoke-static {v2, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ro.product.build.date"

    .line 4058
    invoke-static {v3, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ro.build.product"

    .line 4059
    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ro.product.model"

    .line 4060
    invoke-static {v5, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "ro.build.type"

    .line 4061
    invoke-static {v6, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4062
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onResume version = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \n versionInternal = "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \n versionDate = "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \n versionBuildDate = "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \n versionBuildProduct = "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \n versionBuildModel = "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \n versionBuildType = "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_Activity"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static insertUEDModule(Landroid/content/Context;I)V
    .locals 1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_9

    const/16 v0, 0x8

    if-eq p1, v0, :cond_8

    const/16 v0, 0xe

    if-eq p1, v0, :cond_7

    const/16 v0, 0x25

    if-eq p1, v0, :cond_6

    const/16 v0, 0xb

    if-eq p1, v0, :cond_5

    const/16 v0, 0xc

    if-eq p1, v0, :cond_4

    const/16 v0, 0x13

    if-eq p1, v0, :cond_3

    const/16 v0, 0x14

    if-eq p1, v0, :cond_2

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_1

    const/16 v0, 0x20

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    :pswitch_0
    const-string p1, "CAMERA_HDR"

    goto :goto_0

    :pswitch_1
    const-string p1, "CAMERA_FRONT_BOKEN"

    goto :goto_0

    :pswitch_2
    const-string p1, "CAMERA_RAPID_BLIND_SHOT"

    goto :goto_0

    :cond_0
    const-string p1, "CAMERA_MODULE_PROXY_VIDEO_SLOWMOTION"

    goto :goto_0

    :cond_1
    const-string p1, "CAMERA_MODULE_PROXY_VIDEO_TIMELAPS"

    goto :goto_0

    :cond_2
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_ULTRA_WIDEANGLE"

    goto :goto_0

    :cond_3
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_MACRO_DISTANCE"

    goto :goto_0

    :cond_4
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_BACK_BOKEH"

    goto :goto_0

    :cond_5
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_NIGHT"

    goto :goto_0

    :cond_6
    const-string p1, "CAMERA_MODULE_PROXY_VIDEO_MACRO_DISTANCE"

    goto :goto_0

    :cond_7
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_FOUR_CELL"

    goto :goto_0

    :cond_8
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_MANUAL"

    goto :goto_0

    :cond_9
    const-string p1, "CAMERA_MODULE_PROXY_PHOTO_FILTER"

    .line 6502
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 6503
    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->insertUEData(Landroid/content/Context;Ljava/lang/String;)V

    :cond_a
    return-void

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static insertUEData(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    const-string v0, "***insertUEData ***"

    const-string v1, "CAM_Activity"

    .line 6426
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "ro.hmct.usage.tracking"

    const-string v2, "1"

    .line 6427
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "com.hmct.userexperienceprogram"

    .line 6428
    invoke-static {p0, v0}, Lcom/android/camera/CameraActivity;->checkPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 6429
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6430
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "1.0|102|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6431
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertUEData content = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6432
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "pkgName"

    const-string v3, "com.motorola.odm.camera3"

    .line 6433
    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "content"

    .line 6434
    invoke-virtual {v0, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 6436
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/android/camera/CameraActivity;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "insertUEData content failed "

    .line 6438
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private isModuleChangeForVideoAndPhoto(I)Z
    .locals 1

    .line 4820
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x1e

    if-ne p0, v0, :cond_0

    if-nez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isModuleQuickChangeForVideoAndPhoto(I)Z
    .locals 1

    .line 4814
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result p0

    const/16 v0, 0x1e

    if-ne p0, v0, :cond_0

    if-nez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isPieMenuEnabled()Z
    .locals 1

    .line 1040
    sget-boolean v0, Lcom/android/camera/CameraActivity;->PIE_MENU_ENABLED:Z

    return v0
.end method

.method private isStartRequsetPermission()Z
    .locals 9

    .line 3818
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "request_permission"

    const/4 v2, 0x0

    .line 3819
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 3821
    iget-boolean v4, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-nez v4, :cond_6

    if-nez v3, :cond_0

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasLocationPermission()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result v3

    if-nez v3, :cond_6

    .line 3822
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v3

    const-string v4, "CAM_Activity"

    const/4 v5, 0x1

    if-nez v3, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, "Start PermissionActivity"

    .line 3833
    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3834
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/camera/PermissionsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x4000000

    .line 3835
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 3836
    invoke-virtual {p0}, Landroid/app/Activity;->isVoiceInteraction()Z

    move-result v1

    const-string v3, "VoiceIntent"

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isVoiceInteractionRoot()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 3837
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "preIntent"

    .line 3838
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 3840
    :cond_4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 3845
    iput-boolean v5, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    move v2, v5

    goto :goto_1

    :cond_5
    :goto_0
    const-string v3, "Start Request Permission"

    .line 3823
    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v4, "android.permission.ACCESS_FINE_LOCATION"

    const-string v6, "android.permission.CAMERA"

    const-string v7, "android.permission.RECORD_AUDIO"

    const-string v8, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 3824
    filled-new-array {v6, v7, v8, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 3827
    invoke-virtual {p0, v3, v5}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 3828
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3829
    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3830
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    :goto_1
    return v2
.end method

.method private synthetic lambda$checkLensSdkAvailability$1(I)V
    .locals 2

    .line 4271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4272
    iput p1, p0, Lcom/android/camera/CameraActivity;->mLensApiStatus:I

    if-nez p1, :cond_0

    const-string p0, "LENS_READY"

    .line 4274
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string p0, "LENS NO READY"

    .line 4276
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static synthetic lambda$gotoGoogleLens$0(I)V
    .locals 2

    .line 1258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "launchLensActivity, status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_Activity"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$setAnim$2()V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "postDelayed startLightCircleAnimation."

    .line 5362
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f090097

    .line 5363
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->cameraControlsLayout:Landroid/widget/FrameLayout;

    .line 5364
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->startLightCircleAnimation()V

    return-void
.end method

.method private synthetic lambda$setModeSwipeNavVisible$4(Z)V
    .locals 1

    .line 5670
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    .line 5671
    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    const/16 p1, 0x22

    if-eq p0, p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p0, 0x4

    .line 5670
    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$startLightCircleAnimation$3()V
    .locals 1

    .line 5381
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->cameraControlsLayout:Landroid/widget/FrameLayout;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private needShowBlurAnimEarly()Z
    .locals 2

    .line 5059
    iget v0, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    if-eq p0, v1, :cond_1

    const/16 v1, 0xc

    if-eq v0, v1, :cond_1

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private openModule(Lcom/android/camera/IModuleProxy;)V
    .locals 2

    .line 5448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "moduleProxy.init start"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5449
    new-instance v0, Lcom/android/camera/CameraActivity$45;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/CameraActivity$45;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/IModuleProxy;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private performDeletion()V
    .locals 1

    .line 5495
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 5498
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->hideUndoDeletionBar(Z)V

    .line 5499
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0, p0}, Lcom/android/camera/data/LocalDataAdapter;->executeDeletion(Landroid/content/Context;)Z

    .line 5501
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v0

    .line 5502
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->updateActionBarMenu(I)V

    .line 5503
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mFilmStripListener:Lcom/android/camera/ui/FilmStripView$Listener;

    invoke-interface {p0, v0}, Lcom/android/camera/ui/FilmStripView$Listener;->onCurrentDataCentered(I)V

    return-void
.end method

.method private preInit()V
    .locals 4

    const-string v0, "preInit +"

    const-string v1, "CAM_Activity"

    .line 2950
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2951
    new-instance v0, Lcom/google/lens/sdk/LensApi;

    invoke-direct {v0, p0}, Lcom/google/lens/sdk/LensApi;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLensApi:Lcom/google/lens/sdk/LensApi;

    .line 2952
    new-instance v0, Lcom/android/camera/CameraActivity$MainHandler;

    invoke-virtual {p0}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lcom/android/camera/CameraActivity$MainHandler;-><init>(Lcom/android/camera/CameraActivity;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    .line 2954
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2955
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    .line 2956
    invoke-virtual {v2, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2957
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/android/camera/CameraActivity;->mScreenWidth:I

    .line 2958
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/android/camera/CameraActivity;->mScreenHeight:I

    .line 2959
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mScreenWidth x mScreenHeight = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mScreenWidth:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " x "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mScreenHeight:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2960
    sget-boolean v0, Lcom/android/camera/util/ApiHelper;->HAS_ROTATION_ANIMATION:Z

    if-eqz v0, :cond_0

    .line 2961
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->setRotationAnimation()V

    .line 2964
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "intent.action.STOP_APP"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 2965
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.LOCALE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 2967
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mFinishAppReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x2

    invoke-virtual {p0, v2, v0, v3}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 2968
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, v1, v3}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private reStart()V
    .locals 2

    .line 6508
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 6509
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 6510
    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 6511
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/android/camera/CameraActivity;->mScreenWidth:I

    .line 6512
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/android/camera/CameraActivity;->mScreenHeight:I

    .line 6513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "restart mScreenWidth x mScreenHeight = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CameraActivity;->mScreenWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CameraActivity;->mScreenHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6514
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    if-eqz p0, :cond_0

    .line 6515
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->reStart()V

    :cond_0
    return-void
.end method

.method private registerAutoTestReceiver()V
    .locals 3

    .line 2554
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.android.camera.autotest"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 2556
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAutoTestReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private registerSDcardMountedReceiver()V
    .locals 3

    .line 873
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.MEDIA_MOUNTED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_SHARED"

    .line 874
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_UNMOUNTED"

    .line 875
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_BAD_REMOVAL"

    .line 876
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "file"

    .line 877
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 878
    new-instance v1, Lcom/android/camera/CameraActivity$6;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$6;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->mSDcardMountedReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    .line 915
    invoke-virtual {p0, v1, v0, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private removeData(I)V
    .locals 1

    .line 2356
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0, p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->removeData(Landroid/content/Context;I)V

    .line 2357
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    .line 2358
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showUndoDeletionBar()V

    goto :goto_0

    .line 2362
    :cond_0
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    .line 2363
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->performDeletion()V

    :goto_0
    return-void
.end method

.method private resetScreenBrightness()V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "resetScreenBrightness"

    .line 5903
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5904
    new-instance v0, Lcom/android/camera/CameraActivity$52;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$52;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private rotateIcons(Landroid/view/ViewGroup;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 743
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 746
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 748
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 749
    instance-of v3, v2, Lcom/android/camera/ui/Rotatable;

    if-eqz v3, :cond_2

    .line 750
    check-cast v2, Lcom/android/camera/ui/Rotatable;

    iget v3, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Lcom/android/camera/ui/Rotatable;->setOrientation(IZ)V

    goto :goto_1

    .line 751
    :cond_2
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    .line 752
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/android/camera/CameraActivity;->rotateIcons(Landroid/view/ViewGroup;)V

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private setExifLocation(Ljava/lang/String;Landroid/location/Location;)V
    .locals 4

    const-string v0, "CAM_Activity"

    if-nez p2, :cond_0

    return-void

    .line 2301
    :cond_0
    :try_start_0
    new-instance v1, Landroid/media/ExifInterface;

    invoke-direct {v1, p1}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2306
    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/android/camera/CameraActivity;->doubleToLocation(D)Ljava/lang/String;

    move-result-object p1

    .line 2307
    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/android/camera/CameraActivity;->doubleToLocation(D)Ljava/lang/String;

    move-result-object p0

    const-string p2, "GPSLongitude"

    .line 2308
    invoke-virtual {v1, p2, p1}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "GPSLatitude"

    .line 2309
    invoke-virtual {v1, p1, p0}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "GPSAltitude"

    const-string p1, "0"

    .line 2310
    invoke-virtual {v1, p0, p1}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 2312
    :try_start_1
    invoke-virtual {v1}, Landroid/media/ExifInterface;->saveAttributes()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    const-string p0, "setExifLocation can\'t save exif"

    .line 2314
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_1
    move-exception p0

    .line 2303
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setExifLocation-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setLcdBrightness()V
    .locals 3

    .line 5763
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 5765
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "screen_brightness"

    .line 5766
    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    const-string v2, "screen_brightness_mode"

    .line 5767
    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/camera/CameraActivity;->brightness_mode:I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 5769
    iput v0, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    .line 5770
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "changeLcdBrightness SettingNotFoundException: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_Activity"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private setMenuItemVisible(Landroid/view/Menu;IZ)V
    .locals 0

    .line 2156
    invoke-interface {p1, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2158
    invoke-interface {p0, p3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_0
    return-void
.end method

.method private setModuleProxyFromIndex(I)V
    .locals 2

    .line 5424
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    .line 5425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createModuleProxy start mode index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5426
    invoke-static {p0, p1}, Lcom/android/camera/ModuleProxyFactory;->createModuleProxy(Lcom/android/camera/CameraActivity;I)Lcom/android/camera/IModuleProxy;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    const-string p0, "createModuleProxy end"

    .line 5427
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setNfcBeamPushUri(Landroid/net/Uri;)V
    .locals 1

    .line 1492
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mNfcPushUris:[Landroid/net/Uri;

    const/4 v0, 0x0

    aput-object p1, p0, v0

    return-void
.end method

.method private setPanoramaShareIntent(Landroid/net/Uri;)V
    .locals 2

    .line 2023
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareIntent:Landroid/content/Intent;

    if-nez v0, :cond_0

    .line 2024
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareIntent:Landroid/content/Intent;

    .line 2026
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareIntent:Landroid/content/Intent;

    const-string v1, "application/vnd.google.panorama360+jpg"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2027
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareIntent:Landroid/content/Intent;

    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2028
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    if-eqz p1, :cond_1

    .line 2029
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareIntent:Landroid/content/Intent;

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/ShareActionProvider;->setShareIntent(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method

.method private setPreviewControlsVisibility(Z)V
    .locals 0

    .line 5620
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz p0, :cond_0

    .line 5621
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->onPreviewFocusChanged(Z)V

    :cond_0
    return-void
.end method

.method private setRotationAnimation()V
    .locals 2

    .line 3238
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 3239
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 3240
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->rotationAnimation:I

    .line 3241
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private setStandardShareIntent(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 1

    .line 1987
    invoke-direct {p0, p2}, Lcom/android/camera/CameraActivity;->getShareIntentFromType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/CameraActivity;->mStandardShareIntent:Landroid/content/Intent;

    if-eqz p2, :cond_0

    const-string v0, "android.intent.extra.STREAM"

    .line 1989
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1990
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mStandardShareIntent:Landroid/content/Intent;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1991
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mStandardShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    if-eqz p1, :cond_0

    .line 1992
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mStandardShareIntent:Landroid/content/Intent;

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/ShareActionProvider;->setShareIntent(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method private setSystemBarsVisibility(ZZ)V
    .locals 2

    .line 1347
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1348
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1350
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibilityFull()V

    .line 1351
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBar:Landroidx/appcompat/app/ActionBar;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBar;->isShowing()Z

    move-result v0

    if-eq p1, v0, :cond_2

    if-eqz p1, :cond_1

    .line 1354
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBar:Landroidx/appcompat/app/ActionBar;

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBar;->hide()V

    goto :goto_0

    .line 1356
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBar:Landroidx/appcompat/app/ActionBar;

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBar;->hide()V

    .line 1358
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mOnActionBarVisibilityListener:Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;

    if-eqz v0, :cond_2

    .line 1359
    invoke-interface {v0, p1}, Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;->onActionBarVisibilityChanged(Z)V

    :cond_2
    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 1365
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const-wide/16 p1, 0xbb8

    invoke-virtual {p0, v1, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_3
    return-void
.end method

.method private setupModuleIndex()I
    .locals 8

    .line 2854
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 2855
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setupModuleIndex action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_Activity"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "android.media.action.VIDEO_CAPTURE"

    .line 2856
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 p0, 0x22

    goto/16 :goto_6

    :cond_0
    const-string v1, "android.media.action.VIDEO_CAMERA"

    .line 2858
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x1e

    if-eqz v1, :cond_1

    :goto_0
    move p0, v3

    goto/16 :goto_6

    :cond_1
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA"

    .line 2860
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    :goto_1
    move p0, v4

    goto/16 :goto_6

    :cond_2
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA_SECURE"

    .line 2862
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, "android.media.action.IMAGE_CAPTURE"

    .line 2864
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "android.media.action.IMAGE_CAPTURE_SECURE"

    .line 2865
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_5

    :cond_4
    const-string v1, "com.android.camera.action.MACRO"

    .line 2868
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 p0, 0x13

    goto/16 :goto_6

    :cond_5
    const-string v1, "com.android.camera.action.ULTRA_WIDE"

    .line 2870
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "on"

    if-eqz v1, :cond_6

    .line 2872
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_wide_angle_state_key"

    invoke-virtual {p0, v0, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_1

    :cond_6
    const-string v1, "android.camera.action.SHORTCUT_SELFIE"

    .line 2873
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_1

    :cond_7
    const-string v1, "android.camera.action.SHORTCUT_VIDEO"

    .line 2875
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_0

    :cond_8
    const-string v1, "android.camera.action.SHORTCUT_BOKEH"

    .line 2877
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v6, 0xc

    if-eqz v1, :cond_9

    :goto_2
    move p0, v6

    goto/16 :goto_6

    :cond_9
    const-string v1, "android.camera.action.SHORTCUT_NIGHT"

    .line 2879
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xb

    if-eqz v0, :cond_a

    :goto_3
    move p0, v1

    goto/16 :goto_6

    .line 2881
    :cond_a
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v7, "mode_auto"

    invoke-virtual {v0, v7, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_1

    .line 2883
    :cond_b
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v7, "mode_selfie"

    invoke-virtual {v0, v7, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_1

    .line 2885
    :cond_c
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v7, "mode_video"

    invoke-virtual {v0, v7, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_0

    .line 2887
    :cond_d
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "mode_wideangle"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_e

    const/16 p0, 0x32

    goto :goto_6

    .line 2889
    :cond_e
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "mode_bokeh"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_2

    .line 2891
    :cond_f
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "mode_night"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_3

    .line 2896
    :cond_10
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pref_camera2_keep_mode_key"

    const-string v1, "off"

    .line 2897
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2899
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "pref_camera2_last_mode_key"

    .line 2900
    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_4

    :cond_11
    move p0, v4

    .line 2902
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "modevalue = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", keepst = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 2867
    :cond_12
    :goto_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    if-eqz p0, :cond_13

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_id_key"

    const-string v1, "0"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_13
    const/16 p0, 0x9

    :goto_6
    return p0
.end method

.method private setupNfcBeamPush()V
    .locals 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    .line 1471
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1476
    :cond_0
    sget-boolean v1, Lcom/android/camera/util/ApiHelper;->HAS_SET_BEAM_PUSH_URIS:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const/4 v1, 0x0

    new-array v1, v1, [Landroid/app/Activity;

    .line 1478
    invoke-virtual {v0, v2, p0, v1}, Landroid/nfc/NfcAdapter;->setNdefPushMessage(Landroid/nfc/NdefMessage;Landroid/app/Activity;[Landroid/app/Activity;)V

    return-void

    .line 1482
    :cond_1
    invoke-virtual {v0, v2, p0}, Landroid/nfc/NfcAdapter;->setBeamPushUris([Landroid/net/Uri;Landroid/app/Activity;)V

    .line 1483
    new-instance v1, Lcom/android/camera/CameraActivity$11;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$11;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1, p0}, Landroid/nfc/NfcAdapter;->setBeamPushUrisCallback(Landroid/nfc/NfcAdapter$CreateBeamUrisCallback;Landroid/app/Activity;)V

    return-void
.end method

.method private showAlertDialog()V
    .locals 3

    .line 3091
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "net_dialog_show"

    const/4 v2, 0x1

    .line 3093
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 3109
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showAlertLocationDialog()V

    return-void
.end method

.method private showDisableARDialog()V
    .locals 10

    .line 6043
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 6044
    new-instance v7, Lcom/android/camera/CameraActivity$60;

    invoke-direct {v7, p0}, Lcom/android/camera/CameraActivity$60;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 6051
    new-instance v8, Lcom/android/camera/CameraActivity$61;

    invoke-direct {v8, p0}, Lcom/android/camera/CameraActivity$61;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 6059
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mVisionDialog:Landroid/app/AlertDialog;

    const v2, 0x7f120179

    const v3, 0x7f12017a

    const/4 v4, 0x0

    const v5, 0x7f120920

    const/4 v6, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v0 .. v9}, Lcom/android/camera/CaptureUI;->showVisionDialog(Landroid/app/AlertDialog;IIIILandroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/content/DialogInterface$OnCancelListener;)V

    .line 6061
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

.method private showLowBatteryDialog()V
    .locals 3

    .line 5954
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 5955
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1200bb

    .line 5956
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f120212

    .line 5957
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CameraActivity$55;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$55;-><init>(Lcom/android/camera/CameraActivity;)V

    const v2, 0x7f120920

    .line 5958
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5965
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    .line 5966
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 5967
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 5968
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/camera/CameraActivity$56;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$56;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_0
    return-void
.end method

.method private showOpenCameraErrorDialog()V
    .locals 1

    .line 5658
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f1201b1

    .line 5659
    invoke-static {p0, v0}, Lcom/android/camera/util/CameraUtil;->showErrorAndFinish(Landroid/app/Activity;I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f120108

    .line 5662
    invoke-static {p0, v0}, Lcom/android/camera/util/CameraUtil;->showErrorAndFinish(Landroid/app/Activity;I)V

    :goto_0
    return-void
.end method

.method private showPanoStitchingProgress()V
    .locals 0

    .line 0
    return-void
.end method

.method private specialProcessForVideoAndPhotoChange(ILcom/android/camera/IModuleProxy;)V
    .locals 3

    .line 4908
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    iput v0, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    .line 4909
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLastModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 4910
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    .line 4911
    iput-object p2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    const/4 p1, 0x1

    .line 4912
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 4914
    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->checkCameraStateToOpened()V

    .line 4915
    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/android/camera/CaptureModule;->setPauseForQuickChangeModule(Z)V

    const-string p2, "CAM_Activity"

    const-string v1, "specialProcessForVideoAndPhotoChange restartSession"

    .line 4916
    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4917
    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p2, v0}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    .line 4919
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p2

    invoke-interface {p2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p2

    if-ne p1, p2, :cond_0

    .line 4921
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v1, "pref_camera2_flashmode_key"

    invoke-virtual {p1, v1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 4922
    iget v1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    if-nez v1, :cond_0

    .line 4923
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_flashmode_key_last"

    invoke-virtual {v1, v2, p1, p2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 4927
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->postInit()V

    .line 4928
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->onModuleSelected()V

    .line 4930
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mForceReleaseCamera:Z

    .line 4931
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    iget p2, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    invoke-virtual {p1, p2}, Lcom/android/camera/CaptureModule;->onOrientationChanged(I)V

    .line 4932
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    if-eqz p1, :cond_1

    .line 4933
    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p2, p1}, Lcom/android/camera/CaptureModule;->onMediaSaveServiceConnected(Lcom/android/camera/MediaSaveService;)V

    .line 4935
    :cond_1
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 4936
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 4938
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {p1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 4939
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "wide"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 4940
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/high16 p1, 0x3f000000    # 0.5f

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    goto :goto_0

    .line 4942
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    :goto_0
    return-void
.end method

.method private specialProcessForVideoAndPhotoQuickChange(I)V
    .locals 9

    const-string v0, "CAM_Activity"

    .line 4828
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "specialProcessForVideoAndPhotoQuickChange : moduleIndexForQuick = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mCurrentIndexForQuick = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mLastIndexForQuick = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4832
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isShortCutIntent()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    if-nez v0, :cond_0

    const-string v0, "CAM_Activity"

    const-string v1, "onModuleSelected middle return"

    .line 4833
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4834
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    const/4 v0, 0x0

    .line 4835
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 4836
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureModule;->setPauseForQuickChangeModule(Z)V

    .line 4837
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->firstLines:Ljava/util/List;

    .line 4838
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4841
    :cond_0
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iput v0, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    .line 4842
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLastModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4843
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    .line 4844
    invoke-static {p0, p1}, Lcom/android/camera/ModuleProxyFactory;->createModuleProxy(Lcom/android/camera/CameraActivity;I)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4845
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    iget v3, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    const/16 v4, 0xd0

    invoke-virtual {v1, v4, v2, v3, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4846
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const-string v0, "CAM_Activity"

    .line 4847
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendMessage("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4848
    sget-object v0, Lcom/android/camera/CameraActivity;->moduleLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4849
    :try_start_0
    sget v1, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    .line 4850
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4859
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050038

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->needShowBlurAnimEarly()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isShortCutIntent()Z

    move-result v0

    if-nez v0, :cond_2

    .line 4861
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4862
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getPreviewCoverBlurBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 4864
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v4, v0

    .line 4866
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v7, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4867
    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v8

    .line 4866
    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 4870
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/camera/CameraActivity$41;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CameraActivity$41;-><init>(Lcom/android/camera/CameraActivity;I)V

    const-wide/16 p0, 0x15e

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception p0

    .line 4850
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private startBackgroungThread()V
    .locals 2

    .line 2779
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Background"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundThread:Landroid/os/HandlerThread;

    .line 2780
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 2781
    new-instance v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mBackgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/camera/CameraActivity$MyBackgroundHandler;-><init>(Lcom/android/camera/CameraActivity;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method private startLightCircleAnimation()V
    .locals 12

    .line 5375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCameraIdToSwitch = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCameraIdToSwitch:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cameraControlsLayout is null :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->cameraControlsLayout:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5376
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraIdToSwitch:Ljava/lang/String;

    const-string v3, "1"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->cameraControlsLayout:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    goto :goto_1

    .line 5381
    :cond_1
    :try_start_0
    new-instance v0, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda0;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5382
    new-instance v0, Landroid/view/animation/AnimationSet;

    invoke-direct {v0, v2}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 5384
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f99999a    # 1.2f

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f99999a    # 1.2f

    const/4 v8, 0x1

    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v10, 0x1

    const/high16 v11, 0x3f000000    # 0.5f

    move-object v3, v2

    invoke-direct/range {v3 .. v11}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 5388
    new-instance v3, Landroid/view/animation/AlphaAnimation;

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3dcccccd    # 0.1f

    invoke-direct {v3, v4, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v4, 0x5dc

    .line 5389
    invoke-virtual {v2, v4, v5}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    const/4 v6, -0x1

    .line 5390
    invoke-virtual {v2, v6}, Landroid/view/animation/ScaleAnimation;->setRepeatCount(I)V

    .line 5391
    invoke-virtual {v3, v6}, Landroid/view/animation/AlphaAnimation;->setRepeatCount(I)V

    .line 5392
    invoke-virtual {v0, v4, v5}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    .line 5393
    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 5394
    invoke-virtual {v0, v3}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 5395
    new-instance v2, Lcom/android/camera/CameraActivity$44;

    invoke-direct {v2, p0}, Lcom/android/camera/CameraActivity$44;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 5411
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 5413
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method private stopBackgroundThread()V
    .locals 1

    .line 2785
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_0

    return-void

    .line 2786
    :cond_0
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 2788
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    const/4 v0, 0x0

    .line 2789
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundThread:Landroid/os/HandlerThread;

    .line 2790
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 2792
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private takeScreenShot()Landroid/graphics/Bitmap;
    .locals 7

    .line 6309
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0804eb

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 6310
    sget-object v1, Lcom/android/camera/CameraActivity;->GETPIC_PATH:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->getPictures(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 6311
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0x2d0

    const/16 v4, 0x5a0

    invoke-static {v3, v4, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v1, :cond_1

    .line 6312
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_1

    const-string v0, "CAM_Activity"

    const-string v5, "takeScreenShot() pictures!= null"

    .line 6313
    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6314
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v5, 0x5

    if-le v0, v5, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    .line 6315
    :goto_0
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 6316
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v6, 0x1

    .line 6317
    iput v6, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 6318
    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v6, v5, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 6319
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 6323
    :cond_1
    invoke-virtual {p0, v0, v3, v4}, Lcom/android/camera/CameraActivity;->clipBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 6324
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    .line 6325
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 6326
    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    if-eqz p0, :cond_2

    .line 6327
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x0

    .line 6328
    invoke-virtual {v0, p0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_2
    if-eqz p0, :cond_3

    .line 6331
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-object v2
.end method

.method public static transparentNavBar(Landroid/view/Window;)V
    .locals 1
    .param p0    # Landroid/view/Window;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 1371
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 1374
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 1380
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 1381
    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    or-int/lit16 v0, v0, 0x700

    .line 1383
    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private unbindAPSService()V
    .locals 3

    const-string v0, "unbindAPSService"

    const-string v1, "CAM_Activity"

    .line 2387
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2388
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAPSConnection:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mAPSService:Lcom/android/camera/APSService;

    if-eqz v2, :cond_0

    .line 2389
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 2390
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAPSService:Lcom/android/camera/APSService;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/APSService;->setAPPBinded(Z)V

    .line 2391
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAPSService:Lcom/android/camera/APSService;

    invoke-virtual {v0}, Lcom/android/camera/APSService;->isDoingProcess()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "APSService stopService"

    .line 2392
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2393
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/camera/APSService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->stopService(Landroid/content/Intent;)Z

    :cond_0
    return-void
.end method

.method private unbindMediaSaveService()V
    .locals 2

    .line 2373
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mConnection:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    if-eqz v1, :cond_0

    .line 2374
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    :cond_0
    return-void
.end method

.method private updateActionBarMenu(I)V
    .locals 10

    .line 2061
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v0, p1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 2065
    :cond_0
    invoke-interface {p1}, Lcom/android/camera/data/LocalData;->getLocalDataType()I

    move-result v0

    .line 2067
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x3

    const/16 v2, 0x2bf

    const/4 v3, 0x0

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/4 v1, 0x5

    if-eq v0, v1, :cond_4

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    const/16 v2, 0x3bf

    goto :goto_0

    :cond_3
    const/16 v2, 0x85

    .line 2098
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    if-eqz v0, :cond_5

    and-int/lit8 v2, v2, 0x1

    .line 2102
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x1

    const/4 v4, 0x1

    if-eqz v1, :cond_6

    move v1, v4

    goto :goto_1

    :cond_6
    move v1, v3

    :goto_1
    const v5, 0x7f090043

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2104
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x2

    if-eqz v1, :cond_7

    move v5, v4

    goto :goto_2

    :cond_7
    move v5, v3

    :goto_2
    const v6, 0x7f09004d

    invoke-direct {p0, v0, v6, v5}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2106
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    if-eqz v1, :cond_8

    move v1, v4

    goto :goto_3

    :cond_8
    move v1, v3

    :goto_3
    const v5, 0x7f09004e

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2108
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x4

    if-eqz v1, :cond_9

    move v1, v4

    goto :goto_4

    :cond_9
    move v1, v3

    :goto_4
    const v5, 0x7f090044

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2110
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x8

    if-eqz v1, :cond_a

    move v1, v4

    goto :goto_5

    :cond_a
    move v1, v3

    :goto_5
    const v5, 0x7f090042

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2112
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x10

    if-eqz v1, :cond_b

    move v1, v4

    goto :goto_6

    :cond_b
    move v1, v3

    :goto_6
    const v5, 0x7f090050

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2114
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x20

    if-eqz v1, :cond_c

    move v1, v4

    goto :goto_7

    :cond_c
    move v1, v3

    :goto_7
    const v5, 0x7f090046

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2116
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    and-int/lit8 v1, v2, 0x40

    if-eqz v1, :cond_d

    move v1, v4

    goto :goto_8

    :cond_d
    move v1, v3

    :goto_8
    const v5, 0x7f090056

    invoke-direct {p0, v0, v5, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    and-int/lit16 v0, v2, 0x80

    if-eqz v0, :cond_e

    move v0, v4

    goto :goto_9

    :cond_e
    move v0, v3

    :goto_9
    and-int/lit16 v1, v2, 0x100

    if-eqz v1, :cond_f

    move v1, v4

    goto :goto_a

    :cond_f
    move v1, v3

    .line 2121
    :goto_a
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    const v6, 0x7f090051

    invoke-direct {p0, v5, v6, v0}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    .line 2122
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    const v7, 0x7f090052

    invoke-direct {p0, v5, v7, v1}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    if-eqz v1, :cond_12

    .line 2126
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    invoke-interface {v5, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    if-eqz v5, :cond_10

    .line 2128
    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 2129
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f120893

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 2132
    :cond_10
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    invoke-interface {v5, v7}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    if-eqz v5, :cond_11

    .line 2134
    invoke-interface {v5, v4}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 2136
    :cond_11
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/camera/CameraActivity;->setPanoramaShareIntent(Landroid/net/Uri;)V

    :cond_12
    if-eqz v0, :cond_14

    if-nez v1, :cond_13

    .line 2140
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    invoke-interface {v0, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 2142
    invoke-interface {v0, v4}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 2143
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v5, 0x7f120892

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 2146
    :cond_13
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/camera/data/LocalData;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/camera/CameraActivity;->setStandardShareIntent(Landroid/net/Uri;Ljava/lang/String;)V

    .line 2147
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->setNfcBeamPushUri(Landroid/net/Uri;)V

    .line 2150
    :cond_14
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getLatLong()[D

    move-result-object p1

    if-eqz p1, :cond_15

    move p1, v4

    goto :goto_b

    :cond_15
    move p1, v3

    .line 2151
    :goto_b
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    if-eqz p1, :cond_16

    and-int/lit16 p1, v2, 0x200

    if-eqz p1, :cond_16

    move v3, v4

    :cond_16
    const p1, 0x7f090053

    invoke-direct {p0, v0, p1, v3}, Lcom/android/camera/CameraActivity;->setMenuItemVisible(Landroid/view/Menu;IZ)V

    return-void
.end method

.method private updateLevelerViewAngle(FFF)V
    .locals 8

    mul-float v0, p1, p1

    mul-float v1, p2, p2

    add-float/2addr v0, v1

    mul-float v1, p3, p3

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 660
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    float-to-double v2, p1

    div-double/2addr v2, v0

    .line 661
    invoke-static {v2, v3}, Ljava/lang/Math;->acos(D)D

    move-result-wide v2

    const-wide v4, 0x4066800000000000L    # 180.0

    mul-double/2addr v2, v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v2, v6

    float-to-double p1, p2

    div-double/2addr p1, v0

    .line 662
    invoke-static {p1, p2}, Ljava/lang/Math;->acos(D)D

    move-result-wide p1

    mul-double/2addr p1, v4

    div-double/2addr p1, v6

    float-to-double v4, p3

    div-double/2addr v4, v0

    .line 663
    invoke-static {v4, v5}, Ljava/lang/Math;->acos(D)D

    .line 665
    iget-wide v0, p0, Lcom/android/camera/CameraActivity;->startTime:J

    const-wide/16 v4, 0x0

    cmp-long p3, v0, v4

    if-nez p3, :cond_0

    .line 666
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/CameraActivity;->startTime:J

    goto :goto_0

    .line 668
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v6, p0, Lcom/android/camera/CameraActivity;->startTime:J

    sub-long/2addr v0, v6

    const-wide/32 v6, 0xf4240

    div-long/2addr v0, v6

    iput-wide v0, p0, Lcom/android/camera/CameraActivity;->durationTime:J

    .line 671
    :goto_0
    iget-wide v0, p0, Lcom/android/camera/CameraActivity;->durationTime:J

    const-wide/16 v6, 0x3e8

    cmp-long p3, v0, v6

    if-lez p3, :cond_4

    .line 672
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p3

    iget v0, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    invoke-virtual {p3, v0}, Lcom/android/camera/CameraUI;->setLevelerViewOrientation(I)V

    .line 673
    iget p3, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    const-wide v0, 0x4056800000000000L    # 90.0

    if-nez p3, :cond_1

    .line 674
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    sub-double/2addr v0, v2

    double-to-int p2, v0

    invoke-virtual {p1, p2}, Lcom/android/camera/CameraUI;->setLevelerViewAngle(I)V

    goto :goto_1

    :cond_1
    const/16 v6, 0x5a

    if-ne p3, v6, :cond_2

    .line 676
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p3

    sub-double/2addr v0, p1

    double-to-int p1, v0

    invoke-virtual {p3, p1}, Lcom/android/camera/CameraUI;->setLevelerViewAngle(I)V

    goto :goto_1

    :cond_2
    const/16 v6, 0x10e

    if-ne p3, v6, :cond_3

    .line 678
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p3

    sub-double/2addr p1, v0

    double-to-int p1, p1

    invoke-virtual {p3, p1}, Lcom/android/camera/CameraUI;->setLevelerViewAngle(I)V

    goto :goto_1

    .line 680
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    sub-double/2addr v2, v0

    double-to-int p2, v2

    invoke-virtual {p1, p2}, Lcom/android/camera/CameraUI;->setLevelerViewAngle(I)V

    .line 682
    :goto_1
    iput-wide v4, p0, Lcom/android/camera/CameraActivity;->startTime:J

    :cond_4
    return-void
.end method

.method private updateStitchingProgress(I)V
    .locals 0

    .line 0
    return-void
.end method

.method private usingNetwork()Z
    .locals 3

    .line 2319
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/NetworkEngin;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    .line 2320
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/camera/NetworkEngin;->isWifiConnected(Landroid/content/Context;)Z

    move-result p0

    .line 2321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "usingNetwork-->isNet = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ";isWifi = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_Activity"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private valuesChange([F[F)F
    .locals 3

    .line 695
    array-length p0, p1

    array-length v0, p2

    const/high16 v1, -0x40800000    # -1.0f

    if-ne p0, v0, :cond_2

    const/4 p0, 0x1

    .line 696
    aget v0, p2, p0

    const/high16 v2, -0x3d4c0000    # -90.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_0

    const/high16 v2, -0x3d740000    # -70.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_0

    .line 697
    aget p0, p1, p0

    sub-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3fb33333    # 1.4f

    mul-float v1, p0, p1

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    .line 699
    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_2

    .line 700
    aget v0, p1, p0

    aget v2, p2, p0

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1

    move v1, v0

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method


# virtual methods
.method public OpenAppSetting(Landroid/content/Context;I)V
    .locals 4

    .line 4547
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 4548
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 4549
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 4550
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 4551
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 4552
    invoke-virtual {p0, v0, p2}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public addNoneLocationPath(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 2265
    invoke-static {p1, p2}, Lcom/android/camera/Storage;->generateFilepath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2266
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddPath:Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addNoneLocationUri(Landroid/net/Uri;)V
    .locals 0

    .line 2262
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public changeScreenBrightness(I)V
    .locals 5

    .line 5742
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->setLcdBrightness()V

    .line 5743
    iget v0, p0, Lcom/android/camera/CameraActivity;->brightness_mode:I

    if-nez v0, :cond_0

    iget v1, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    if-le v1, p1, :cond_0

    return-void

    .line 5746
    :cond_0
    iput p1, p0, Lcom/android/camera/CameraActivity;->currentBrightness:I

    .line 5747
    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->isScreenSleep:Z

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const/high16 v1, 0x437f0000    # 255.0f

    int-to-float p1, p1

    div-float/2addr p1, v1

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    if-ne v0, v1, :cond_2

    const v0, 0x3e4ccccd    # 0.2f

    add-float/2addr p1, v0

    float-to-double v0, p1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v3

    if-lez v0, :cond_2

    move p1, v2

    .line 5756
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isMaxedBrightness:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    move v2, p1

    .line 5757
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 5758
    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 5759
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public checkLensSdkAvailability()V
    .locals 2

    .line 4269
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLensApi:Lcom/google/lens/sdk/LensApi;

    new-instance v1, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda4;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1}, Lcom/google/lens/sdk/LensApi;->checkLensAvailability(Lcom/google/lens/sdk/LensApi$LensAvailabilityCallback;)V

    return-void
.end method

.method public clearLightCircle()V
    .locals 1

    const/4 v0, 0x0

    .line 5332
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mLightCircleAnimaRunning:Z

    .line 5336
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->cameraControlsLayout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 5337
    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    .line 5338
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 5341
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public clearPrivateUI()V
    .locals 1

    .line 5476
    new-instance v0, Lcom/android/camera/CameraActivity$47;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$47;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public clearScreen()V
    .locals 4

    .line 3739
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 3740
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/16 v1, 0xcf

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 3741
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->getScreenOffTime()I

    move-result p0

    int-to-long v2, p0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public clearScreenLight()V
    .locals 1

    .line 3745
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/16 v0, 0xd0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public clipBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 11

    .line 6356
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    .line 6357
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 6358
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "zoomBitmap---width:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "---height:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_Activity"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6361
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p2, p2

    int-to-float p0, p0

    div-float v1, p2, p0

    int-to-float p3, p3

    int-to-float v0, v0

    div-float v2, p3, v0

    cmpg-float v3, v1, v2

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    if-gez v3, :cond_0

    div-float/2addr p2, v2

    sub-float p2, p0, p2

    div-float/2addr p2, v4

    move v1, v2

    move v10, v5

    move v5, p2

    move p2, v10

    goto :goto_0

    :cond_0
    cmpl-float p2, v1, v2

    if-lez p2, :cond_1

    div-float/2addr p3, v1

    sub-float p2, v0, p3

    div-float/2addr p2, v4

    goto :goto_0

    :cond_1
    move p2, v5

    .line 6377
    :goto_0
    invoke-virtual {v8, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    float-to-int v4, v5

    float-to-int p3, p2

    sub-float/2addr p0, v5

    float-to-int v6, p0

    sub-float/2addr v0, p2

    float-to-int v7, v0

    const/4 v9, 0x1

    move-object v3, p1

    move v5, p3

    .line 6379
    :try_start_0
    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq p1, p0, :cond_2

    .line 6381
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object p0

    :catch_0
    move-exception p0

    .line 6385
    invoke-virtual {p0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public closeModePopupList()V
    .locals 0

    .line 864
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->closeModePopupList()V

    :cond_0
    return-void
.end method

.method public closeModePopupListForQuick()V
    .locals 1

    .line 860
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->closeModePopupList()V

    :cond_0
    return-void
.end method

.method public closeMoreTabDragView()V
    .locals 4

    .line 4947
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/camera/CameraActivity$42;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$42;-><init>(Lcom/android/camera/CameraActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public closeSettingPopupList()Z
    .locals 1

    .line 847
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLastModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->closeSettingPopupList()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 848
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->closeSettingPopupList()Z

    move-result v0

    :cond_1
    return v0
.end method

.method public closeSettingPopupListForQuick()Z
    .locals 2

    .line 854
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getLastModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getLastModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->closeSettingPopupList()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 855
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->closeSettingPopupList()Z

    move-result v0

    :cond_1
    return v0
.end method

.method public dismissRestoreDialog()V
    .locals 1

    .line 6036
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mRestoreSettingsDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 6037
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v0, 0x0

    .line 6038
    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mRestoreSettingsDialog:Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 3381
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/FilmStripView;->checkSendToModeView(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3382
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/FilmStripView;->sendToModeView(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    .line 3386
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    move v1, v0

    .line 3391
    :catch_0
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_2

    .line 3396
    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsUndoingDeletion:Z

    if-nez p1, :cond_2

    .line 3397
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->performDeletion()V

    :cond_2
    return v1
.end method

.method public enableCameraSwitch(Z)V
    .locals 0

    .line 5820
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mEnableSwitchCamera:Z

    return-void
.end method

.method public enableDeveloperMenu()V
    .locals 1

    const/4 v0, 0x1

    .line 1048
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mDeveloperMenuEnabled:Z

    return-void
.end method

.method public enableGuestureSwitch(Z)V
    .locals 0

    .line 5829
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->guesture_flag:Z

    return-void
.end method

.method public enableSwipe(Z)V
    .locals 2

    .line 5808
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableSwipe():enable = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5809
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mSwipeEnable:Z

    return-void
.end method

.method public flashIsEnable()Z
    .locals 0

    .line 5837
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mFlashEnable:Z

    return p0
.end method

.method public getAPSService()Lcom/android/camera/APSService;
    .locals 0

    .line 2258
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAPSService:Lcom/android/camera/APSService;

    return-object p0
.end method

.method public getAnimationManager()Lcom/android/camera/AnimationManager;
    .locals 0

    .line 5732
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    return-object p0
.end method

.method public getAutoFocusTime()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getBatteryLevel()V
    .locals 3

    const-string v0, "batterymanager"

    .line 6268
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    const/4 v1, 0x4

    .line 6269
    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x5

    if-gt v0, v2, :cond_0

    .line 6271
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsVideoSnapDisable:Z

    goto :goto_0

    :cond_0
    if-le v0, v2, :cond_1

    const/16 v2, 0xa

    if-gt v0, v2, :cond_1

    .line 6273
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsLowBatteryStatus:Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 6275
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsLowBatteryStatus:Z

    .line 6276
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsVideoSnapDisable:Z

    :goto_0
    return-void
.end method

.method public getBottomBlokerView()Landroid/view/View;
    .locals 0

    .line 5800
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    return-object p0
.end method

.method public getCameraState()I
    .locals 0

    .line 5841
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result p0

    return p0
.end method

.method public getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;
    .locals 0

    .line 5845
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    return-object p0
.end method

.method public getCameraUI()Lcom/android/camera/CameraUI;
    .locals 1

    .line 5688
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 5689
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    return-object p0
.end method

.method public getCaptureStartTime()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getCatureUI()Lcom/android/camera/CaptureUI;
    .locals 0

    .line 3254
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    return-object p0
.end method

.method public getControlPanelRootView()Landroid/widget/RelativeLayout;
    .locals 2

    .line 5717
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    return-object v0

    .line 5720
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    const v1, 0x7f0900d7

    .line 5722
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "CAM_Activity"

    const-string v1, "getControlPanelRootView, ViewStub iniflate warning"

    .line 5724
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5726
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v1, 0x7f0900d6

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public getCurrentModule()Lcom/android/camera/CaptureModule;
    .locals 0

    .line 5654
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    return-object p0
.end method

.method public getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 5693
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    return-object p0
.end method

.method public getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 5701
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    return-object p0
.end method

.method public getCurrentModuleProxyIndex()I
    .locals 0

    .line 5697
    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    return p0
.end method

.method public getCurrentModuleProxyIndexForQuick()I
    .locals 0

    .line 5704
    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    return p0
.end method

.method public getDataAdapter()Lcom/android/camera/data/LocalDataAdapter;
    .locals 0

    .line 1496
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    return-object p0
.end method

.method public getDataIdList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1264
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getDataIdList2()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDimCoverView()Lcom/android/camera/ui/ScreenTextView;
    .locals 2

    .line 3655
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const v1, 0x7f0902d7

    .line 3657
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "CAM_Activity"

    const-string v1, "getDimCoverView, ViewStub iniflate warning"

    .line 3659
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3661
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v0, 0x7f0902d5

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ui/ScreenTextView;

    return-object p0
.end method

.method public getFilmStripView()Lcom/android/camera/ui/FilmStripView;
    .locals 0

    .line 4345
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    return-object p0
.end method

.method public getFlashSwitcher(Landroid/view/ViewGroup;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 759
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 761
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 762
    instance-of v3, v2, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v3, :cond_1

    .line 763
    check-cast v2, Lcom/android/camera/ui/FlashSwitcher;

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mFlashSwitcher:Lcom/android/camera/ui/FlashSwitcher;

    goto :goto_1

    .line 764
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 765
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->getFlashSwitcher(Landroid/view/ViewGroup;)V

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public getFucosViewIsShowing()Z
    .locals 0

    .line 3257
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getFucosViewIsShowing()Z

    move-result p0

    return p0
.end method

.method public getGLContainer()Landroid/widget/FrameLayout;
    .locals 2

    .line 3666
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mGlContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    return-object v0

    .line 3669
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    const v1, 0x7f090167

    .line 3671
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "CAM_Activity"

    const-string v1, "getGLContainer, ViewStub iniflate warning"

    .line 3673
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3675
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v1, 0x7f090166

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mGlContainer:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getGalleryState()Z
    .locals 0

    .line 1328
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    return p0
.end method

.method public getHDRSwitcher(Landroid/view/ViewGroup;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 772
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 774
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 775
    instance-of v3, v2, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v3, :cond_1

    .line 776
    check-cast v2, Lcom/android/camera/ui/HDRSwitcher;

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mHDRSwitcher:Lcom/android/camera/ui/HDRSwitcher;

    goto :goto_1

    .line 777
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 778
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->getHDRSwitcher(Landroid/view/ViewGroup;)V

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public getInAudioRecording()Z
    .locals 0

    .line 3372
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mInAudioRecodring:Z

    return p0
.end method

.method public getInPhonoRecording()Z
    .locals 0

    .line 3366
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mInPhonoRecording:Z

    return p0
.end method

.method public getIsChangedFalshStatus()Z
    .locals 0

    .line 6141
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mFalshStatusIsChanged:Z

    return p0
.end method

.method public getIsFirstClick()Z
    .locals 0

    .line 4964
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsFirstClick:Z

    return p0
.end method

.method public getIsFirstRunShortCut()Z
    .locals 0

    .line 6219
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsFirstRunShortCut:Z

    return p0
.end method

.method public getIsHesdsetPlugged()Z
    .locals 0

    .line 6145
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsHeadsetPlugged:Z

    return p0
.end method

.method public getIsRunOCRFromIntent()Z
    .locals 0

    .line 6231
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsRunOCRFromIntent:Z

    return p0
.end method

.method public getJpegCallbackFinishTime()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getLastModeIndex()I
    .locals 0

    .line 6248
    iget p0, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    return p0
.end method

.method public getLastModuleProxyForQuick()Lcom/android/camera/IModuleProxy;
    .locals 0

    .line 5707
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mLastModuleForQuick:Lcom/android/camera/IModuleProxy;

    return-object p0
.end method

.method public getLastRawOrientation()I
    .locals 0

    .line 738
    iget p0, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    return p0
.end method

.method public getMainHandler()Landroid/os/Handler;
    .locals 0

    .line 6258
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getMediaSaveService()Lcom/android/camera/MediaSaveService;
    .locals 0

    .line 2254
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    return-object p0
.end method

.method public getModuleChangeCount()I
    .locals 0

    .line 2849
    sget p0, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    return p0
.end method

.method public getNavigationBlockerView()Landroid/view/View;
    .locals 0

    .line 5804
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    return-object p0
.end method

.method public getOrientation()I
    .locals 0

    .line 6133
    iget p0, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    return p0
.end method

.method public getPictureDisplayedToJpegCallbackTime()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getPictures(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 6336
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 6337
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6338
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    .line 6340
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "allfiles = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_Activity"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    :cond_0
    const/4 v0, 0x0

    .line 6343
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    .line 6344
    aget-object v1, p1, v0

    .line 6345
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 6346
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".jpg"

    .line 6347
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, ".jpeg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, ".bmp"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, ".png"

    .line 6348
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, ".gif"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, ".JPG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 6349
    :cond_1
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-object p0
.end method

.method public getPreviewCover()Landroid/widget/ImageView;
    .locals 0

    .line 5784
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getPreviewCover2()Landroid/widget/ImageView;
    .locals 0

    .line 5787
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover2:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getPreviewCoverBlack()Landroid/widget/ImageView;
    .locals 0

    .line 5793
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mPreviewCoverBlack:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getPreviewCoverParent()Landroid/widget/FrameLayout;
    .locals 0

    .line 5790
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mPreviewCoverParent:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getPrivateContainer()Landroid/widget/FrameLayout;
    .locals 2

    .line 3682
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPrivateContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    return-object v0

    .line 3685
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    const v1, 0x7f0902a0

    .line 3687
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "CAM_Activity"

    const-string v1, "getPrivateContainer, ViewStub iniflate warning"

    .line 3689
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3691
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v1, 0x7f09029f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPrivateContainer:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getPrivateLayoutContainer()Landroid/widget/FrameLayout;
    .locals 0

    .line 5736
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getPrivateContainer()Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public getRestoreSettingsState()Z
    .locals 0

    .line 4641
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->restoreSettingsThread:Ljava/lang/Thread;

    if-eqz p0, :cond_0

    .line 4642
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getResultCode()I
    .locals 0

    .line 4468
    iget p0, p0, Lcom/android/camera/CameraActivity;->mResultCodeForTesting:I

    return p0
.end method

.method public getResultData()Landroid/content/Intent;
    .locals 0

    .line 4472
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mResultDataForTesting:Landroid/content/Intent;

    return-object p0
.end method

.method public getRootView()Landroid/widget/FrameLayout;
    .locals 0

    .line 5711
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getScreenHeight()I
    .locals 0

    .line 5778
    iget p0, p0, Lcom/android/camera/CameraActivity;->mScreenHeight:I

    return p0
.end method

.method public getScreenRecord()Z
    .locals 0

    .line 6414
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsScreenRecord:Z

    return p0
.end method

.method public getScreenWidth()I
    .locals 0

    .line 5775
    iget p0, p0, Lcom/android/camera/CameraActivity;->mScreenWidth:I

    return p0
.end method

.method public getSettingLayoutContainer()Landroid/widget/FrameLayout;
    .locals 1

    .line 5739
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    const v0, 0x7f090301

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getSettingsList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/ISettings;",
            ">;"
        }
    .end annotation

    .line 5684
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mSettingsList:Ljava/util/List;

    return-object p0
.end method

.method public getShutterLag()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getShutterToPictureDisplayedTime()J
    .locals 2

    .line 0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getStartSettingsActivityStatus()Z
    .locals 0

    .line 2550
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    return p0
.end method

.method protected getStorageSpaceBytes()J
    .locals 3

    .line 4362
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4363
    :try_start_0
    iget-wide v1, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceBytes:J

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    .line 4364
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public getTabContainer()Landroidx/recyclerview/widget/RecyclerView;
    .locals 1

    .line 5678
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabContainer()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getTargetModuleIndex()I
    .locals 0

    .line 4810
    iget p0, p0, Lcom/android/camera/CameraActivity;->mTargetModuleIndex:I

    return p0
.end method

.method public getThreadPoolExcutor()Ljava/util/concurrent/Executor;
    .locals 0

    .line 6560
    sget-object p0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public getThumbnailClickTime()J
    .locals 2

    .line 1233
    iget-wide v0, p0, Lcom/android/camera/CameraActivity;->mFirstClickTime:J

    return-wide v0
.end method

.method public getTopBarMargin(F)I
    .locals 0

    .line 5781
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->getTopBarMargin(F)I

    move-result p0

    return p0
.end method

.method public getTopBlocker()Landroid/view/View;
    .locals 0

    .line 5472
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    return-object p0
.end method

.method public getTopBlokerView()Landroid/view/View;
    .locals 0

    .line 5797
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    return-object p0
.end method

.method public gotoClearStorage()V
    .locals 2

    .line 4373
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.os.storage.action.MANAGE_STORAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4374
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public gotoGallery()V
    .locals 9

    .line 1273
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getDataAdapter()Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    const/4 v1, 0x1

    .line 1274
    invoke-interface {v0, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    const-string v2, "CAM_Activity"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 1277
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    .line 1278
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gotoGallery uri img="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1279
    sget-object v4, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    invoke-virtual {v0, v4}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v0, "gotoGallery uri img is empty"

    .line 1280
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    move-object v3, v0

    .line 1284
    :cond_1
    :goto_0
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    .line 1285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "gotoGallery uri="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "from-snapcam"

    if-eqz v3, :cond_4

    .line 1289
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "show_when_lock"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 1294
    :cond_2
    invoke-static {p0, v3}, Lcom/android/camera/photos/PhotosUtils;->getReviewIntent(Landroid/content/Context;Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v4

    goto :goto_2

    .line 1290
    :cond_3
    :goto_1
    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.android.camera.action.REVIEW"

    invoke-direct {v4, v5, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v5, "com.google.android.apps.photos.api.secure_mode_ids"

    .line 1291
    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v6}, Lcom/android/camera/ui/FilmStripView;->getDataIdList()[J

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    const-string v5, "com.google.android.apps.photos.api.secure_mode"

    .line 1292
    invoke-virtual {v4, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_2

    .line 1297
    :cond_4
    invoke-static {p0, v3}, Lcom/android/camera/photos/PhotosUtils;->getReviewIntent(Landroid/content/Context;Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v4

    .line 1301
    :goto_2
    invoke-virtual {v4, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1302
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/android/camera/CameraActivity;->mFirstClickTime:J

    sub-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    cmp-long v5, v5, v7

    if-gez v5, :cond_5

    return-void

    .line 1305
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v5

    if-eqz v5, :cond_6

    if-nez v3, :cond_6

    return-void

    .line 1306
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/camera/CameraActivity;->mFirstClickTime:J

    .line 1308
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v5}, Lcom/android/camera/CaptureModule;->stopPreview()V

    .line 1310
    invoke-virtual {p0, v4}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-string p0, "Starting under voice control not allowed for: Intent { act=com.android.camera.action.REVIEW }"

    .line 1323
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :catch_1
    :try_start_1
    const-string v4, "Gallery not found"

    .line 1313
    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v3, :cond_7

    .line 1315
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.VIEW"

    invoke-direct {v4, v5, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1316
    invoke-virtual {v4, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1317
    invoke-virtual {p0, v4}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_3

    :catch_2
    const-string p0, "No Activity could be found to open image or video"

    .line 1320
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_3
    return-void
.end method

.method public gotoGoogleLens()V
    .locals 2

    .line 1249
    iget v0, p0, Lcom/android/camera/CameraActivity;->mLensApiStatus:I

    const-string v1, "CAM_Activity"

    if-eqz v0, :cond_0

    const-string v0, "LensAPI is NOT  ready."

    .line 1250
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f1201d3

    const/4 v1, 0x0

    .line 1251
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const-string v0, "go to launchLensActivity"

    .line 1254
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1255
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLensApi:Lcom/google/lens/sdk/LensApi;

    new-instance v1, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, p0, v1}, Lcom/google/lens/sdk/LensApi;->launchLensActivity(Landroid/app/Activity;Lcom/google/lens/sdk/LensApi$LensLaunchStatusCallback;)V

    return-void
.end method

.method public hideFlashSwitcher()V
    .locals 1

    .line 784
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->getFlashSwitcher(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public hideHDRSwitcher()V
    .locals 0

    .line 0
    return-void
.end method

.method public hideThumbnailPreviewAnimation()V
    .locals 0

    .line 1241
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hideThumbnailPreviewAnimation()V

    return-void
.end method

.method public hideUIControlForMoreTabDragView(Ljava/lang/Boolean;)V
    .locals 3

    const/4 v0, 0x0

    .line 4991
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setTopBarUIVisible(Z)V

    .line 4992
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsFirstClick:Z

    if-nez p1, :cond_0

    .line 4993
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 4995
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setTopBlockVisible(Z)V

    .line 4996
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setBottomBlockVisible(Z)V

    .line 4997
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    .line 4998
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 4999
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setThumbnailImageVisible(Z)V

    .line 5000
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5001
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 5003
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 5004
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 5006
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v1, 0x1e

    if-eq p1, v1, :cond_3

    .line 5007
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v2, 0x1f

    if-eq p1, v2, :cond_3

    .line 5008
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v2, 0x20

    if-eq p1, v2, :cond_3

    .line 5009
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v2, 0x23

    if-ne p1, v2, :cond_4

    .line 5010
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getVideoBtnPlay()Landroid/widget/ImageButton;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 5012
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-lt p1, v1, :cond_5

    .line 5013
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v1, 0x32

    if-ge p1, v1, :cond_5

    .line 5014
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setRecordingTimeVisibility(Z)V

    .line 5016
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 5017
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showSwitcherNew()V

    :cond_6
    return-void
.end method

.method public inflateCameraCtrlStub()V
    .locals 1

    .line 3626
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090098

    .line 3628
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewStub;

    invoke-virtual {p0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "CAM_Activity"

    const-string v0, "inflateCameraCtrlStub, ViewStub iniflate warning"

    .line 3630
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public inflateRenderOverlayStub()V
    .locals 1

    .line 3635
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f09009c

    .line 3637
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewStub;

    invoke-virtual {p0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "CAM_Activity"

    const-string v0, "inflateRenderOverlayStub, ViewStub iniflate warning"

    .line 3639
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public inflateScanBarStub()V
    .locals 1

    .line 3645
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f0902d3

    .line 3647
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewStub;

    invoke-virtual {p0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "CAM_Activity"

    const-string v0, "inflateRenderOverlayStub, ViewStub iniflate warning"

    .line 3649
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public isCaptureIntent()Z
    .locals 2

    .line 2523
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.media.action.VIDEO_CAPTURE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2524
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2525
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.media.action.IMAGE_CAPTURE_SECURE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isDeveloperMenuEnabled()Z
    .locals 0

    .line 1044
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mDeveloperMenuEnabled:Z

    return p0
.end method

.method public isFlashDisable()Z
    .locals 0

    .line 6287
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsFlashDisable:Z

    return p0
.end method

.method public isForceReleaseCamera()Z
    .locals 0

    .line 4556
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mForceReleaseCamera:Z

    return p0
.end method

.method public isGuestureSwitchEnable()Z
    .locals 0

    .line 5833
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->guesture_flag:Z

    return p0
.end method

.method public isHighConfigurationCamera()Z
    .locals 0

    .line 4484
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mHighConfigurationCamera:Z

    return p0
.end method

.method public isInSwiping()Z
    .locals 0

    .line 5817
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mSwipeEnable:Z

    return p0
.end method

.method public isLowBatteryStatus()Z
    .locals 1

    .line 6280
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsLowBatteryStatus:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isPowerSaveMode()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsVideoSnapDisable:Z

    if-nez v0, :cond_1

    iget p0, p0, Lcom/android/camera/CameraActivity;->mCurrentTempreatureSt:I

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isModuleChangeMessageInQueue()Z
    .locals 1

    .line 5069
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    const/16 v0, 0xd0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNeedHideThumbnailImage()Z
    .locals 0

    .line 1570
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getInPhonoRecording()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNeedUpdateThumbnail()Z
    .locals 1

    const-string p0, "CAM_Activity"

    const-string v0, "updateThumbnail isNeedUpdateThumbnail"

    .line 1577
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method public isPaused()Z
    .locals 0

    .line 3540
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    return p0
.end method

.method public isPowerSaveMode()Z
    .locals 1

    const-string v0, "power"

    .line 6263
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 6264
    invoke-virtual {p0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p0

    return p0
.end method

.method public isRecording()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isRecordingVideo()Z
    .locals 0

    .line 6129
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p0

    return p0
.end method

.method public isScreenWakenUp()Z
    .locals 0

    .line 3697
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mScreenWaken:Z

    return p0
.end method

.method public isSecretCamera()Z
    .locals 1

    .line 6124
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.camera.intent.ACTION_SECRET_CAMERA"

    .line 6125
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isSecureCamera()Z
    .locals 0

    .line 4476
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    return p0
.end method

.method public isShortCutIntent()Z
    .locals 3

    .line 4560
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.camera.action.SHORTCUT_SELFIE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.camera.action.SHORTCUT_VIDEO"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4561
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_auto"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4562
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_selfie"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4563
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_video"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4564
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_wideangle"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4565
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_dualvideo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4566
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_identification"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4567
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_night"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4568
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode_bokeh"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4569
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getIsFirstRunShortCut()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public isShortCutVideoAction()Z
    .locals 1

    .line 4576
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.camera.action.SHORTCUT_VIDEO"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSimpleModeCamera()Z
    .locals 2

    .line 6085
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 6086
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "simple_mode"

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    return v1
.end method

.method public isSupportBurstModule(I)Z
    .locals 0

    .line 0
    if-eqz p1, :cond_1

    const/16 p0, 0xb

    if-eq p1, p0, :cond_1

    const/16 p0, 0x8

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isSwipeEnable()Z
    .locals 1

    .line 5813
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSwipeEnable:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isSwitchCameraEnable()Z
    .locals 0

    .line 5824
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mEnableSwitchCamera:Z

    return p0
.end method

.method public isSwitchingMode()Z
    .locals 0

    .line 4648
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    return p0
.end method

.method public isThumbnailPreviewBlurShown()Z
    .locals 0

    .line 1245
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->isThumbnailPreviewBlurShown()Z

    move-result p0

    return p0
.end method

.method public isVideoSnapDisable()Z
    .locals 0

    .line 6283
    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mIsVideoSnapDisable:Z

    return p0
.end method

.method public keepScreenOn()V
    .locals 2

    .line 3733
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/16 v1, 0xd1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, 0x0

    .line 3734
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    .line 3735
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method public keepScreenOnAwhile()V
    .locals 2

    .line 3710
    sget-object v0, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    new-instance v1, Lcom/android/camera/CameraActivity$28;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$28;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public launchEditor(Lcom/android/camera/data/LocalData;)V
    .locals 3

    .line 5434
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsEditActivityInProgress:Z

    if-nez v0, :cond_0

    .line 5435
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.EDIT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5436
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/camera/data/LocalData;->getMimeType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    .line 5437
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/16 v1, 0x8e

    .line 5439
    :try_start_0
    invoke-virtual {p0, p1, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v2, 0x0

    .line 5441
    invoke-static {p1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 5444
    :goto_0
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsEditActivityInProgress:Z

    :cond_0
    return-void
.end method

.method public locationCallback(Landroid/location/Location;)V
    .locals 0

    .line 2273
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->locationResetToJpeg(Landroid/location/Location;)V

    return-void
.end method

.method public locationResetToJpeg(Landroid/location/Location;)V
    .locals 5

    .line 2276
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_recordlocation_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    .line 2277
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->usingNetwork()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2278
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddPath:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v0, v1, :cond_3

    const/4 v0, 0x0

    .line 2279
    :goto_0
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 2280
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 2281
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddPath:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2282
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 2283
    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    .line 2284
    invoke-direct {p0, v2, p1}, Lcom/android/camera/CameraActivity;->setExifLocation(Ljava/lang/String;Landroid/location/Location;)V

    if-nez v4, :cond_1

    const-string p0, "CAM_Activity"

    const-string p1, "locationCallback mimeType = null"

    .line 2286
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const-string v2, "image/"

    .line 2289
    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2290
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    invoke-virtual {v2, v3, v1, p1}, Lcom/android/camera/MediaSaveService;->updateImageLocation(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/location/Location;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2294
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->releaseLocationUriList()V

    :cond_4
    :goto_1
    return-void
.end method

.method public makeFrontSoftUI()V
    .locals 4

    const-string v0, "CAM_Activity"

    const-string v1, "makeFrontSoftUI"

    .line 6520
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 6521
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->isMaxedBrightness:Z

    const/16 v1, 0xff

    .line 6522
    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->changeScreenBrightness(I)V

    .line 6523
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportedFrontLightFullWhite()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 6525
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    const-string v2, "#fef8e0"

    if-eqz v1, :cond_1

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6526
    :cond_1
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6527
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->setDrawableIconToReverseColor(Z)V

    .line 6528
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->makeFrontSoftUI()V

    .line 6529
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->updateDefaultThumbnail()V

    return-void
.end method

.method public makeFrontSoftUIBack()V
    .locals 3

    const-string v0, "CAM_Activity"

    const-string v1, "makeFrontSoftUIBack"

    .line 6533
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 6534
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->isMaxedBrightness:Z

    .line 6535
    iget v1, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->changeScreenBrightness(I)V

    .line 6536
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportedFrontLightFullWhite()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 6538
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    const/high16 v2, -0x1000000

    if-eqz v1, :cond_1

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6539
    :cond_1
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6540
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CaptureUI;->setDrawableIconToReverseColor(Z)V

    .line 6541
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->makeFrontSoftUIBack()V

    .line 6542
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->updateDefaultThumbnail()V

    .line 6543
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setNeedUpdateThumbnail(Z)V

    return-void
.end method

.method public notifyNewMedia(Landroid/net/Uri;)V
    .locals 4

    .line 2332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyNewMedia uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2333
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 2334
    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string p0, "mimeType is NULL"

    .line 2336
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v3, "video/"

    .line 2339
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2340
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.hardware.action.NEW_VIDEO"

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    .line 2341
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, v0, p1}, Lcom/android/camera/data/LocalDataAdapter;->addNewVideo(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    goto :goto_0

    :cond_1
    const-string v3, "image/"

    .line 2342
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2343
    invoke-static {p0, p1}, Lcom/android/camera/util/CameraUtil;->broadcastNewPicture(Landroid/content/Context;Landroid/net/Uri;)V

    .line 2344
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, v0, p1}, Lcom/android/camera/data/LocalDataAdapter;->addNewPhoto(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    goto :goto_0

    :cond_2
    const-string v3, "application/stitching-preview"

    .line 2345
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2346
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, v0, p1}, Lcom/android/camera/data/LocalDataAdapter;->addNewPhoto(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    goto :goto_0

    :cond_3
    const-string v3, "application/placeholder-image"

    .line 2347
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2348
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {p0, v0, p1}, Lcom/android/camera/data/LocalDataAdapter;->addNewPhoto(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    goto :goto_0

    .line 2350
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown new media with MIME type:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", uri:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 3551
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onActivityResult requestCode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " resultCode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x8e

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 3553
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mResetToPreviewOnResume:Z

    .line 3554
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsEditActivityInProgress:Z

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    const/4 v2, -0x1

    if-ne p1, v0, :cond_1

    if-ne p2, v2, :cond_4

    .line 3557
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureModule;->setRefocusLastTaken(Z)V

    goto :goto_1

    :cond_1
    const/16 v0, 0x14

    if-ne p1, v0, :cond_3

    if-ne p2, v2, :cond_2

    .line 3562
    invoke-static {}, Lcom/android/camera/photos/PhotosUtils;->cleanUpSrcFile()V

    .line 3563
    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Lcom/android/camera/photos/PhotosUtils;->getStabilizedFile()Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    const-string p3, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-direct {p1, p3, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    .line 3564
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/android/camera/CameraActivity$27;

    invoke-direct {p2, p0}, Lcom/android/camera/CameraActivity$27;-><init>(Lcom/android/camera/CameraActivity;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 3575
    :cond_2
    invoke-static {}, Lcom/android/camera/photos/PhotosUtils;->cleanUpPhotosFile()V

    .line 3577
    :goto_0
    invoke-static {}, Lcom/android/camera/photos/PhotosUtils;->cleanUpThumbNailFile()V

    return-void

    .line 3580
    :cond_3
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "onBackPressed !"

    .line 4323
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 4324
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsBackPressed:Z

    .line 4325
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4326
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setCanEdit(Z)V

    .line 4327
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initData()V

    .line 4328
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabEdit()V

    .line 4329
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideTabEdit()V

    .line 4330
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 4332
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4333
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->getController()Lcom/android/camera/ui/FilmStripView$Controller;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$Controller;->goToFirstItem()V

    .line 4334
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->resizeForPreviewAspectRatio()V

    goto :goto_0

    .line 4335
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onBackPressed()Z

    move-result v0

    if-nez v0, :cond_2

    .line 4336
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 4284
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string v0, "CAM_Activity"

    const-string v1, "onConfigurationChanged"

    .line 4285
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4286
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11

    const-string v0, "[launching time] onCreate +"

    const-string v1, "CAM_Activity"

    .line 2635
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2636
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->reflectSetDisableScreenShot()V

    .line 2637
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/android/camera/CameraActivity;->mOnCreateStartTime:J

    const-wide/16 v2, 0x0

    .line 2638
    sput-wide v2, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    .line 2639
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate start"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2640
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 2641
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    :try_start_0
    const-string p1, "com.android.systemui"

    const/4 v0, 0x3

    .line 2644
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1

    .line 2647
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v3, "dock_non_resizeble_failed_to_dock_text"

    const-string v4, "string"

    .line 2648
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 2647
    invoke-virtual {v0, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2649
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 2650
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "[onCreate] NameNotFoundException "

    .line 2652
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2654
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 2657
    :cond_0
    invoke-static {p0}, Lcom/android/camera/DisplayUtil;->setDefaultDisplay(Landroid/content/Context;)V

    .line 2658
    iput-object p0, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    .line 2659
    sput-object p0, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    .line 2660
    invoke-static {p0}, Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;->getInstance(Landroid/content/Context;)Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;

    const-string v0, "phone"

    .line 2661
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const-string v0, "connectivity"

    .line 2662
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mNetworkManager:Landroid/net/ConnectivityManager;

    const-string v0, "window"

    .line 2663
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mWindowManager:Landroid/view/WindowManager;

    const/4 v0, 0x1

    .line 2664
    invoke-virtual {p0, v0}, Landroid/app/Activity;->requestWindowFeature(I)Z

    .line 2665
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 2667
    invoke-virtual {p0}, Landroid/app/Activity;->isVoiceInteraction()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-virtual {p0}, Landroid/app/Activity;->isVoiceInteractionRoot()Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_4

    :cond_1
    const-string p1, "onCreate displayOrientationForId0 + "

    .line 2676
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2677
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CameraActivity;->displayOrientationForId0:I

    const-string p1, "onCreate displayOrientationForId0 - "

    .line 2678
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2679
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->initIntent()V

    .line 2680
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    .line 2681
    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 2684
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "is_snapshot"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->isStartRequsetPermission()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p0, "onCreate: Missing critical permissions."

    .line 2685
    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2688
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getBatteryLevel()V

    .line 2689
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->setupModuleIndex()I

    move-result p1

    .line 2690
    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object v3

    invoke-virtual {v3, p1, p0}, Lcom/android/camera/ActivitysManager;->addActivity(ILandroid/app/Activity;)V

    .line 2691
    iput p1, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    .line 2692
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->setModuleProxyFromIndex(I)V

    .line 2694
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    .line 2695
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 2697
    new-instance p1, Lcom/android/camera/CaptureModule;

    invoke-direct {p1, p0}, Lcom/android/camera/CaptureModule;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 2698
    sget-object p1, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mOnCreateSettingsManagerInit:Ljava/lang/Runnable;

    invoke-interface {p1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2700
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->startBackgroungThread()V

    .line 2702
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->preInit()V

    .line 2703
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->initUI()V

    .line 2704
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0, p1, v3}, Lcom/android/camera/CaptureModule;->initCaptureUI(Lcom/android/camera/CameraActivity;Lcom/android/camera/CaptureModule;Landroid/view/View;)V

    .line 2706
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->showAlertDialog()V

    .line 2707
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    sget v3, Lcom/android/camera/CaptureUI;->mDrawableBtnThumbnail:I

    invoke-static {p1, v3}, Lcom/android/camera/util/CameraUtil;->getBitmapFromVectorDrawable(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mDefaultThumbnail:Landroid/graphics/Bitmap;

    .line 2708
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f080289

    invoke-static {p1, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mCancelThumbnail:Landroid/graphics/Bitmap;

    .line 2709
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2710
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mDefaultThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v3}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 2711
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p1, v2}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    .line 2712
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p1, v2}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 2714
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->clearPrivateUI()V

    .line 2716
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0, v3}, Lcom/android/camera/CaptureModule;->init(Lcom/android/camera/CameraActivity;Landroid/view/View;)V

    .line 2717
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v3, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    invoke-virtual {p1, v3}, Lcom/android/camera/AnimationManager;->setCurrentTagId(I)V

    .line 2719
    :catch_1
    :goto_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 2720
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->getPreferenceGroup()Lcom/android/camera/PreferenceGroup;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 2721
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->settingsStored()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 2722
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->initialized()Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_3

    .line 2726
    :cond_5
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz p1, :cond_6

    .line 2727
    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->init()V

    .line 2728
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->postInit()V

    .line 2730
    :cond_6
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleInited:Z

    .line 2731
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mLastModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 2733
    sget-object p1, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mOnCreateOtherTaskProcess:Ljava/lang/Runnable;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2734
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p1

    if-nez p1, :cond_7

    .line 2735
    new-instance p1, Lcom/android/camera/CameraActivity$ShowBlurTask;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/camera/CameraActivity$ShowBlurTask;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CameraActivity$1;)V

    .line 2736
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v3, v2, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v3}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_2

    .line 2737
    :cond_7
    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    if-eqz v4, :cond_8

    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz p1, :cond_8

    .line 2738
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 2739
    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v7

    iget-object v8, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v9, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v10, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    .line 2738
    invoke-virtual/range {v4 .. v10}, Lcom/android/camera/AnimationManager;->showFirstPreviewAnimation(ILandroid/widget/ImageView;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V

    :cond_8
    :goto_2
    const-string p1, "ro.hmct.epd.support"

    const-string v0, "0"

    .line 2742
    invoke-static {p1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "epd"

    .line 2743
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mEpdManager:Ljava/lang/Object;

    .line 2745
    :cond_9
    sget-object p1, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "camera_screenrecorder_state"

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2746
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/Vibrator;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mVibrator:Landroid/os/Vibrator;

    .line 2748
    invoke-virtual {p0}, Landroid/app/Activity;->getSplashScreen()Landroid/window/SplashScreen;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$20;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$20;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-interface {p1, v0}, Landroid/window/SplashScreen;->setOnExitAnimationListener(Landroid/window/SplashScreen$OnExitAnimationListener;)V

    const-string p1, "onCreate end"

    .line 2754
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2755
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2756
    sget-wide v4, Lcom/android/camera/CameraActivity;->mOnCreateStartTime:J

    sub-long/2addr v2, v4

    .line 2757
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[launching time] onCreate - , runtime = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2758
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->registerBroadcast()V

    return-void

    :cond_a
    :goto_3
    const-wide/16 v3, 0x1

    .line 2723
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_1

    .line 2668
    :cond_b
    :goto_4
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "VoiceIntent"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x10000000

    .line 2669
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2670
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 2671
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    const-string p0, "onCreate VoiceInteraction restart activity "

    .line 2672
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 2401
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f0e0000

    .line 2402
    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 2403
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mActionBarMenu:Landroid/view/Menu;

    const v0, 0x7f090051

    .line 2406
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 2407
    invoke-static {v0}, Landroidx/core/view/MenuItemCompat;->getActionProvider(Landroid/view/MenuItem;)Landroidx/core/view/ActionProvider;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/ShareActionProvider;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mStandardShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    const-string v1, "standard_share_history.xml"

    .line 2408
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ShareActionProvider;->setShareHistoryFileName(Ljava/lang/String;)V

    .line 2409
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mStandardShareIntent:Landroid/content/Intent;

    if-eqz v0, :cond_0

    .line 2410
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mStandardShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/ShareActionProvider;->setShareIntent(Landroid/content/Intent;)V

    :cond_0
    const v0, 0x7f090052

    .line 2414
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 2415
    invoke-static {v0}, Landroidx/core/view/MenuItemCompat;->getActionProvider(Landroid/view/MenuItem;)Landroidx/core/view/ActionProvider;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/ShareActionProvider;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    const-string v1, "panorama_share_history.xml"

    .line 2416
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ShareActionProvider;->setShareHistoryFileName(Ljava/lang/String;)V

    .line 2417
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareIntent:Landroid/content/Intent;

    if-eqz v0, :cond_1

    .line 2418
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/ShareActionProvider;->setShareIntent(Landroid/content/Intent;)V

    .line 2421
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mStandardShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/ShareActionProvider;->setOnShareTargetSelectedListener(Landroidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener;)V

    .line 2422
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPanoramaShareActionProvider:Landroidx/appcompat/widget/ShareActionProvider;

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/ShareActionProvider;->setOnShareTargetSelectedListener(Landroidx/appcompat/widget/ShareActionProvider$OnShareTargetSelectedListener;)V

    .line 2424
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onDestroy()V
    .locals 5

    const-string v0, "pref_camera2_hdr_key"

    const-string v1, "onDestroy Begin"

    const-string v2, "CAM_Activity"

    .line 4174
    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4175
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4176
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 4177
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 4181
    :cond_0
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v1, :cond_1

    .line 4182
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mScreenOffReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4187
    :catch_0
    :cond_1
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 4188
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    const-string v1, "wake lock release"

    .line 4189
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4192
    :cond_2
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    if-eqz v1, :cond_3

    .line 4193
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 4194
    :cond_3
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    if-eqz v1, :cond_4

    .line 4195
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 4196
    :cond_4
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mSimpleModeObserver:Landroid/database/ContentObserver;

    if-eqz v1, :cond_5

    .line 4197
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mSimpleModeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 4198
    :cond_5
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mSDcardMountedReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_6

    .line 4199
    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 4206
    :cond_6
    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->mAutoTestEnabled:Z

    if-eqz v1, :cond_7

    .line 4207
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAutoTestReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 4209
    :cond_7
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mFinishAppReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_8

    .line 4211
    :try_start_1
    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 4216
    :catch_1
    :cond_8
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_9

    .line 4218
    :try_start_2
    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 4224
    :catch_2
    :cond_9
    :try_start_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    .line 4225
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v1

    .line 4226
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "on"

    .line 4227
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 4228
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    const-string v4, "auto"

    invoke-virtual {v3, v0, v4, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_0

    :catch_3
    move-exception v0

    .line 4239
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 4241
    :cond_a
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz v0, :cond_b

    .line 4242
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->closeModule(Lcom/android/camera/IModuleProxy;)V

    .line 4244
    :cond_b
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_c

    .line 4245
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onDestroy()V

    .line 4258
    :cond_c
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 4259
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->stopBackgroundThread()V

    .line 4264
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->unRegisterBroadcast()V

    const-string p0, "onDestroy End"

    .line 4265
    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onFocusTouched()V
    .locals 1

    const/4 v0, 0x1

    .line 689
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->isTouchFocusStart:Z

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 4291
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4292
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/CaptureModule;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x54

    if-eq p1, v0, :cond_1

    const/16 v0, 0x52

    if-ne p1, v0, :cond_2

    :cond_1
    return v1

    .line 4302
    :cond_2
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 4315
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/CaptureModule;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 4318
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 4307
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->inCameraFullscreen()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/CaptureModule;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 4310
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onMenuVisibilityChanged(Z)V
    .locals 4

    .line 2036
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    if-nez p1, :cond_0

    .line 2038
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xbb8

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method public onModuleSelected(I)V
    .locals 10

    const-string v0, "CAM_Activity"

    .line 4664
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onModuleSelected moduleIndexForQuick = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4665
    iput p1, p0, Lcom/android/camera/CameraActivity;->mTargetModuleIndex:I

    .line 4666
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz v0, :cond_0

    return-void

    .line 4668
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->startBackgroungThread()V

    .line 4669
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    const/16 v1, 0xd0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 4670
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const-string v0, "CAM_Activity"

    const-string v1, "removeMessages(CHANGE_MODULE_PROXY)"

    .line 4671
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4672
    sget-object v0, Lcom/android/camera/CameraActivity;->moduleLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4673
    :try_start_0
    sget v1, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    sub-int/2addr v1, v2

    sput v1, Lcom/android/camera/CameraActivity;->moduleChangeCount:I

    .line 4674
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 4676
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->setPauseForQuickChangeModule(Z)V

    .line 4678
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->isModuleQuickChangeForVideoAndPhoto(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4679
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->specialProcessForVideoAndPhotoQuickChange(I)V

    goto/16 :goto_3

    .line 4681
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->hideToast()V

    .line 4682
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->hideToastText()V

    .line 4684
    new-instance v0, Lcom/android/camera/CameraActivity$39;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$39;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/16 v0, 0x33

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    .line 4695
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 4696
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-nez p1, :cond_4

    .line 4699
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showMoreTabDragView()V

    .line 4701
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 4702
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 4703
    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 4704
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 4705
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 4706
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureModule;->setPauseForQuickChangeModule(Z)V

    .line 4707
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getTabContainer()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    .line 4708
    :cond_5
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->bringToFront()V

    return-void

    :cond_6
    const/16 v0, 0x15

    const/16 v3, 0x32

    if-eq p1, v0, :cond_7

    const/16 v0, 0x23

    if-eq p1, v0, :cond_7

    if-eq p1, v3, :cond_7

    .line 4714
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 4718
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 4719
    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 4720
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    .line 4722
    :cond_8
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    if-ne v0, p1, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isShortCutIntent()Z

    move-result v0

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    if-nez v0, :cond_a

    const-string v0, "CAM_Activity"

    const-string v4, "onModuleSelected middle return"

    .line 4723
    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4725
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v4

    invoke-virtual {v0, v4}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 4726
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 4727
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setPauseForQuickChangeModule(Z)V

    .line 4729
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->firstLines:Ljava/util/List;

    .line 4730
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_level_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    .line 4731
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    if-eq v0, v3, :cond_9

    .line 4732
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraUI;->setLevelerViewVisible(Z)V

    .line 4733
    :cond_9
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->firstLines:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    .line 4735
    :cond_a
    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->insertUEDModule(Landroid/content/Context;I)V

    .line 4736
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 4737
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->clearFocus()V

    .line 4738
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0, p1}, Lcom/android/camera/AnimationManager;->checkModeTab(I)V

    .line 4740
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onModuleProxyClose()V

    .line 4742
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iput v0, p0, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    .line 4743
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLastModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4744
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    .line 4745
    invoke-static {p0, p1}, Lcom/android/camera/ModuleProxyFactory;->createModuleProxy(Lcom/android/camera/CameraActivity;I)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4746
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->writeXMLForWarmAwb()V

    .line 4748
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050038

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->needShowBlurAnimEarly()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-nez v0, :cond_c

    .line 4750
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 4751
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getPreviewCoverBlurBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1

    .line 4753
    :cond_b
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_1
    move-object v5, v0

    .line 4755
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v3, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v7, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v8, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4756
    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v9

    .line 4755
    invoke-virtual/range {v2 .. v9}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 4759
    :cond_c
    new-instance v0, Lcom/android/camera/CameraActivity$40;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$40;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4776
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->needShowBlurAnimEarly()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isShortCutIntent()Z

    move-result v0

    if-nez v0, :cond_e

    .line 4778
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 4779
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getPreviewCoverBlurBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2

    .line 4781
    :cond_d
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_2
    move-object v4, v0

    .line 4783
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v7, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4784
    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v8

    .line 4783
    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 4794
    :cond_e
    :goto_3
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getNumFramesArrived()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 4795
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getNumFramesArrived()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_f

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 4796
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isLongShot()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 4797
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->isSupportBurstModule(I)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 4798
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->clearLongShot()V

    :cond_f
    const-string p0, "CAM_Activity"

    const-string p1, "onModuleSelected : end"

    .line 4800
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 7

    .line 3035
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 3036
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    const/4 p1, 0x1

    .line 3037
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsNewIntent:Z

    .line 3038
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewIntent action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3039
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    const-string v2, "android.intent.category.VOICE"

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3040
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "VoiceIntent"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v0, "onNewIntent  VoiceIntent = true"

    .line 3041
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3044
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.camera.action.SHORTCUT_SELFIE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3045
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3046
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto/16 :goto_0

    .line 3047
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "android.camera.action.SHORTCUT_VIDEO"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v3, 0x1e

    if-eqz v0, :cond_2

    .line 3048
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3049
    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto/16 :goto_0

    .line 3050
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v4, "android.camera.action.SHORTCUT_BOKEH"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v4, 0xc

    if-eqz v0, :cond_3

    .line 3051
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3052
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3053
    invoke-virtual {p0, v4}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto/16 :goto_0

    .line 3054
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v5, "android.camera.action.SHORTCUT_NIGHT"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v5, 0xb

    if-eqz v0, :cond_4

    .line 3055
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3056
    invoke-virtual {p0, v5}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto/16 :goto_0

    .line 3057
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v6, "android.media.action.STILL_IMAGE_CAMERA"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3058
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsStopCalled:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz v0, :cond_5

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3059
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    goto/16 :goto_0

    .line 3060
    :cond_6
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "mode_auto"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3061
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3062
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto/16 :goto_0

    .line 3063
    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "mode_selfie"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 3064
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3065
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_0

    .line 3066
    :cond_8
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "mode_video"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 3067
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3068
    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_0

    .line 3069
    :cond_9
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "mode_wideangle"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 3070
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    const/16 p1, 0x32

    .line 3071
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_0

    .line 3072
    :cond_a
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "mode_bokeh"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3073
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3074
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3075
    invoke-virtual {p0, v4}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_0

    .line 3076
    :cond_b
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "mode_night"

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 3077
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    .line 3078
    invoke-virtual {p0, v5}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    goto :goto_0

    .line 3079
    :cond_c
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.media.action.VIDEO_CAMERA"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 3080
    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    .line 3082
    :cond_d
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/camera/CameraActivity;->mNewIntentTime:J

    .line 3083
    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-eqz p1, :cond_e

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "onNewIntent: SecureCamera startActivity  in Finishing "

    .line 3084
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3085
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/high16 p1, 0x10a0000

    const v0, 0x10a0001

    .line 3086
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_e
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 12

    .line 2429
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 2433
    :cond_0
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v2, v0}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object v2

    .line 2436
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    const/16 v4, 0x8e

    const/4 v5, 0x1

    sparse-switch v3, :sswitch_data_0

    .line 2518
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    .line 2460
    :sswitch_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.android.camera.action.TRIM"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2461
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    .line 2462
    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result v1

    .line 2461
    invoke-interface {v0, v1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object v0

    .line 2463
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string v1, "media-item-path"

    .line 2465
    invoke-interface {v0}, Lcom/android/camera/data/LocalData;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2466
    invoke-virtual {p0, p1, v4}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v5

    .line 2512
    :sswitch_1
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getLatLong()[D

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2514
    invoke-static {p0, p1}, Lcom/android/camera/util/CameraUtil;->showOnMap(Landroid/app/Activity;[D)V

    :cond_1
    return v5

    .line 2487
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.ATTACH_DATA"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2488
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    .line 2489
    invoke-interface {v2}, Lcom/android/camera/data/LocalData;->getMimeType()Ljava/lang/String;

    move-result-object v1

    .line 2488
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 2490
    invoke-virtual {p1, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 2491
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mimeType"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x7f120837

    .line 2493
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2492
    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v5

    .line 2473
    :sswitch_3
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v2, p0, p1, v0, v5}, Lcom/android/camera/data/LocalData;->rotate90Degrees(Landroid/content/Context;Lcom/android/camera/data/LocalDataAdapter;IZ)Z

    return v5

    .line 2470
    :sswitch_4
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    invoke-interface {v2, p0, p1, v0, v1}, Lcom/android/camera/data/LocalData;->rotate90Degrees(Landroid/content/Context;Lcom/android/camera/data/LocalDataAdapter;IZ)Z

    return v5

    :sswitch_5
    const-string v6, "Camera"

    const-string v7, "Edit"

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    .line 2455
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->fileNameFromDataID(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/util/UsageStatistics;->hashFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2453
    invoke-static/range {v6 .. v11}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 2456
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->launchEditor(Lcom/android/camera/data/LocalData;)V

    return v5

    .line 2497
    :sswitch_6
    new-instance p1, Lcom/android/camera/CameraActivity$16;

    invoke-direct {p1, p0, v2}, Lcom/android/camera/CameraActivity$16;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/data/LocalData;)V

    new-array p0, v1, [Ljava/lang/Void;

    .line 2509
    invoke-virtual {p1, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return v5

    :sswitch_7
    const-string v6, "Camera"

    const-string v7, "Crop"

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    .line 2478
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->fileNameFromDataID(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/util/UsageStatistics;->hashFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2476
    invoke-static/range {v6 .. v11}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 2479
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.android.camera.action.CROP"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2480
    const-class v0, Lcom/android/camera/crop/CropActivity;

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2481
    invoke-interface {v2}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-interface {v2}, Lcom/android/camera/data/LocalData;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2482
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2483
    invoke-virtual {p0, p1, v4}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v5

    .line 2440
    :sswitch_8
    :try_start_0
    invoke-static {p0}, Lcom/android/camera/util/IntentHelper;->getGalleryIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v5

    :catch_0
    const-string p1, "CAM_Activity"

    const-string v1, "Failed to launch gallery activity, closing"

    .line 2443
    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2444
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :sswitch_9
    const-string v6, "Camera"

    const-string v7, "Delete"

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    .line 2449
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->fileNameFromDataID(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/util/UsageStatistics;->hashFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2447
    invoke-static/range {v6 .. v11}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 2450
    invoke-direct {p0, v0}, Lcom/android/camera/CameraActivity;->removeData(I)V

    return v5

    nop

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_8
        0x7f090042 -> :sswitch_7
        0x7f090043 -> :sswitch_9
        0x7f090044 -> :sswitch_6
        0x7f090046 -> :sswitch_5
        0x7f09004d -> :sswitch_4
        0x7f09004e -> :sswitch_3
        0x7f090050 -> :sswitch_2
        0x7f090053 -> :sswitch_1
        0x7f090056 -> :sswitch_0
    .end sparse-switch
.end method

.method public onPause()V
    .locals 6

    const-string v0, "onPause Begin"

    const-string v1, "CAM_Activity"

    .line 3405
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3407
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->clearLightCircle()V

    const/4 v0, 0x0

    .line 3409
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsStopCalled:Z

    .line 3410
    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/android/camera/ActivitysManager;->removeActivity(Landroid/app/Activity;)V

    .line 3411
    iget-boolean v2, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    if-eqz v2, :cond_0

    .line 3412
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    const-string p0, "onPause: isStartingPermissionActivity return."

    .line 3413
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3416
    :cond_0
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    if-eqz v2, :cond_1

    .line 3417
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    .line 3418
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {v2}, Landroid/view/View;->postInvalidate()V

    .line 3419
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    .line 3420
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 3422
    :cond_1
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    if-eqz v2, :cond_2

    .line 3423
    invoke-virtual {v2}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->onPause()V

    .line 3424
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    .line 3426
    :cond_2
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz v2, :cond_3

    .line 3427
    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 3428
    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    iget-boolean v2, v2, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    if-eqz v2, :cond_3

    .line 3429
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initData()V

    .line 3430
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabEdit()V

    .line 3431
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup;->hideTabEdit()V

    .line 3433
    :cond_3
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    if-eqz v2, :cond_4

    .line 3434
    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 3435
    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 3436
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    .line 3437
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 3439
    :cond_4
    new-instance v2, Lcom/android/camera/CameraActivity$26;

    invoke-direct {v2, p0}, Lcom/android/camera/CameraActivity$26;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3447
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeMoreTabDragView()V

    .line 3448
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeModePopupList()V

    .line 3450
    iget-boolean v2, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result v2

    if-nez v2, :cond_5

    .line 3451
    iput-boolean v3, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    .line 3452
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    return-void

    .line 3455
    :cond_5
    sget-object v2, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "camera_no_pause"

    invoke-static {v2, v4, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_6

    const-string p0, "onPause End"

    .line 3457
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3460
    :cond_6
    sget-object v2, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "camera_cover_enabled"

    invoke-static {v2, v4, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    const-string v4, "ro.hmct.epd.support"

    const-string v5, "0"

    .line 3461
    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    if-ne v2, v3, :cond_7

    .line 3462
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->removeRemoteView()V

    .line 3464
    :cond_7
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mLensApi:Lcom/google/lens/sdk/LensApi;

    invoke-virtual {v2}, Lcom/google/lens/sdk/LensApi;->onPause()V

    .line 3465
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSwipeEnable()Z

    move-result v2

    if-nez v2, :cond_8

    .line 3466
    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 3467
    :cond_8
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 3469
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->performDeletion()V

    .line 3470
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mOrientationListener:Lcom/android/camera/CameraActivity$MyOrientationEventListener;

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/view/OrientationEventListener;->disable()V

    .line 3471
    :cond_9
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v2, :cond_a

    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mySensorListener:Landroid/hardware/SensorEventListener;

    if-eqz v4, :cond_a

    invoke-virtual {v2, v4}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 3472
    :cond_a
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/CameraActivity;->mPreviewBitmap:Landroid/graphics/Bitmap;

    .line 3474
    iget-boolean v4, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    if-nez v4, :cond_e

    iget-boolean v4, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v4, :cond_e

    .line 3475
    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v4, v2}, Lcom/android/camera/AnimationManager;->savePreviewFileRunnable(Landroid/graphics/Bitmap;)V

    .line 3476
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v2

    const/16 v4, 0x15

    if-eq v2, v4, :cond_b

    .line 3477
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v2

    const/16 v4, 0x23

    if-ne v2, v4, :cond_c

    .line 3478
    :cond_b
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/camera/CaptureModule;->setDualViewPreviewSwapButtonVisibility(Z)V

    .line 3480
    :cond_c
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v2

    if-nez v2, :cond_d

    .line 3481
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mPreviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v4}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 3482
    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 3483
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3485
    :cond_d
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->clearIdList()V

    .line 3488
    :cond_e
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v0, :cond_f

    .line 3489
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->resetCountDownTime()V

    .line 3491
    :cond_f
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->resetSettingsOnResume()V

    .line 3492
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onPauseBeforeSuper()V

    .line 3493
    :cond_10
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    .line 3494
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->resetScreenOn()V

    .line 3495
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onPauseAfterSuper()V

    :cond_11
    const-wide/16 v4, 0x0

    .line 3497
    sput-wide v4, Lcom/android/camera/CameraActivity;->mOnCreateStartTime:J

    .line 3499
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mbatteryLevelReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_12

    .line 3500
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3506
    :catch_0
    :cond_12
    :try_start_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mScreenRecordReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_13

    .line 3507
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 3513
    :catch_1
    :cond_13
    :try_start_2
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mHeadsetPlugReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_14

    .line 3514
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 3521
    :catch_2
    :cond_14
    :try_start_3
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mHomeKeyReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_15

    .line 3522
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 3528
    :catch_3
    :cond_15
    iput-boolean v3, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    .line 3529
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v2

    if-ne v0, v2, :cond_16

    .line 3530
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_moto_zoom_state_key"

    const-string v4, "zoom"

    invoke-virtual {v0, v2, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3531
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "pref_camera2_id_key"

    invoke-virtual {v0, v4, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3533
    :cond_16
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    if-eqz v0, :cond_17

    invoke-virtual {v0, v3}, Lcom/android/camera/data/LocalMediaObserver;->setActivityPaused(Z)V

    .line 3534
    :cond_17
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLocalImagesObserver:Lcom/android/camera/data/LocalMediaObserver;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mLocalVideosObserver:Lcom/android/camera/data/LocalMediaObserver;

    invoke-virtual {v0, v3}, Lcom/android/camera/data/LocalMediaObserver;->setActivityPaused(Z)V

    .line 3535
    :cond_18
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    const-string p0, "onPause end"

    .line 3536
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    const/4 p2, 0x0

    const/4 v0, 0x1

    const-string v1, "CAM_Activity"

    if-eq p1, v0, :cond_2

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 4517
    :cond_0
    array-length p1, p3

    if-lez p1, :cond_1

    aget p1, p3, p2

    if-nez p1, :cond_1

    const-string p0, "Audio permission is granted"

    .line 4519
    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string p1, "Audio permission is denied"

    .line 4521
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4522
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->requestPermissionDialog()V

    goto :goto_0

    .line 4505
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->waitingLocationPermissionResult(Z)V

    .line 4506
    array-length p1, p3

    if-lez p1, :cond_3

    aget p1, p3, p2

    if-nez p1, :cond_3

    const-string p1, "Location permission is granted"

    .line 4508
    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4509
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureModule;->enableRecordingLocation(Z)V

    goto :goto_0

    :cond_3
    const-string p1, "Location permission is denied"

    .line 4511
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4512
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, p2}, Lcom/android/camera/CaptureModule;->enableRecordingLocation(Z)V

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 12

    .line 3933
    invoke-static {p0}, Lcom/android/camera/DisplayUtil;->setDefaultDisplay(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 3934
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsBackPressed:Z

    .line 3935
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsStopCalled:Z

    .line 3936
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->guesture_flag:Z

    .line 3937
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    .line 3938
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    if-eqz v1, :cond_0

    const/16 v4, 0xd2

    .line 3939
    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 3941
    :cond_0
    sget-wide v4, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    const-string v4, "CAM_Activity"

    if-nez v1, :cond_1

    const-string v1, "[launching time] onResume +"

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3942
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string v1, "onResume begin"

    .line 3943
    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3944
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3945
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v1, :cond_2

    .line 3947
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    const-string v5, "zoom"

    invoke-virtual {v1, v5}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    .line 3949
    :cond_2
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/16 v5, 0xcb

    if-eqz v1, :cond_3

    invoke-virtual {v1, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 3950
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 3952
    :cond_3
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    if-eqz v1, :cond_4

    .line 3953
    invoke-virtual {v1, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 3954
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v5, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 3956
    :cond_4
    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v1, :cond_5

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result v1

    if-nez v1, :cond_5

    .line 3957
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 3958
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->showOpenCameraErrorDialog()V

    return-void

    .line 3961
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "is_snapshot"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_6

    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    if-eqz v1, :cond_6

    .line 3962
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    const-string v0, "onResume: Missing permissions, finish and return."

    .line 3963
    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3964
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 3967
    :cond_6
    iput v0, p0, Lcom/android/camera/CameraActivity;->mCurrentTempreatureSt:I

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 3969
    invoke-virtual {p0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v2, "off"

    if-eqz v1, :cond_7

    .line 3971
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera2_recordlocation_key"

    invoke-virtual {v1, v3, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3973
    :cond_7
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->cameraConnected()Z

    move-result v1

    if-nez v1, :cond_8

    .line 3974
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    const-string v1, "onResume: No camera devices connected."

    .line 3975
    invoke-static {v4, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3976
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 3978
    :cond_8
    sget-object v1, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mOnResumeTask1:Ljava/lang/Runnable;

    invoke-interface {v1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 3981
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    .line 3982
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->keepScreenOnAwhile()V

    const-string v1, "onResume"

    .line 3983
    invoke-static {v4, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3985
    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    if-nez v1, :cond_9

    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v1, :cond_9

    .line 3986
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->resetCountDownTime()V

    .line 3988
    :cond_9
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->resetSettingsOnResume()V

    .line 3989
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->onResumeBeforeSuper()V

    .line 3990
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 3991
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->onResumeAfterSuper()V

    .line 3992
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAlertDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_a

    .line 3993
    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 3999
    :cond_a
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mLensApi:Lcom/google/lens/sdk/LensApi;

    invoke-virtual {v1}, Lcom/google/lens/sdk/LensApi;->onResume()V

    .line 4000
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->checkLensSdkAvailability()V

    const/4 v1, 0x1

    .line 4001
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mResetToPreviewOnResume:Z

    .line 4002
    invoke-static {}, Lcom/android/camera/Storage;->initStorageDir()V

    .line 4003
    sget-object v3, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v3}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v5, "camera_cover_enabled"

    invoke-static {v3, v5, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    const-string v5, "ro.hmct.epd.support"

    const-string v10, "0"

    .line 4004
    invoke-static {v5, v10}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "1"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    if-ne v3, v1, :cond_b

    .line 4005
    iget-boolean v3, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-nez v3, :cond_b

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showRemoteView()V

    .line 4007
    :cond_b
    iget-boolean v3, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-nez v3, :cond_d

    .line 4008
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v3

    if-nez v3, :cond_e

    .line 4009
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    if-nez v3, :cond_c

    const-string v1, "mDataAdapter = null, reload 10ms later!"

    .line 4010
    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4011
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/camera/CameraActivity$30;

    invoke-direct {v3, p0}, Lcom/android/camera/CameraActivity$30;-><init>(Lcom/android/camera/CameraActivity;)V

    const-wide/16 v10, 0xa

    invoke-virtual {v1, v3, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 4019
    :cond_c
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-interface {v3, v5}, Lcom/android/camera/data/LocalDataAdapter;->requestLoad(Landroid/content/ContentResolver;)V

    .line 4020
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mDataRequested:Z

    goto :goto_0

    .line 4024
    :cond_d
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    if-eqz v3, :cond_e

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView;->getDataIdList()[J

    move-result-object v3

    if-eqz v3, :cond_e

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {v3}, Lcom/android/camera/ui/FilmStripView;->getDataIdList()[J

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_e

    .line 4025
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    if-eqz v3, :cond_e

    .line 4026
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-interface {v3, v5, p0}, Lcom/android/camera/data/LocalDataAdapter;->requestLoad(Landroid/content/ContentResolver;Landroid/content/Context;)V

    .line 4027
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mDataRequested:Z

    .line 4038
    :cond_e
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->hideThumbnailPreviewAnimation()V

    .line 4044
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    .line 4045
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    const-string v0, "onResume end"

    .line 4047
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4048
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v8

    .line 4050
    sget-wide v8, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    cmp-long v3, v8, v6

    if-nez v3, :cond_f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[launching time] onResume - , runtime = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4051
    :cond_f
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_playtutorial_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 4052
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->showSetSavePathDialog()V

    :cond_10
    return-void
.end method

.method public onShareTargetSelected(Landroidx/appcompat/widget/ShareActionProvider;Landroid/content/Intent;)Z
    .locals 6

    .line 2044
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result p1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-string v0, "Camera"

    const-string v1, "Share"

    .line 2049
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x0

    .line 2050
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->fileNameFromDataID(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/camera/util/UsageStatistics;->hashFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2048
    invoke-static/range {v0 .. v5}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onStart()V
    .locals 8

    .line 4084
    sget-wide v0, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-string v1, "CAM_Activity"

    if-nez v0, :cond_0

    const-string v0, "[launching time] onStart +"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4085
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v0, "onStart"

    .line 4086
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4087
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 4088
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    .line 4089
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    .line 4090
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 4091
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraRootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 4093
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/android/camera/Storage;->init(Landroid/content/Context;Z)V

    .line 4094
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mNetworkManager:Landroid/net/ConnectivityManager;

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v6}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 4095
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 4096
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    if-eqz v0, :cond_2

    const-string p0, "onStart: isStartingPermissionActivity return."

    .line 4097
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4100
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 4103
    :cond_3
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->bindMediaSaveService()V

    .line 4104
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->bindAPSService()V

    .line 4106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    .line 4108
    sget-wide v4, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    cmp-long p0, v4, v2

    if-nez p0, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[launching time] onStart - , runtime = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method

.method protected onStop()V
    .locals 5

    const-string v0, "onStop Begin"

    const-string v1, "CAM_Activity"

    .line 4113
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4114
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.camera.stop_use"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.android.systemui"

    .line 4115
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 4116
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 4118
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsStopCalled:Z

    .line 4119
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mNetworkManager:Landroid/net/ConnectivityManager;

    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 4121
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-eqz v0, :cond_1

    .line 4122
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    .line 4123
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mPreviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v3}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4124
    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 4125
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4130
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_2

    iget-boolean v3, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v3, :cond_2

    .line 4131
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onPauseBeforeSuper()V

    .line 4133
    :cond_2
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 4134
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_3

    iget-boolean v3, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v3, :cond_3

    .line 4135
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onPauseAfterSuper()V

    .line 4137
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v3, 0x15

    if-eq v0, v3, :cond_4

    .line 4138
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v3, 0x23

    if-ne v0, v3, :cond_5

    .line 4139
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->setDualViewPreviewSwapButtonVisibility(Z)V

    .line 4142
    :cond_5
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "pref_camera2_keep_mode_key"

    const-string v4, "off"

    .line 4143
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4144
    iput v2, p0, Lcom/android/camera/CameraActivity;->mCurrentTempreatureSt:I

    .line 4145
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->goingToGallery:Z

    if-nez v0, :cond_7

    .line 4148
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_7

    .line 4149
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 4150
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 4151
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v3}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 4152
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 4153
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0, v3}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 4154
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 4155
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 4159
    :cond_7
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsStartingPermissionActivity:Z

    if-eqz v0, :cond_8

    const-string p0, "onStop: isStartingPermissionActivity return."

    .line 4160
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4163
    :cond_8
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v0, :cond_9

    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->hasCriticalPermissions()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 4167
    :cond_9
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->unbindAPSService()V

    .line 4168
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->unbindMediaSaveService()V

    const-string p0, "onStop End"

    .line 4169
    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUserInteraction()V
    .locals 2

    .line 3351
    invoke-super {p0}, Landroid/app/Activity;->onUserInteraction()V

    .line 3353
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-nez v0, :cond_0

    return-void

    .line 3354
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->isARrecording()Z

    move-result v0

    if-nez v0, :cond_2

    .line 3355
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/ui/ScreenTextView;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->needAlertOpenCameraTip()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "CAM_Activity"

    const-string v1, "needAlertOpenCameraTip"

    .line 3356
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3357
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->showOpenCameraTipDialog()V

    .line 3359
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->keepScreenOnAwhile()V

    .line 3361
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz p0, :cond_3

    .line 3362
    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onUserInteraction()V

    :cond_3
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 3588
    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    :cond_0
    return-void
.end method

.method public postDelayInMainThread(Ljava/lang/Runnable;J)V
    .locals 0

    .line 6565
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public previewSwipeChangeModule(I)V
    .locals 2

    .line 6163
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getMoreLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->moreLines:Ljava/util/List;

    .line 6165
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isRecordingVideo()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isWideTakingPicture()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CAM_Activity"

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "onSwipeRight"

    .line 6174
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6175
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->changeToFrontMode()V

    goto :goto_0

    :cond_2
    const-string p1, "onSwipeLeft"

    .line 6170
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6171
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->changeToNextMode()V

    :cond_3
    :goto_0
    return-void
.end method

.method public reflectSetDisableScreenShot()V
    .locals 6

    .line 2621
    :try_start_0
    const-class v0, Landroid/app/Activity;

    const-string v1, "setDisablePreviewScreenshots"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2622
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v2, [Ljava/lang/Object;

    .line 2623
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v2, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 2629
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 2627
    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p0

    .line 2625
    invoke-virtual {p0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public registerBroadcast()V
    .locals 3

    .line 934
    new-instance v0, Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->resetBroadcastReceiver:Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;

    .line 935
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "RESET_BROADCAST"

    .line 936
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 938
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->resetBroadcastReceiver:Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public releaseLocationUriList()V
    .locals 1

    .line 2269
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddLocation:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2270
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->uriNeedToAddPath:Ljava/util/ArrayList;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method public removeRemoteView()V
    .locals 7

    .line 6392
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mEpdManager:Ljava/lang/Object;

    const-string v1, "CAM_Activity"

    if-eqz v0, :cond_0

    :try_start_0
    const-string v0, "removeRemoteView"

    .line 6394
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "com.hmct.epd.EpdManager"

    .line 6395
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "removeViewOnExternal"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 6396
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mEpdManager:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "resume method not implemented"

    .line 6398
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string p0, "mEpdManager == null"

    .line 6401
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public requestLocationPermission()V
    .locals 3

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 4488
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "CAM_Activity"

    const-string v2, "Request Location permission"

    .line 4490
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4491
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/camera/CaptureModule;->waitingLocationPermissionResult(Z)V

    .line 4492
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public requestPermissionDialog()V
    .locals 3

    .line 4530
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f130154

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 4531
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1207f5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0c0048

    .line 4532
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(I)Landroid/app/AlertDialog$Builder;

    .line 4533
    sget-object v1, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1207f2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/camera/CameraActivity$35;

    invoke-direct {v2, p0}, Lcom/android/camera/CameraActivity$35;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4543
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public resetScreenOn()V
    .locals 2

    .line 3701
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/16 v1, 0xd1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, 0x0

    .line 3705
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    .line 3706
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method public resetToPhotoMode()V
    .locals 1

    .line 3544
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_0

    .line 3545
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    :cond_0
    return-void
.end method

.method public restartModuleAfterRestoreSettings()V
    .locals 9

    .line 4599
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CaptureModule;->addPreviewDataCallback(Lcom/android/camera/CaptureModule$PreviewDataListener;I)V

    .line 4600
    new-instance v0, Lcom/android/camera/CameraActivity$37;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$37;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 4606
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    .line 4607
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    if-nez v1, :cond_1

    .line 4608
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 4609
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    .line 4610
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    .line 4611
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050038

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4613
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->isPreviewBlurShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4614
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getPreviewCoverBlurBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 4616
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v4, v0

    .line 4618
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v2, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v7, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleForQuick:Lcom/android/camera/IModuleProxy;

    .line 4619
    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v8

    .line 4618
    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    :cond_1
    const/4 v0, 0x0

    .line 4624
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    .line 4625
    new-instance v0, Lcom/android/camera/CameraActivity$38;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$38;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public restoreSettings()V
    .locals 2

    const/4 v0, 0x0

    .line 4584
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->showBlurAnimation(I)V

    .line 4585
    new-instance v0, Lcom/android/camera/CameraActivity$36;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$36;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4594
    new-instance v0, Lcom/android/camera/CameraActivity$RestoreSettingsThread;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/CameraActivity$RestoreSettingsThread;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CameraActivity$1;)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->restoreSettingsThread:Ljava/lang/Thread;

    .line 4595
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public selectModuleToReset(ILcom/android/camera/IModuleProxy;)Z
    .locals 9

    .line 5080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "selectModuleToReset moduleProxyIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCurrentModuleProxyIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLastModeIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5087
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity;->isModuleChangeForVideoAndPhoto(I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 5088
    invoke-direct {p0, p1, p2}, Lcom/android/camera/CameraActivity;->specialProcessForVideoAndPhotoChange(ILcom/android/camera/IModuleProxy;)V

    goto/16 :goto_14

    .line 5090
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    const/4 v3, 0x1

    if-ne v3, v0, :cond_1

    .line 5092
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    const-string v5, "pref_camera2_flashmode_key"

    invoke-virtual {v4, v5, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 5093
    iget v5, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    if-nez v5, :cond_1

    .line 5094
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v5

    const-string v6, "pref_camera2_flashmode_key_last"

    invoke-virtual {v5, v6, v4, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 5097
    :cond_1
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    iput v0, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    .line 5098
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mLastModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 5099
    iput p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    .line 5100
    iput-object p2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 5101
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "selectModuleToReset() mCurrentModuleProxyIndex = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5103
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->postInit()V

    .line 5104
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->onModuleSelected()V

    .line 5106
    iget p1, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    const/16 p2, 0x14

    if-lt p1, p2, :cond_2

    move p1, v3

    goto :goto_0

    :cond_2
    move p1, v2

    :goto_0
    or-int/2addr p1, v2

    .line 5107
    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mLastModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p2}, Lcom/android/camera/IModuleProxy;->getPictureSize()Ljava/lang/String;

    move-result-object p2

    .line 5108
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object v0

    .line 5109
    iget-object v4, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v4}, Lcom/android/camera/IModuleProxy;->getPictureSize()Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_3

    .line 5112
    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v5}, Lcom/android/camera/CaptureModule;->getPreviewSize()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v3

    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->errorPrevSize:Z

    goto :goto_1

    .line 5114
    :cond_3
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->errorPrevSize:Z

    .line 5116
    :goto_1
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    const/16 v5, 0xc

    if-ne v0, v5, :cond_4

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    if-ne v0, v3, :cond_6

    :cond_4
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    const/16 v6, 0xb

    if-eq v0, v6, :cond_6

    iget v7, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    if-eq v7, v6, :cond_6

    const/16 v6, 0x1f

    if-eq v0, v6, :cond_6

    if-ne v7, v6, :cond_5

    goto :goto_2

    :cond_5
    move v0, v2

    goto :goto_3

    :cond_6
    :goto_2
    move v0, v3

    :goto_3
    or-int/2addr v0, v2

    .line 5121
    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v6}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v6

    iget-object v7, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v7}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v7

    if-eq v6, v7, :cond_7

    move v6, v3

    goto :goto_4

    :cond_7
    move v6, v2

    :goto_4
    or-int/2addr v0, v6

    .line 5122
    iget-boolean v6, p0, Lcom/android/camera/CameraActivity;->errorPrevSize:Z

    const/4 v7, 0x2

    if-nez v6, :cond_9

    iget v6, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    if-eq v6, v7, :cond_9

    const/16 v8, 0x8

    if-ne v6, v8, :cond_8

    goto :goto_5

    :cond_8
    move v6, v2

    goto :goto_6

    :cond_9
    :goto_5
    move v6, v3

    :goto_6
    or-int/2addr p1, v6

    if-eqz v4, :cond_a

    .line 5125
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a

    move p2, v3

    goto :goto_7

    :cond_a
    move p2, v2

    :goto_7
    or-int/2addr p1, p2

    .line 5126
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportQcomSelfieMirror()Z

    move-result p2

    if-nez p2, :cond_e

    .line 5128
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    const-string v4, "on"

    if-eqz p2, :cond_b

    .line 5129
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    const-string v6, "pref_camera2_selfiemirror_key"

    invoke-virtual {p2, v6}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_8

    :cond_b
    move-object p2, v4

    .line 5131
    :goto_8
    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v6}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v6

    if-ne v6, v3, :cond_d

    .line 5132
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 5133
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isQualcommPlatform()Z

    move-result p2

    if-eqz p2, :cond_d

    iget p2, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    if-eq p2, v5, :cond_c

    iget p2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    if-ne p2, v5, :cond_d

    :cond_c
    move p2, v3

    goto :goto_9

    :cond_d
    move p2, v2

    :goto_9
    or-int/2addr v0, p2

    .line 5137
    :cond_e
    iget p2, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    if-ne p2, v7, :cond_f

    move v4, v3

    goto :goto_a

    :cond_f
    move v4, v2

    :goto_a
    or-int/2addr v4, v2

    .line 5144
    iget v5, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    const/16 v6, 0x15

    if-eq v5, v6, :cond_11

    if-ne p2, v6, :cond_10

    goto :goto_b

    :cond_10
    move v7, v2

    goto :goto_c

    :cond_11
    :goto_b
    move v7, v3

    :goto_c
    or-int/2addr v0, v7

    const/16 v7, 0x23

    if-eq v5, v7, :cond_13

    if-ne p2, v7, :cond_12

    goto :goto_d

    :cond_12
    move p2, v2

    goto :goto_e

    :cond_13
    :goto_d
    move p2, v3

    :goto_e
    or-int/2addr p2, v0

    .line 5149
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isShortCutIntent()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 5150
    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->setIsFirstRunShortCut(Z)V

    move p2, v3

    .line 5154
    :cond_14
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureModule;->setPauseForQuickChangeModule(Z)V

    if-eqz p2, :cond_16

    .line 5158
    iget p1, p0, Lcom/android/camera/CameraActivity;->mLastModeIndex:I

    const/16 v0, 0x20

    if-ne p1, v0, :cond_15

    const-string p1, "mLastModeIndex is slowmotion, start close session"

    .line 5159
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5160
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->closeSessions()V

    .line 5161
    iput-boolean v3, p0, Lcom/android/camera/CameraActivity;->mIsCloseSessioning:Z

    .line 5162
    :catch_0
    :goto_f
    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsCloseSessioning:Z

    if-eqz p1, :cond_15

    const-wide/16 v4, 0x5

    .line 5163
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_f

    :cond_15
    const-string p1, "onModuleSelected closeCamera"

    .line 5166
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5167
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->closeCamera()V

    move p1, v2

    move v4, p1

    .line 5174
    :cond_16
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-eqz v0, :cond_17

    move p2, v2

    .line 5178
    :cond_17
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->needUpadteCurrentModule:Z

    if-eqz v0, :cond_18

    const-string p1, "onModuleSelected neeedUpadteCurrentModule"

    .line 5179
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    :cond_18
    if-eqz p2, :cond_19

    const-string p1, "onModuleSelected requestOpenCamera"

    .line 5181
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5182
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    goto :goto_10

    :cond_19
    if-eqz v4, :cond_1a

    const-string p1, "onModuleSelected needOpenGL, just wait"

    .line 5185
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    :cond_1a
    if-eqz p1, :cond_1b

    const-string p1, "onModuleSelected restartSession"

    .line 5187
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5188
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->checkCameraStateToOpened()V

    .line 5189
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    goto :goto_10

    :cond_1b
    const-string p1, "onModuleSelected restartSession default"

    .line 5191
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5192
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->checkCameraStateToOpened()V

    .line 5193
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    .line 5195
    :goto_10
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mForceReleaseCamera:Z

    .line 5196
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    iget v0, p0, Lcom/android/camera/CameraActivity;->mLastRawOrientation:I

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->onOrientationChanged(I)V

    .line 5197
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mMediaSaveService:Lcom/android/camera/MediaSaveService;

    if-eqz p1, :cond_1c

    .line 5198
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, p1}, Lcom/android/camera/CaptureModule;->onMediaSaveServiceConnected(Lcom/android/camera/MediaSaveService;)V

    .line 5200
    :cond_1c
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 5203
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 5204
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5205
    iget v1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    if-eq v1, v6, :cond_1e

    if-ne v1, v7, :cond_1d

    goto :goto_11

    .line 5213
    :cond_1d
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    goto :goto_12

    :cond_1e
    :goto_11
    const-string v1, "off"

    .line 5207
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v0, "PIP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 5208
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    goto :goto_12

    .line 5210
    :cond_1f
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 5215
    :goto_12
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_20

    .line 5216
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "wide"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    .line 5217
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/high16 p1, 0x3f000000    # 0.5f

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    goto :goto_13

    .line 5219
    :cond_20
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    :goto_13
    move v2, p2

    :goto_14
    return v2
.end method

.method public setAnim()V
    .locals 4

    .line 5349
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x3c

    .line 5350
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 5351
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const/16 v1, 0x14a

    .line 5352
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v1, 0xe

    .line 5353
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v1, 0x8c

    .line 5354
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v1, 0x71

    .line 5355
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 5356
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    const v2, 0x7f0800df

    .line 5357
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 5358
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f090097

    .line 5359
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->cameraControlsLayout:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 5361
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda3;-><init>(Lcom/android/camera/CameraActivity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 5368
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->startLightCircleAnimation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 5370
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setBottomBlockVisible(Z)V
    .locals 0

    .line 3274
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 3275
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setBottomBlockVisibleWithAinm(Z)V
    .locals 3

    const-wide/16 v0, 0xe6

    if-nez p1, :cond_0

    .line 3280
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    iput p1, p0, Lcom/android/camera/CameraActivity;->mAlpha:F

    .line 3281
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    .line 3282
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 3283
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 3284
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$22;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$22;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 3285
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3295
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v2, p0, Lcom/android/camera/CameraActivity;->mAlpha:F

    .line 3296
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 3297
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 3298
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$23;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$23;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 3299
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    :goto_0
    return-void
.end method

.method public setBrightnessWhenSleep(Z)V
    .locals 4

    .line 3794
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->isScreenSleep:Z

    if-eqz p1, :cond_0

    const/16 p1, 0x32

    goto :goto_0

    .line 3799
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->setLcdBrightness()V

    .line 3800
    iget p1, p0, Lcom/android/camera/CameraActivity;->brightness_mode:I

    if-nez p1, :cond_1

    iget p1, p0, Lcom/android/camera/CameraActivity;->brightness_old:I

    iget v0, p0, Lcom/android/camera/CameraActivity;->currentBrightness:I

    if-le p1, v0, :cond_1

    .line 3801
    iput p1, p0, Lcom/android/camera/CameraActivity;->currentBrightness:I

    .line 3803
    :cond_1
    iget p1, p0, Lcom/android/camera/CameraActivity;->currentBrightness:I

    :goto_0
    const/high16 v0, 0x437f0000    # 255.0f

    int-to-float p1, p1

    div-float/2addr p1, v0

    const v0, 0x3e4ccccd    # 0.2f

    add-float/2addr p1, v0

    float-to-double v0, p1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    const/high16 v1, 0x3f800000    # 1.0f

    if-lez v0, :cond_2

    move p1, v1

    .line 3810
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->isMaxedBrightness:Z

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, p1

    .line 3811
    :goto_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 3812
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 3813
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setControlPanelButtonVisible(Z)V
    .locals 1

    .line 3250
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3251
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setControlPanelButtonVisible(Z)V

    :cond_0
    return-void
.end method

.method public setInAudioRecording(Z)V
    .locals 0

    .line 3375
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mInAudioRecodring:Z

    return-void
.end method

.method public setInPhonoRecording(Z)V
    .locals 0

    .line 3369
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mInPhonoRecording:Z

    return-void
.end method

.method public setIsChangedFalshStatus(Z)V
    .locals 0

    .line 6137
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mFalshStatusIsChanged:Z

    return-void
.end method

.method public setIsClsoeSessioning(Z)V
    .locals 0

    .line 5076
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsCloseSessioning:Z

    return-void
.end method

.method public setIsFirstClick(Z)V
    .locals 0

    .line 4968
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsFirstClick:Z

    return-void
.end method

.method public setIsFirstRunShortCut(Z)V
    .locals 0

    .line 6223
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsFirstRunShortCut:Z

    return-void
.end method

.method public setIsRunOCRFromIntent(Z)V
    .locals 0

    .line 6227
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsRunOCRFromIntent:Z

    return-void
.end method

.method public setModeSwipeNavVisible(Z)V
    .locals 1

    .line 5668
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    return-void

    .line 5670
    :cond_0
    new-instance v0, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;-><init>(Lcom/android/camera/CameraActivity;Z)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setModeSwipeNavVisibleWithAinm(Z)V
    .locals 3

    const-wide/16 v0, 0xe6

    if-nez p1, :cond_0

    .line 3313
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    .line 3314
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 3315
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 3316
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$24;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$24;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 3317
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3329
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 3330
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 3331
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 3332
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$25;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$25;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 3333
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    :goto_0
    return-void
.end method

.method public setOnActionBarVisibilityListener(Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;)V
    .locals 0

    .line 1036
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mOnActionBarVisibilityListener:Lcom/android/camera/CameraActivity$OnActionBarVisibilityListener;

    return-void
.end method

.method public setPreviewGestures(Lcom/android/camera/PreviewGestures;)V
    .locals 0

    .line 4341
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mFilmStripView:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilmStripView;->setPreviewGestures(Lcom/android/camera/PreviewGestures;)V

    return-void
.end method

.method protected setResultEx(I)V
    .locals 0

    .line 4457
    iput p1, p0, Lcom/android/camera/CameraActivity;->mResultCodeForTesting:I

    .line 4458
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setResult(I)V

    return-void
.end method

.method protected setResultEx(ILandroid/content/Intent;)V
    .locals 0

    .line 4462
    iput p1, p0, Lcom/android/camera/CameraActivity;->mResultCodeForTesting:I

    .line 4463
    iput-object p2, p0, Lcom/android/camera/CameraActivity;->mResultDataForTesting:Landroid/content/Intent;

    .line 4464
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    return-void
.end method

.method public setScreenDimLight(Z)V
    .locals 3

    .line 3749
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    if-nez v0, :cond_0

    .line 3750
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getDimCoverView()Lcom/android/camera/ui/ScreenTextView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 3754
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 3755
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    iget-boolean p1, p1, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    if-eqz p1, :cond_1

    .line 3756
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initData()V

    .line 3757
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initTabEdit()V

    .line 3758
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->hideTabEdit()V

    .line 3760
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3761
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    .line 3762
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 3766
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->closeModePopupList()V

    .line 3767
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mScreenWaken:Z

    .line 3768
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/ScreenTextView;->setScreenDimVisible(Z)V

    .line 3769
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    const p1, 0x7f0902d6

    .line 3770
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 3771
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    .line 3772
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideModeFirstRunDialog()V

    goto :goto_1

    .line 3774
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    .line 3775
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mScreenWaken:Z

    goto :goto_0

    .line 3777
    :cond_4
    iput-boolean v1, p0, Lcom/android/camera/CameraActivity;->mScreenWaken:Z

    .line 3779
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCover:Lcom/android/camera/ui/ScreenTextView;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/ScreenTextView;->setScreenDimVisible(Z)V

    :goto_1
    return-void
.end method

.method public setScreenRecord(Z)V
    .locals 0

    .line 6417
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mIsScreenRecord:Z

    return-void
.end method

.method public setShutterButtonVisible(Z)V
    .locals 0

    .line 3347
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    return-void
.end method

.method public setStartSettingsActivityStatus()V
    .locals 1

    const/4 v0, 0x1

    .line 2546
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->isPauseToStartSetting:Z

    return-void
.end method

.method public setSwipingEnabled(Z)V
    .locals 2

    .line 5590
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCameraPreviewData:Lcom/android/camera/data/CameraPreviewData;

    invoke-static {v0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5591
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 5592
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraPreviewData:Lcom/android/camera/data/CameraPreviewData;

    invoke-virtual {p0, v1}, Lcom/android/camera/data/CameraPreviewData;->lockPreview(Z)V

    goto :goto_0

    .line 5594
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCameraPreviewData:Lcom/android/camera/data/CameraPreviewData;

    xor-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/android/camera/data/CameraPreviewData;->lockPreview(Z)V

    goto :goto_0

    :cond_1
    const-string p0, "CAM_Activity"

    const-string p1, "setSwipingEnabled, view is null, pls check it."

    .line 5597
    invoke-static {p0, p1}, Lcom/android/camera/util/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setSwitcherImageVisible(Z)V
    .locals 1

    .line 3245
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3246
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    :cond_0
    return-void
.end method

.method public setSwitchingMode(Z)V
    .locals 0

    .line 4652
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    return-void
.end method

.method public setSystemBarsVisibility(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 1338
    invoke-direct {p0, p1, v0}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(ZZ)V

    return-void
.end method

.method public setSystemBarsVisibilityFull()V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "hsh setSystemBarsVisibilityFull "

    .line 1386
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1388
    new-instance v0, Lcom/android/camera/CameraActivity$9;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$9;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setSystemBarsVisibilityHasBar()V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "hsh setSystemBarsVisibilityHasBar "

    .line 1419
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1421
    new-instance v0, Lcom/android/camera/CameraActivity$10;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$10;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setThumbnailImageVisible(Z)V
    .locals 0

    .line 3260
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setThumbnailImageVisible(Z)V

    return-void
.end method

.method public setTopBarUIVisible(Z)V
    .locals 1

    .line 3270
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p0

    const v0, 0x7f0900a3

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setTopBlockVisible(Z)V
    .locals 0

    .line 3264
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 3265
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showBlurAnimation(I)V
    .locals 9

    .line 5227
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050038

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5228
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getBitmapForBlur()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/camera/util/CameraUtil;->blurBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 5229
    iget-boolean v1, p0, Lcom/android/camera/CameraActivity;->mIsNewIntent:Z

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    .line 5230
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsNewIntent:Z

    .line 5231
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->readPreviewFile()Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_0
    move-object v4, v0

    .line 5233
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v6, p0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v7, p0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    .line 5234
    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v8

    move v2, p1

    .line 5233
    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    :cond_1
    return-void
.end method

.method public showModuleTipsDialog(I)V
    .locals 13

    .line 5979
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    if-eqz v0, :cond_0

    .line 5980
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 5982
    :cond_0
    iget v0, p0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    const/16 v1, 0xc

    const/4 v10, 0x1

    const v2, 0x7f120310

    if-ne v0, v1, :cond_2

    .line 5983
    new-instance v11, Lcom/android/camera/motosetting/AniDialog/AniDialog;

    const v3, 0x7f130120

    if-ne p1, v10, :cond_1

    const v0, 0x7f08044c

    goto :goto_0

    :cond_1
    const v0, 0x7f08044b

    :goto_0
    move v4, v0

    const v5, 0x7f080323

    .line 5986
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120313

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 5987
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120312

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 5988
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120311

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 5989
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v12, ""

    move-object v0, v11

    move-object v1, p0

    move v2, v3

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v12

    invoke-direct/range {v0 .. v9}, Lcom/android/camera/motosetting/AniDialog/AniDialog;-><init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v11, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    goto :goto_1

    .line 5991
    :cond_2
    new-instance v11, Lcom/android/camera/motosetting/AniDialog/AniDialog;

    const v3, 0x7f130120

    const v4, 0x7f08044a

    const v5, 0x7f08041a

    .line 5994
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1207f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 5995
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1207f7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 5996
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1207f6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 5997
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v12, ""

    move-object v0, v11

    move-object v1, p0

    move v2, v3

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v12

    invoke-direct/range {v0 .. v9}, Lcom/android/camera/motosetting/AniDialog/AniDialog;-><init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v11, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    .line 6000
    :goto_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {v0, v10}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->setDialogType(I)V

    .line 6001
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mTourDialog:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public showMoreTabDragView()V
    .locals 3

    .line 4972
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mIsFirstClick:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 4973
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4974
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabFloatingButtonsGroup()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 4976
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4977
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabFloatingButtonsGroup()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 4979
    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 4980
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadDragTabView()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4981
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initData()V

    .line 4982
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->initView()V

    .line 4986
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->scrollDragTabRecycleToMoreTab()V

    .line 4987
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->hideUIControlForMoreTabDragView(Ljava/lang/Boolean;)V

    return-void
.end method

.method public showOrHideLightCircle(Ljava/lang/String;)V
    .locals 1

    .line 5317
    iput-object p1, p0, Lcom/android/camera/CameraActivity;->mCameraIdToSwitch:Ljava/lang/String;

    const-string v0, "1"

    .line 5319
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5321
    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mLightCircleAnimaRunning:Z

    if-nez p1, :cond_1

    .line 5322
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->setAnim()V

    goto :goto_0

    .line 5326
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->clearLightCircle()V

    :cond_1
    :goto_0
    return-void
.end method

.method public showRemoteView()V
    .locals 11

    .line 6291
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mEpdManager:Ljava/lang/Object;

    const-string v1, "CAM_Activity"

    if-eqz v0, :cond_0

    .line 6293
    :try_start_0
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->takeScreenShot()Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v2, "com.hmct.epd.EpdManager"

    .line 6294
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "addBitmapOnExternal"

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    const/4 v9, 0x2

    aput-object v6, v5, v9

    const/4 v10, 0x3

    aput-object v6, v5, v10

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "showRemoteView()"

    .line 6295
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6296
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mEpdManager:Ljava/lang/Object;

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v0, v3, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 6298
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "resume method not implemented"

    .line 6301
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string p0, "mEpdManager == null"

    .line 6304
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public showRestoreSettingsDialog()V
    .locals 3

    .line 6005
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mRestoreSettingsDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 6006
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12066e

    .line 6007
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f1207f9

    .line 6008
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CameraActivity$58;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$58;-><init>(Lcom/android/camera/CameraActivity;)V

    const v2, 0x7f120920

    .line 6009
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CameraActivity$57;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$57;-><init>(Lcom/android/camera/CameraActivity;)V

    const v2, 0x7f120107

    .line 6017
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 6024
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mRestoreSettingsDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    .line 6025
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 6026
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mRestoreSettingsDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 6027
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mRestoreSettingsDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/camera/CameraActivity$59;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$59;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_0
    return-void
.end method

.method public showStorageLimitedDialog()V
    .locals 4

    .line 4378
    invoke-static {}, Lcom/android/camera/Storage;->isSaveSDCard()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/Storage;->getInternalStorageAvailableSpace()J

    move-result-wide v0

    const-wide/32 v2, 0xc800000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 4380
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const v0, 0x7f120821

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/android/camera/CaptureModule;->showRotateToast(IIZ)V

    .line 4381
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_savepath_key"

    const-string v1, "0"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    return-void

    .line 4384
    :cond_0
    invoke-static {}, Lcom/android/camera/Storage;->isSaveSDCard()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f120911

    goto :goto_0

    :cond_1
    const v0, 0x7f120912

    :goto_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 4385
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f120910

    .line 4386
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f12090f

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 4387
    invoke-virtual {p0, v2, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CameraActivity$32;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$32;-><init>(Lcom/android/camera/CameraActivity;)V

    const v2, 0x7f12090e

    .line 4388
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CameraActivity$31;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$31;-><init>(Lcom/android/camera/CameraActivity;)V

    const v2, 0x7f12090d

    .line 4393
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4398
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 4399
    new-instance v1, Lcom/android/camera/CameraActivity$33;

    invoke-direct {v1, p0}, Lcom/android/camera/CameraActivity$33;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-void
.end method

.method public showTipsDialog(III)V
    .locals 1

    .line 6065
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6066
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 6067
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CameraActivity$62;

    invoke-direct {p2, p0}, Lcom/android/camera/CameraActivity$62;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 6068
    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 6075
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public showUIControlForMoreTabDragView(Ljava/lang/Boolean;)V
    .locals 3

    const/4 v0, 0x1

    .line 5022
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setTopBarUIVisible(Z)V

    .line 5023
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5024
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 5026
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setTopBlockVisible(Z)V

    .line 5027
    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setBottomBlockVisible(Z)V

    .line 5028
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isVideoModule()Z

    move-result p1

    if-nez p1, :cond_1

    .line 5029
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    .line 5030
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object p1

    const v1, 0x7f0800a1

    invoke-virtual {p1, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 5032
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v1, 0x1e

    if-eqz p1, :cond_2

    .line 5033
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v2, 0xc

    if-eq p1, v2, :cond_2

    .line 5034
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eq p1, v1, :cond_2

    .line 5035
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v2, 0x1f

    if-eq p1, v2, :cond_2

    .line 5036
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v2, 0x8

    if-ne p1, v2, :cond_3

    .line 5037
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 5039
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-lt p1, v1, :cond_4

    .line 5040
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v1, 0x32

    if-ge p1, v1, :cond_4

    .line 5041
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setRecordingTimeVisibility(Z)V

    .line 5043
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setThumbnailImageVisible(Z)V

    .line 5044
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 5045
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 5047
    :cond_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 5048
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 5050
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isVideoModule()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 5051
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getVideoBtnPlay()Landroid/widget/ImageButton;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 5053
    :cond_7
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 5054
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hidePopupNew()V

    :cond_8
    return-void
.end method

.method public showUndoDeletionBar()V
    .locals 4

    .line 5507
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    if-eqz v0, :cond_0

    .line 5508
    invoke-direct {p0}, Lcom/android/camera/CameraActivity;->performDeletion()V

    :cond_0
    const-string v0, "CAM_Activity"

    const-string v1, "showing undo bar"

    .line 5510
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 5511
    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPendingDeletion:Z

    .line 5512
    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    .line 5513
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c00ef

    iget-object v3, p0, Lcom/android/camera/CameraActivity;->mAboveFilmstripControlLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f0900a4

    .line 5515
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    const v2, 0x7f0900a5

    .line 5516
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 5517
    new-instance v2, Lcom/android/camera/CameraActivity$48;

    invoke-direct {v2, p0}, Lcom/android/camera/CameraActivity$48;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5526
    iget-object v2, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setClickable(Z)V

    .line 5529
    new-instance v0, Lcom/android/camera/CameraActivity$49;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$49;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 5541
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setAlpha(F)V

    .line 5542
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 5543
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mUndoDeletionBar:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public startThumbnailAnim(Landroid/widget/ImageView;)V
    .locals 9

    .line 1582
    new-instance p0, Landroid/view/animation/ScaleAnimation;

    const v1, 0x3e99999a    # 0.3f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    const-wide/16 v0, 0x32

    .line 1583
    invoke-virtual {p0, v0, v1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 1584
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    const-string p0, "CAM_Activity"

    const-string p1, "startThumbnail animation"

    .line 1585
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public startThumbnailPreviewAnimation()V
    .locals 0

    .line 1237
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->startThumbnailPreviewAnimation()V

    return-void
.end method

.method public switchCamera()V
    .locals 19

    move-object/from16 v0, p0

    .line 5239
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v2, 0x32

    if-eq v1, v2, :cond_c

    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5240
    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result v1

    if-nez v1, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->isSwitchCameraEnable()Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5241
    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v1

    if-nez v1, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 5244
    :cond_0
    iget-boolean v1, v0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-eqz v1, :cond_1

    const-string v0, "CAM_Activity"

    const-string v1, "switch but pause now"

    .line 5245
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v1, 0x0

    .line 5248
    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 5249
    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 5250
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v2

    if-nez v2, :cond_2

    .line 5251
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    check-cast v2, Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v2, v1}, Lcom/android/camera/AutoPhotoModuleProxy;->setSeekBarControlUIVisible(Z)V

    .line 5253
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->cancelCountDown()V

    .line 5254
    :cond_3
    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    .line 5256
    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isBackCamera()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_4

    .line 5257
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraHolder;->getFrontCameraId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 5259
    :cond_4
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5260
    iget-object v3, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/camera/CaptureUI;->getCameraIdByZoomState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5261
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v3

    const/16 v4, 0xc

    if-ne v3, v4, :cond_5

    .line 5262
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getBackBokehCameraId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5269
    :cond_5
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->clearLightCircle()V

    .line 5270
    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->showOrHideLightCircle(Ljava/lang/String;)V

    .line 5273
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_7

    .line 5274
    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    if-nez v2, :cond_6

    invoke-direct/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->startBackgroungThread()V

    .line 5275
    :cond_6
    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/camera/CameraActivity$43;

    invoke-direct {v4, v0, v1}, Lcom/android/camera/CameraActivity$43;-><init>(Lcom/android/camera/CameraActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 5282
    :cond_7
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f05003c

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 5283
    iget-object v2, v0, Lcom/android/camera/CameraActivity;->circleView:Lcom/android/camera/ui/CircleRotateView;

    if-nez v2, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 5284
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureUI;->getCircleView()Lcom/android/camera/ui/CircleRotateView;

    move-result-object v2

    iput-object v2, v0, Lcom/android/camera/CameraActivity;->circleView:Lcom/android/camera/ui/CircleRotateView;

    .line 5293
    :cond_8
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050038

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 5294
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static/range {p0 .. p0}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 5295
    iget-object v4, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget-object v5, v0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5296
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 5297
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5298
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureUI;->getPreviewMarginTop()I

    move-result v8

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5299
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureUI;->getPreviewLeftMarginInFloatWindow()I

    move-result v9

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5300
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureUI;->getSurfaceViewSize()Landroid/graphics/Point;

    move-result-object v10

    .line 5295
    invoke-virtual/range {v4 .. v10}, Lcom/android/camera/AnimationManager;->startCameraSwitchAnimInFloatWindow(Landroid/widget/ImageView;Landroid/graphics/Bitmap;IIILandroid/graphics/Point;)V

    goto :goto_1

    .line 5302
    :cond_9
    iget-object v11, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v12, v0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxyIndex:I

    iget-object v13, v0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 5303
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v14

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mTopBloker:Landroid/view/View;

    iget-object v4, v0, Lcom/android/camera/CameraActivity;->mBottomBlock:Landroid/view/View;

    iget-object v5, v0, Lcom/android/camera/CameraActivity;->mNavigationBlock:Landroid/view/View;

    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    .line 5302
    invoke-virtual/range {v11 .. v18}, Lcom/android/camera/AnimationManager;->startCameraSwitchAnimation3(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 5306
    :cond_a
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v3, :cond_b

    .line 5307
    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mCurrentModuleProxy:Lcom/android/camera/IModuleProxy;

    invoke-interface {v2, v1}, Lcom/android/camera/IModuleProxy;->switchCamera(Ljava/lang/String;)V

    .line 5309
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/camera/CaptureUI;->switchCamera(Ljava/lang/String;)V

    .line 5310
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 5311
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    :cond_c
    :goto_2
    return-void
.end method

.method public unRegisterBroadcast()V
    .locals 1

    .line 943
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->resetBroadcastReceiver:Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 944
    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method

.method public updateDefaultThumbnail()V
    .locals 2

    .line 1708
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getDataAdapter()Lcom/android/camera/data/LocalDataAdapter;

    move-result-object v0

    const/4 v1, 0x1

    .line 1709
    invoke-interface {v0, v1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1710
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDataAdapter:Lcom/android/camera/data/LocalDataAdapter;

    if-eqz v0, :cond_0

    .line 1711
    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result v0

    if-gt v0, v1, :cond_0

    .line 1712
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    .line 1713
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isNeedUpdateThumbnail()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "CAM_Activity"

    const-string v1, "updateDefaultThumbnail has not picture,need update Default Thumbnail"

    .line 1714
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1715
    invoke-virtual {p0, v0, v0}, Lcom/android/camera/CameraActivity;->updateThumbnail(ZZ)V

    :cond_0
    return-void
.end method

.method protected updateStorageHint(J)V
    .locals 3

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const v0, 0x7f1202be

    .line 4438
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x2

    cmp-long v0, p1, v0

    if-nez v0, :cond_1

    const v0, 0x7f1207c5

    .line 4440
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x3

    cmp-long v0, p1, v0

    if-nez v0, :cond_2

    const v0, 0x7f120161

    .line 4442
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 4449
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateStorageHint storageSpace="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",LOW_THRESHOLD_BYTES="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 p1, 0xc800000

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CAM_Activity"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_3

    .line 4451
    iget-boolean p1, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-nez p1, :cond_3

    const/4 p1, 0x0

    .line 4452
    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method

.method protected updateStorageSpace()J
    .locals 3

    .line 4349
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4350
    :try_start_0
    invoke-static {}, Lcom/android/camera/Storage;->getAvailableSpace()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceBytes:J

    .line 4357
    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    .line 4358
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method protected updateStorageSpaceAndHint()V
    .locals 2

    .line 4368
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->updateStorageSpace()J

    .line 4369
    iget-wide v0, p0, Lcom/android/camera/CameraActivity;->mStorageSpaceBytes:J

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/CameraActivity;->updateStorageHint(J)V

    return-void
.end method

.method public updateThumbnail(Landroid/graphics/Bitmap;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 1635
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/graphics/Bitmap;ZZ)V

    return-void
.end method

.method public updateThumbnail(Landroid/graphics/Bitmap;ZZ)V
    .locals 2

    .line 1639
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateThumbnail bitmap = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mThumbnail = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isVideo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    .line 1641
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1642
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCancelThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1643
    sget-object p1, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    new-instance p2, Lcom/android/camera/CameraActivity$12;

    invoke-direct {p2, p0}, Lcom/android/camera/CameraActivity$12;-><init>(Lcom/android/camera/CameraActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 1652
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isNeedUpdateThumbnail()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1653
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1654
    sget-object p1, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    new-instance v0, Lcom/android/camera/CameraActivity$13;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/camera/CameraActivity$13;-><init>(Lcom/android/camera/CameraActivity;ZZ)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public updateThumbnail(Landroid/widget/ImageView;)V
    .locals 2

    const-string p1, "updateThumbnail thumbnail"

    const-string v0, "CAM_Activity"

    .line 1680
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1681
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    if-nez p1, :cond_0

    return-void

    .line 1682
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 1683
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mDefaultThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1684
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p1, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1685
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    goto :goto_0

    .line 1686
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1687
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCancelThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1688
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1689
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    goto :goto_0

    :cond_2
    const-string p1, "updateThumbnail VISIBLE"

    .line 1691
    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1692
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public updateThumbnail(ZZ)V
    .locals 8

    .line 1697
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateThumbnail videoOnly = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", needAnim = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 1700
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mCaptureModule:Lcom/android/camera/CaptureModule;

    instance-of v0, v0, Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1702
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update Thumbnail video-only = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " needAnim = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    new-instance p1, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p0

    move v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;-><init>(Lcom/android/camera/CameraActivity;[BZZI)V

    sget-object p0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {p1, p0, p2}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method public updateThumbnail([BZ)V
    .locals 8

    const-string v0, "CAM_Activity"

    const-string v1, "updateThumbnail jpegData"

    .line 1607
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1608
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mUpdateThumbnailTask:Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 1609
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    if-nez v0, :cond_1

    return-void

    .line 1610
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1611
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCancelThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1612
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1613
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    return-void

    .line 1616
    :cond_2
    new-instance v0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;-><init>(Lcom/android/camera/CameraActivity;[BZZI)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mUpdateThumbnailTask:Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    .line 1617
    sget-object p0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array p1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public updateThumbnailRaw([BZI)V
    .locals 8

    const-string v0, "CAM_Activity"

    const-string v1, "updateThumbnailRaw jpegData"

    .line 1621
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mUpdateThumbnailTask:Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 1623
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    if-nez v0, :cond_1

    return-void

    .line 1624
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1625
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    iget-object p2, p0, Lcom/android/camera/CameraActivity;->mCancelThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1626
    iget-object p1, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1627
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    return-void

    .line 1630
    :cond_2
    new-instance v0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    const/4 v5, 0x1

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;-><init>(Lcom/android/camera/CameraActivity;[BZZI)V

    iput-object v0, p0, Lcom/android/camera/CameraActivity;->mUpdateThumbnailTask:Lcom/android/camera/CameraActivity$UpdateThumbnailTask;

    .line 1631
    sget-object p0, Lcom/android/camera/CameraActivity;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array p1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public updateThumbnailWithoutVisible(Landroid/graphics/Bitmap;)V
    .locals 2

    const-string v0, "CAM_Activity"

    const-string v1, "updateThumbnailWithoutVisible"

    .line 1589
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 1591
    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public declared-synchronized waitCloseCameraThread()V
    .locals 2

    monitor-enter p0

    .line 6548
    :try_start_0
    sget-object v0, Lcom/android/camera/CameraActivity;->mCloseCameraThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    const-string v0, "CAM_Activity"

    const-string v1, "waitCloseCameraThread <----"

    .line 6549
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6550
    sget-object v0, Lcom/android/camera/CameraActivity;->mCloseCameraThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6551
    sget-object v0, Lcom/android/camera/CameraActivity;->mCloseCameraThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    :cond_0
    const/4 v0, 0x0

    .line 6553
    sput-object v0, Lcom/android/camera/CameraActivity;->mCloseCameraThread:Ljava/lang/Thread;

    const-string v0, "CAM_Activity"

    const-string v1, "waitCloseCameraThread ---->"

    .line 6554
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 6558
    :catch_0
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method
